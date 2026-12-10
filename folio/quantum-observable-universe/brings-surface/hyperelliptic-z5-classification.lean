import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.IntervalCases


/-!
# QOU.HyperellipticQuintic.minimal_z5_classification

Classification theorem: a smooth projective Riemann surface of
minimal genus that is hyperelliptic and carries a faithful Z_5
automorphism commuting with the hyperelliptic involution has genus
2 and is isomorphic to X_5 : y² = x⁵ - 1.

The arithmetic content of the proof (Riemann–Hurwitz + orbit
analysis forces the branch-set size to be 6) is formalised here
as a finite-Diophantine lemma.  The full geometric classification
(isomorphism with `HyperellipticQuintic`) requires a general
`HyperellipticCurve` class which is beyond the current scope.

LaTeX label: `thm:hyperelliptic-z5-classification`

**Ground ring**: `ℕ` (arithmetic core).
-/

namespace QOU.X5Classification

/-- The admissible sizes of a `C_5`-invariant subset of `ℙ¹(ℂ)`:
    non-negative combinations `a·5 + b·1` where `a ≥ 0` counts
    size-5 generic orbits and `b ∈ {0, 1, 2}` counts fixed-point
    contributions (the two fixed points of `x ↦ ζ₅·x` on `ℙ¹`). -/
-- Ref: [bolza1887] Bolza, "On binary sextics with linear transformations into themselves," Amer. J. Math. 10 (1887)
def AdmissibleBranchSize (n : ℕ) : Prop :=
  ∃ a b : ℕ, b ≤ 2 ∧ n = 5 * a + b

/-- **Arithmetic core of the classification**:
    the smallest even integer ≥ 4 that is an admissible `C_5`-invariant
    branch-set size is `6`.  This is the Diophantine content of the
    Riemann–Hurwitz argument forcing minimal genus to `g = 2`.

    LaTeX: `\label{thm:hyperelliptic-z5-classification}`
    Ref: [bolza1887] https://doi.org/10.2307/2369402 -/
theorem minimal_z5_branch_size
    (n : ℕ) (h_adm : AdmissibleBranchSize n)
    (h_even : Even n) (h_min : 4 ≤ n) : 6 ≤ n := by
  -- Ref: [bolza1887] https://doi.org/10.2307/2369402
  -- Cases n ∈ {4, 5}: n=4 not admissible (b ≤ 2 forces 5a + b ≤ 2 or
  -- 5a + b ≥ 5); n=5 not even.
  by_contra hlt
  push_neg at hlt
  interval_cases n
  · -- n = 4: not admissible since b ≤ 2 and 5a + b = 4 has no nat solution
    obtain ⟨a, b, hb, hab⟩ := h_adm
    omega
  · -- n = 5: not even
    obtain ⟨k, hk⟩ := h_even
    omega

/-- `6` is an admissible branch size: one generic orbit and one fixed point. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/hyperelliptic-z5-classification.md
theorem six_admissible : AdmissibleBranchSize 6 := ⟨1, 1, by decide, by decide⟩

/-- `4 = 2·1 + 2` is not admissible: no genus-1 double cover has a `C_5`-invariant
    branch set. -/
theorem four_not_admissible : ¬ AdmissibleBranchSize 4 := by
  rintro ⟨a, b, hb, hab⟩
  omega

/-- The decomposition `6 = 5a + b` with `b ≤ 2` is unique: `a = 1`, `b = 1`
    (one size-5 orbit and one fixed point). -/
theorem six_decomposition_unique (a b : ℕ) (hb : b ≤ 2) (h : 6 = 5 * a + b) :
    a = 1 ∧ b = 1 := by
  omega

/-- **Combinatorial core of `thm:hyperelliptic-z5-classification`.** With the
    branch count `n = 2g + 2` (Riemann–Hurwitz for a degree-2 cover of `ℙ¹`) and
    the admissible sizes `5a + b`, `b ≤ 2` (orbits of `x ↦ ζ₅ x` on `ℙ¹`):
    (i) `2g + 2` is admissible at `g = 2` and not at `g = 1`, so every positive
    genus with admissible branch count is at least `2` and the least one is `2`;
    (ii) at `g = 2` the branch set is one generic orbit plus one fixed point,
    uniquely. The geometric inputs (descent of `φ` to an order-5 Möbius map, its
    conjugacy to `x ↦ ζ₅ x`, Riemann–Hurwitz, and that the branch divisor
    determines the curve) rest on [bolza1887] and are not formalised here. -/
-- Ref: [bolza1887] https://doi.org/10.2307/2369402
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/hyperelliptic-z5-classification.md
theorem minimal_z5_classification_core :
    AdmissibleBranchSize (2 * 2 + 2) ∧
    ¬ AdmissibleBranchSize (2 * 1 + 2) ∧
    (∀ g : ℕ, 1 ≤ g → AdmissibleBranchSize (2 * g + 2) → 2 ≤ g) ∧
    (∀ a b : ℕ, b ≤ 2 → 2 * 2 + 2 = 5 * a + b → a = 1 ∧ b = 1) := by
  refine ⟨six_admissible, four_not_admissible, ?_, ?_⟩
  · intro g hg hadm
    by_contra hlt
    have hg1 : g = 1 := by omega
    subst hg1
    exact four_not_admissible hadm
  · intro a b hb h
    exact six_decomposition_unique a b hb h

end QOU.X5Classification
