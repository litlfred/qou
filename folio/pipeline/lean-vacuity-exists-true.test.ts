/**
 * Calibration for the `exists-true-tautology` pattern (bean `qou-si72`).
 *
 * `∃ x, True` must fire bare, under a `∀`, and as every conjunct of a
 * conjunction. A conjunction with one contentful conjunct, and an existential
 * whose body says more than `True`, must not.
 *
 * Run:  bun test folio/pipeline/lean-vacuity-exists-true.test.ts
 */
import { test, expect } from "bun:test";
import { mkdtempSync, writeFileSync, readFileSync } from "node:fs";
import { join, resolve } from "node:path";
import { tmpdir } from "node:os";
import { spawnSync } from "node:child_process";

const REPO_ROOT = resolve(import.meta.dir, "..", "..");
const SCRIPT = resolve(REPO_ROOT, "folio/pipeline/lean-vacuity-axiom-audit.ts");

const LEAN = `namespace Cal

theorem bare : ∃ p : ℕ, True := ⟨0, trivial⟩

theorem under_forall : ∀ n ∈ ([2, 3] : List ℕ), ∃ _w : Fin (n + 1), True := by
  intro n _
  exact ⟨0, trivial⟩

theorem every_conjunct : (∃ a : ℕ, True) ∧ (∃ b : ℤ, True) :=
  ⟨⟨0, trivial⟩, ⟨0, trivial⟩⟩

theorem one_real_conjunct : (∃ a : ℕ, True) ∧ (∃ b : ℕ, b * b = 49) :=
  ⟨⟨0, trivial⟩, ⟨7, by norm_num⟩⟩

theorem real_body (m : ℕ) : ∃ k, True ∧ k + 1 = m + 1 := ⟨m, trivial, by omega⟩

theorem real_forall : ∀ n : ℕ, ∃ k, k = n + 1 ∧ 0 < k := fun n => ⟨n + 1, rfl, by omega⟩

theorem no_type_ascription {a b : ℕ} (h : a = b) := h.symm

end Cal
`;

test("∃ …, True fires bare, under ∀ and in a conjunction; contentful statements do not", () => {
  const dir = mkdtempSync(join(tmpdir(), "vacuity-exists-true-"));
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
    .filter((h) => h.pattern === "exists-true-tautology")
    .map((h) => h.decl.replace(/^.*\./, ""))
    .sort();
  expect(named).toEqual(["bare", "every_conjunct", "under_forall"]);
});
