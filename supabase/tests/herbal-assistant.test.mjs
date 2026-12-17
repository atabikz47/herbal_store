// Run with Node 22.18+ from the repository root. No network or credentials.
import assert from "node:assert/strict";
import test from "node:test";

let handler;
const env = {
  SUPABASE_URL: "https://store.test",
  SUPABASE_ANON_KEY: "public",
  SUPABASE_SERVICE_ROLE_KEY: "server-only",
  GROQ_API_KEY: "test-key",
};
globalThis.Deno = {
  env: { get: (name) => env[name] },
  serve: (fn) => {
    handler = fn;
  },
};
await import("../functions/herbal-assistant/index.ts");

const oil = {
  id: "oil",
  name: "Almond Oil",
  description: "Cold pressed. For hair.",
  stock: 2,
  price: 650,
};

function completion(matches) {
  const content = JSON.stringify({
    intent: "recommendations",
    reply: "",
    matches,
  });
  return Response.json({ choices: [{ message: { content } }] });
}

function setup(t, provider, allowed = true) {
  const calls = [];
  t.mock.method(globalThis, "fetch", (url, options) => {
    if (url.endsWith("/rpc/consume_herbal_assistant_rate_limit")) {
      assert.equal(options.headers.apikey, "server-only");
      return Response.json(allowed);
    }
    if (url.startsWith("https://store.test/rest/v1/products?")) {
      assert.equal(options.headers.apikey, "public");
      return Response.json([
        { ...oil, id: "sold", name: "Sold out", stock: 0 },
        { ...oil, id: "unpriced", name: "Unpriced", price: null },
        oil,
      ]);
    }
    assert.equal(url, "https://api.groq.com/openai/v1/chat/completions");
    calls.push({
      body: JSON.parse(options.body),
      auth: options.headers.Authorization,
    });
    return provider(calls.length);
  });
  return calls;
}

function ask(message = "Do you have any hair oil?") {
  return handler(
    new Request("https://store.test/functions/v1/herbal-assistant", {
      method: "POST",
      body: JSON.stringify({ message }),
    }),
  );
}

test("recovers from Groq json_validate_failed and serves only verified excerpts", async (t) => {
  const calls = setup(
    t,
    (n) =>
      n === 1
        ? Response.json({ error: { code: "json_validate_failed" } }, {
          status: 400,
        })
        : completion(["r2", "r1", "invented"]),
  );
  const response = await ask();
  assert.equal(response.status, 200);
  assert.deepEqual(calls.map((c) => c.body.response_format.type), [
    "json_schema",
    "json_object",
  ]);
  const prompt = calls[0].body.messages.at(-1).content;
  assert.match(prompt, /Almond Oil/);
  assert.doesNotMatch(prompt, /Sold out|Unpriced|server-only|test-key/);
  const data = await response.json();
  assert.deepEqual(data.products, [{ ...oil, evidence: "For hair." }]);
});

test("a truncated completion retries once, even if the next reply is malformed", async (t) => {
  const calls = setup(
    t,
    (n) =>
      n === 1
        ? Response.json({ choices: [{ finish_reason: "length" }] })
        : completion([{ id: "invented" }]),
  );
  const response = await ask();
  assert.equal(response.status, 502);
  assert.equal(calls.length, 2);
  assert.doesNotMatch(await response.text(), /test-key|invented/);
});

test("an unrelated HTTP 400 is not retried", async (t) => {
  const calls = setup(
    t,
    () => Response.json({ error: { code: "other" } }, { status: 400 }),
  );
  assert.equal((await ask()).status, 502);
  assert.equal(calls.length, 1);
});

test("a rejected key falls back to the next configured key", async (t) => {
  env.GROQ_API_KEYS = "first, second";
  t.after(() => {
    delete env.GROQ_API_KEYS;
  });
  const calls = setup(
    t,
    (n) =>
      n === 1
        ? Response.json({ error: { code: "invalid_api_key" } }, { status: 401 })
        : completion(["r1"]),
  );
  assert.equal((await ask()).status, 200);
  assert.equal(calls.length, 2);
  assert.notEqual(calls[0].auth, calls[1].auth);
  await ask();
  await ask();
  assert.deepEqual(calls.slice(2).map((call) => call.auth), [
    calls[1].auth,
    calls[1].auth,
  ]);
});

test("an exact price question uses the current catalogue", async (t) => {
  const calls = setup(t);
  const data = await (await ask("How much is Almond Oil?")).json();
  assert.match(data.reply, /Almond Oil costs Rs\. 650/);
  assert.deepEqual(data.products, [{ ...oil, evidence: "Cold pressed." }]);
  assert.equal(calls.length, 0);
});

test("invalid messages, greetings and urgent requests bypass Groq", async (t) => {
  const calls = setup(t);
  assert.equal((await ask(" ")).status, 400);
  assert.equal((await ask("Hello")).status, 200);
  const urgent = await (await ask("chest pain")).json();
  assert.deepEqual(urgent.products, []);
  assert.match(urgent.reply, /urgent/);
  assert.equal(calls.length, 0);
});

test("rate limits block model requests", async (t) => {
  const calls = setup(t, null, false);
  assert.equal((await ask()).status, 429);
  assert.equal(calls.length, 0);
});
