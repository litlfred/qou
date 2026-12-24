/**
 * Calibration for `detectProductOnlyFields` (pattern
 * `product-underdetermined-fields`, bean `qou-qcy6`).
 *
 * Two classes that differ only in one field: in `ProdOnly` the scalar fields
 * `y_lambda` and `chi` occur only as the product `y_lambda 0 * chi 0 w`, so
 * rescaling one by a unit and the other by its inverse satisfies every field
 * and the detector must fire. `ProdNormalised` adds `chi 0 0 = 1`, which pins
 * the scale, so it must stay silent. A third class encodes a unit honestly as
 * `q * q_inv = 1` and must also stay silent.
 *
 * Run:  bun test folio/pipeline/lean-vacuity-product-fields.test.ts
 */
import { test, expect } from "bun:test";
import { mkdtempSync, writeFileSync, readFileSync } from "node:fs";
import { join, resolve } from "node:path";
import { tmpdir } from "node:os";
import { spawnSync } from "node:child_process";

const REPO_ROOT = resolve(import.meta.dir, "..", "..");
const SCRIPT = resolve(REPO_ROOT, "folio/pipeline/lean-vacuity-axiom-audit.ts");

const LEAN = `namespace Cal

class ProdOnly (R : Type) [CommRing R] where
  y_lambda : Nat → R
  chi : Nat → Nat → R
  trace : Nat → R
  frobenius_pairing : ∀ w : Nat, trace w = y_lambda 0 * chi 0 w

class ProdNormalised (R : Type) [CommRing R] where
  y_lambda : Nat → R
  chi : Nat → Nat → R
  trace : Nat → R
  frobenius_pairing : ∀ w : Nat, trace w = y_lambda 0 * chi 0 w
  chi_one : chi 0 0 = 1

class UnitPair (R : Type) [CommRing R] where
  q : R
  q_inv : R
  inv_right : q * q_inv = 1

end Cal
`;

test("product-only scalar fields fire; a normalised or inverse pair does not", () => {
  const dir = mkdtempSync(join(tmpdir(), "vacuity-product-"));
  writeFileSync(join(dir, "Cal.lean"), LEAN);
  const out = join(dir, "out.json");
  const r = spawnSync("bun", ["run", SCRIPT, dir, "--json", out, "--quiet"], {
    cwd: REPO_ROOT,
    encoding: "utf8",
  });
  expect([0, 1]).toContain(r.status);
  const flagged = JSON.parse(readFileSync(out, "utf8")).flagged as Record<
    string,
    { pattern: string; decl: string }[]
  >;
  const hits = Object.values(flagged).flat();
  const named = hits
    .filter((h) => h.pattern === "product-underdetermined-fields")
    .map((h) => h.decl);
  expect(named.some((n) => n.includes("ProdOnly"))).toBe(true);
  expect(named.some((n) => n.includes("ProdNormalised"))).toBe(false);
  expect(named.some((n) => n.includes("UnitPair"))).toBe(false);
});
