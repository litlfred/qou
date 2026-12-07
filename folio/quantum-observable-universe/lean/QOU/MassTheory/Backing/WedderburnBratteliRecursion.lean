import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import HeckeTemperleyLieb.OcneanuWeightBranching
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# Backing for `prop:wedderburn-bratteli-recursion`

At the Markov parameter `z = q³/(q²+1)` (convention D), with `w_λ = ocneanuWeight q z λ` the
per-cell product formula of Ocneanu–Jones–Wenzl for the Markov-trace weights:

1. every Young diagram with three or more rows has weight `0`;
2. on the two-row shape `(a, b)`, `a ≥ b`, the weight is `y_(a,b) = [a − b + 1]_q / [2]_q^{a+b}`;
3. restriction: `y_(a,b) = y_(a+1,b) + y_(a,b+1)` (on the diagonal the second shape gets `[0]_q = 0`);
4. single edge: `[2]_q [d]_q y_(a+1,b) = [d+1]_q y_(a,b)` and `[2]_q [d]_q y_(a,b+1) = [d−1]_q y_(a,b)`,
   `d = a − b + 1`.

`wedderburn_bratteli_recursion_full` bundles all four. The weight formula `ocneanuWeight` is the
cited input (Jones 1987, Wenzl 1988); everything after it is proved here.

Base: a field `K`, with genericity of `q` as hypotheses (`q ≠ 0`, `q² + 1 ≠ 0`, `q² ≠ 1`,
`q²` not a root of unity). The block's own sibling file imports a module without an olean
(`QOU.MassTheory.TwoRowBratteliWeights`); the closed-form identification is re-proved here from the
olean-backed `HeckeTemperleyLieb` lemmas.
-/

namespace QOU.MassTheory.Backing.WedderburnBratteliRecursion

open QOU.SchurWeyl QOU.QBeta.WenzlWeight QOU.QInteger Finset

section Field

variable {K : Type*} [Field K]

/-- Convention-D two-row weight `y_(a,b) = [a − b + 1]_q / [2]_q^{a+b}`. -/
noncomputable def y (q : K) (a b : ℕ) : K :=
  qIntBalZ q ((a : ℤ) - b + 1) / (q + q⁻¹) ^ (a + b)

/-- `[d+1]_q + [d−1]_q = [2]_q · [d]_q`. -/
theorem qIntBalZ_add_sub {q : K} (hq : q ≠ 0) (d : ℤ) :
    qIntBalZ q (d + 1) + qIntBalZ q (d - 1) = (q + q⁻¹) * qIntBalZ q d := by
  simp only [qIntBalZ_def]
  rw [← add_div, mul_div_assoc']
  congr 1
  rw [zpow_add₀ hq, zpow_sub₀ hq, show -(d + 1) = -d - 1 by ring,
    show -(d - 1) = -d + 1 by ring, zpow_sub₀ hq, zpow_add₀ hq, zpow_one]
  field_simp
  ring

/-- **Closed form.** The convention-D Ocneanu weight of the two-row diagram `(a, b)` is `y_(a,b)`. -/
theorem twoRow_weight_eq_y {q : K} (hq : q ≠ 0) (hq21 : q ^ 2 + 1 ≠ 0) (h1 : q ^ 2 ≠ 1)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1) {a b : ℕ} (h : b ≤ a) :
    ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow a b h) = y q a b := by
  rw [ocneanuWeight_conventionD_eq_schurPrincipal q hq hq21, card_twoRow,
    schurPrincipal_twoRow (q ^ 2) hgen h, y]
  obtain ⟨d, rfl⟩ : ∃ d, a = b + d := ⟨a - b, by omega⟩
  rw [show b + d - b = d by omega,
    show ((↑(b + d) : ℤ) - b + 1) = ((d + 1 : ℕ) : ℤ) by push_cast; ring, qIntBalZ_def,
    zpow_neg, zpow_natCast]
  set S := ∑ i ∈ Finset.range (d + 1), (q ^ 2) ^ i with hS
  have hgeom : S * (q ^ 2 - 1) = (q ^ 2) ^ (d + 1) - 1 := geom_sum_mul _ _
  have hm1 : q ^ 2 - 1 ≠ 0 := sub_ne_zero.2 h1
  have hsplit : q + q⁻¹ = (q ^ 2 + 1) / q := by field_simp
  have hsub : q - q⁻¹ = (q ^ 2 - 1) / q := by field_simp
  rw [hsplit, hsub, div_pow]
  have hS' : S = ((q ^ 2) ^ (d + 1) - 1) / (q ^ 2 - 1) := by
    rw [← hgeom]; field_simp
  rw [hS']
  field_simp
  ring

/-- **Three rows vanish.** -/
theorem three_rows_eq_zero {q : K} (hq21 : q ^ 2 + 1 ≠ 0) (mu : YoungDiagram)
    (h : 0 < mu.rowLen 2) : ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) mu = 0 :=
  ocneanuWeight_conventionD_eq_zero_of_three_rows q hq21 mu h

