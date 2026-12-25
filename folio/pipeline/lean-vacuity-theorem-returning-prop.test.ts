/**
 * Calibration for `detectTheoremReturningProp` (pattern
 * `theorem-returning-prop`, bean `qou-4ekg`).
 *
 * A `theorem` whose declared type is `Prop` (or `ℕ → Prop`, or `Type _`) is a
 * proposition with a `theorem` label, which Lean rejects. The two instances
 * the bean fixed are reproduced here and must fire. Their fixed form, a
 * `def … : Prop`, and an ordinary theorem must not.
 *
 * Run:  bun test folio/pipeline/lean-vacuity-theorem-returning-prop.test.ts
 */
import { test, expect } from "bun:test";
import { mkdtempSync, writeFileSync, readFileSync } from "node:fs";
import { join, resolve } from "node:path";
import { tmpdir } from "node:os";
import { spawnSync } from "node:child_process";

const REPO_ROOT = resolve(import.meta.dir, "..", "..");
const SCRIPT = resolve(REPO_ROOT, "folio/pipeline/lean-vacuity-axiom-audit.ts");

const LEAN = `namespace Cal

theorem electron_shell_capacity_2n2 (n : ℕ) : Prop :=
  ∃ capacity : ℕ → ℕ, capacity n = 2 * n ^ 2

lemma family_of_props : ℕ → Prop :=
  fun n => n = n

theorem a_type (n : ℕ) : Type :=
  Fin n

def electron_shell_capacity_fixed (capacity : ℕ → ℕ) : Prop :=
  ∀ n : ℕ, capacity n = 2 * n ^ 2

theorem two_add (n : ℕ) : n + 2 = 2 + n := by
  omega

end Cal
`;

test("a theorem typed by a universe fires; a def : Prop and a real theorem do not", () => {
  const dir = mkdtempSync(join(tmpdir(), "vacuity-thmprop-"));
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
  const named = Object.values(flagged)
    .flat()
    .filter((h) => h.pattern === "theorem-returning-prop")
    .map((h) => h.decl.replace(/^.*\./, ""))
    .sort();
  expect(named).toEqual(["a_type", "electron_shell_capacity_2n2", "family_of_props"]);
});
