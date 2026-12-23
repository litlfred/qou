/** Every script in `folio/pipeline/` has a Tool node, and no node names a script that is gone (bean `qou-p2jv`). */
import { expect, test } from "bun:test";
import { readdirSync } from "node:fs";
import { join } from "node:path";
import { CONTENT_AUDITS, tools } from "./index.ts";

/** Functions to call on a braid word; running the file does nothing. */
const MODULES = ["braid-alexander"];
const DIR = join(import.meta.dir, "..", "folio", "pipeline");

test("folio/pipeline scripts and content-audit Tools are the same set", () => {
  const scripts = readdirSync(DIR).filter((f) => f.endsWith(".ts") && !f.endsWith(".test.ts")).map((f) => f.slice(0, -3)).filter((f) => !MODULES.includes(f));
  expect(CONTENT_AUDITS.map((a) => a.script).sort()).toEqual(scripts.sort());
});

test("Tool ids are unique across the graph", () => {
  const ids = tools("https://example.org/").map((t) => t.id);
  expect(new Set(ids).size).toBe(ids.length);
});