/-- **Restriction rule** `y_(a,b) = y_(a+1,b) + y_(a,b+1)`. -/
theorem restriction {q : K} (hq : q ≠ 0) (h2 : q + q⁻¹ ≠ 0) (a b : ℕ) :
    y q a b = y q (a + 1) b + y q a (b + 1) := by
  simp only [y]
  have hk := qIntBalZ_add_sub hq ((a : ℤ) - b + 1)
  have e1 : ((↑(a + 1) : ℤ) - b + 1) = (a : ℤ) - b + 1 + 1 := by push_cast; ring
  have e2 : ((a : ℤ) - ↑(b + 1) + 1) = (a : ℤ) - b + 1 - 1 := by push_cast; ring
  rw [e1, e2, show a + 1 + b = a + b + 1 by ring, show a + (b + 1) = a + b + 1 by ring,
    ← add_div, hk, pow_succ]
  generalize q + q⁻¹ = t at h2 ⊢
  field_simp

/-- On the diagonal the formula gives `(a, a+1)` the weight `[0]_q = 0`. -/
theorem diag_succ (q : K) (a : ℕ) : y q a (a + 1) = 0 := by
  simp [y]

/-- Single edge, first row. -/
theorem edge_row {q : K} (h2 : q + q⁻¹ ≠ 0) (a b : ℕ) :
    (q + q⁻¹) * qIntBalZ q ((a : ℤ) - b + 1) * y q (a + 1) b =
      qIntBalZ q ((a : ℤ) - b + 1 + 1) * y q a b := by
  simp only [y]
  rw [show ((↑(a + 1) : ℤ) - b + 1) = (a : ℤ) - b + 1 + 1 by push_cast; ring,
    show a + 1 + b = a + b + 1 by ring, pow_succ]
  generalize q + q⁻¹ = t at h2 ⊢
  field_simp

/-- Single edge, second row. -/
theorem edge_col {q : K} (h2 : q + q⁻¹ ≠ 0) (a b : ℕ) :
    (q + q⁻¹) * qIntBalZ q ((a : ℤ) - b + 1) * y q a (b + 1) =
      qIntBalZ q ((a : ℤ) - b + 1 - 1) * y q a b := by
  simp only [y]
  rw [show ((a : ℤ) - ↑(b + 1) + 1) = (a : ℤ) - b + 1 - 1 by push_cast; ring,
    show a + (b + 1) = a + b + 1 by ring, pow_succ]
  generalize q + q⁻¹ = t at h2 ⊢
  field_simp

/-- **`prop:wedderburn-bratteli-recursion`, all four parts.** At `z = q³/(q²+1)` and generic `q`:
three-row weights vanish; the two-row weight is `[a−b+1]_q/[2]_q^{a+b}`; the restriction rule;
and the two single-edge rules. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/wedderburn-bratteli-recursion.md
theorem wedderburn_bratteli_recursion_full {q : K} (hq : q ≠ 0) (hq21 : q ^ 2 + 1 ≠ 0)
    (h1 : q ^ 2 ≠ 1) (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1) (h2 : q + q⁻¹ ≠ 0) :
    (∀ mu : YoungDiagram, 0 < mu.rowLen 2 → ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) mu = 0) ∧
    (∀ (a b : ℕ) (h : b ≤ a), ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (twoRow a b h) =
      qIntBalZ q ((a : ℤ) - b + 1) / (q + q⁻¹) ^ (a + b)) ∧
    (∀ a b : ℕ, y q a b = y q (a + 1) b + y q a (b + 1)) ∧
    (∀ a : ℕ, y q a (a + 1) = 0) ∧
    (∀ a b : ℕ, (q + q⁻¹) * qIntBalZ q ((a : ℤ) - b + 1) * y q (a + 1) b =
        qIntBalZ q ((a : ℤ) - b + 1 + 1) * y q a b ∧
      (q + q⁻¹) * qIntBalZ q ((a : ℤ) - b + 1) * y q a (b + 1) =
        qIntBalZ q ((a : ℤ) - b + 1 - 1) * y q a b) :=
  ⟨fun mu h => three_rows_eq_zero hq21 mu h,
   fun _ _ h => twoRow_weight_eq_y hq hq21 h1 hgen h,
   restriction hq h2, diag_succ q,
   fun a b => ⟨edge_row h2 a b, edge_col h2 a b⟩⟩

end Field

end QOU.MassTheory.Backing.WedderburnBratteliRecursion
