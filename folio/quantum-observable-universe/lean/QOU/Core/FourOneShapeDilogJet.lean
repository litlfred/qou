import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The per-tetrahedron quantum-dilogarithm jet at the 4₁ shape: closed forms and parity

Each of the two ideal tetrahedra of the 4₁ complement carries one quantum dilogarithm. The
Faddeev quantum dilogarithm satisfies the quantum pentagon (the 2–3 Pachner / braid relation)
and the inversion relation `Φ(z)·Φ(−z) = const·e^{πiz²}`. Its expansion in `ħ = 2πi b²` is
(Faddeev–Kashaev; Andersen–Kashaev, arXiv:1109.6295; Garoufalidis–Kashaev, arXiv:2008.12465)

  `log Φ ~ Σ_{n ≥ 0} ħ^{2n−1} · B_{2n}(1/2)/(2n)! · Li_{2−2n}(x)`,

with only **odd** powers of `ħ`: the inversion relation (the folding of the pair of tetrahedra)
kills every even order, so in particular the quadratic term. The coefficients beyond the
leading `Li₂` are the negative-index polylogarithms `Li_{−m}(x) = P_m(x)/(1 − x)^{m+1}`, rational
functions with Eulerian numerators. (The expansion itself is cited, not formalised here.)

This file proves the algebra that makes every coefficient a **closed form** at the 4₁ shape
`x = ζ₆` (a root of `ω² − ω + 1`), with no `ℝ`, no limit and no `ε–δ`:

* `oneSub_mul_self`: `(1 − ω)·ω = 1`, so `1 − ζ₆` is a unit and `Li_{−m}(ζ₆)` has **no
  denominator**: `negPolylogAt m ω = P_m(ω)·ω^{m+1}` (`negPolylogAt_spec`).
* `negPolylogAt_zero … _eight`: the explicit values. With `s = 2ω − 1` (`s² = −3`, so `s = i√3`):
  `Li₀ = ω − 1`, `Li_{−1} = −1`, `Li_{−2} = −s`, `Li_{−3} = 5`, `Li_{−4} = 11 s`,
  `Li_{−5} = −91`, `Li_{−6} = −301 s`, `Li_{−7} = 3485`, `Li_{−8} = 15371 s`.
  Every even index `≥ 2` is an integer multiple of `i√3`, every odd index an integer.
* `inversion_parity`: the mechanism, abstractly. If a derivation-like additive `D` (`θ = z d/dz`)
  anticommutes with a ring involution `σ` (`z ↦ 1/z`) and `σ f₀ = −1 − f₀` (true for
  `f₀ = z/(1−z)`), then `σ(Dᵐ f₀) = (−1)^{m+1} Dᵐ f₀` for `m ≥ 1`. On the unit circle `σ` is
  complex conjugation, so this is the parity seen in the values above.

Consequence (with the cited expansion): every per-tetrahedron correction of order `ħ^{2n−1}`,
`n ≥ 2`, at the 4₁ shape equals `B_{2n}(1/2)/(2n)! · c_n · i√3` with `c_n ∈ ℤ`: an exact element
of `ℚ·i√3`. The error terms are closed forms in `ℚ(√−3)`, not free remainders. The expansion
is divergent (Gevrey-1), so a numerical bound still needs optimal truncation; that step is not
in this file.

-- Ref: [andersen-kashaev2011] J. E. Andersen, R. Kashaev, A TQFT from quantum Teichmüller theory, arXiv:1109.6295.
-- Ref: [garoufalidis-kashaev2021] S. Garoufalidis, R. Kashaev, Resurgence of Faddeev's quantum dilogarithm, arXiv:2008.12465.
-- Ref: [faddeev-kashaev1994] L. D. Faddeev, R. M. Kashaev, Quantum dilogarithm, Mod. Phys. Lett. A 9 (1994).
-/

namespace QOU.Core.FourOneShapeDilogJet

open Polynomial

/-! ## The mechanism: inversion anticommutes with `θ = z d/dz` -/

section Parity

variable {A : Type*} [CommRing A]

theorem iterate_neg (D : A →+ A) (m : ℕ) (x : A) : D^[m] (-x) = -(D^[m] x) := by
  induction m generalizing x with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply, Function.iterate_succ_apply, map_neg, ih]

theorem iterate_neg_one_pow_mul (D : A →+ A) (m k : ℕ) (x : A) :
    D^[m] ((-1) ^ k * x) = (-1) ^ k * D^[m] x := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h : (-1 : A) ^ (k + 1) * x = -((-1) ^ k * x) := by ring
    rw [h, iterate_neg, ih]; ring

theorem sigma_iterate (D : A →+ A) (σ : A →+* A) (hσD : ∀ a, σ (D a) = -D (σ a)) (m : ℕ)
    (a : A) : σ (D^[m] a) = (-1) ^ m * D^[m] (σ a) := by
  induction m generalizing a with
  | zero => simp
  | succ m ih =>
    have h1 : D ((-1) ^ m * D^[m] (σ a)) = (-1) ^ m * D (D^[m] (σ a)) := by
      simpa using iterate_neg_one_pow_mul D 1 m (D^[m] (σ a))
    rw [Function.iterate_succ_apply', hσD, ih, h1, Function.iterate_succ_apply']
    ring

/-- **Inversion parity.** If `σ` anticommutes with `D`, `D 1 = 0` and `σ f₀ = −1 − f₀`, then
`σ (Dᵐ f₀) = (−1)^{m+1} Dᵐ f₀` for every `m ≥ 1`. -/
theorem inversion_parity (D : A →+ A) (σ : A →+* A) (hD1 : D 1 = 0)
    (hσD : ∀ a, σ (D a) = -D (σ a)) {f₀ : A} (hf₀ : σ f₀ = -1 - f₀) {m : ℕ} (hm : 1 ≤ m) :
    σ (D^[m] f₀) = (-1) ^ (m + 1) * D^[m] f₀ := by
  rw [sigma_iterate D σ hσD, hf₀]
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  have h1 : D^[k + 1] (-1 - f₀) = -(D^[k + 1] f₀) := by
    rw [Function.iterate_succ_apply, map_sub, map_neg, hD1, neg_zero, zero_sub, iterate_neg,
      Function.iterate_succ_apply]
  rw [h1, pow_succ (-1 : A) (k + 1)]
  ring

end Parity

/-! ## Negative-index polylogarithms and their values at `ζ₆` -/

/-- Numerators of `Li_{−m}(z) = P_m(z)/(1 − z)^{m+1}`: `P₀ = X` and
`P_{m+1} = X·((1 − X)·P_m′ + (m+1)·P_m)` (from `Li_{−(m+1)} = z·d/dz Li_{−m}`). -/
noncomputable def negPolylogNum : ℕ → ℤ[X]
  | 0 => X
  | m + 1 => X * ((1 - X) * derivative (negPolylogNum m) + ((m + 1 : ℕ) : ℤ[X]) * negPolylogNum m)

section Values

variable {R : Type*} [CommRing R] {ω : R}

/-- `1 − ζ₆` is a unit with inverse `ζ₆`. -/
theorem oneSub_mul_self (hω : ω ^ 2 - ω + 1 = 0) : (1 - ω) * ω = 1 := by
  linear_combination -hω

/-- `Li_{−m}(ζ₆)`, with the denominator `(1 − ζ₆)^{m+1}` replaced by `ζ₆^{m+1}`. -/
noncomputable def negPolylogAt (m : ℕ) (ω : R) : R :=
  (negPolylogNum m).eval₂ (Int.castRingHom R) ω * ω ^ (m + 1)

/-- **No denominators.** `(1 − ζ₆)^{m+1} · Li_{−m}(ζ₆) = P_m(ζ₆)`. -/
theorem negPolylogAt_spec (hω : ω ^ 2 - ω + 1 = 0) (m : ℕ) :
    (1 - ω) ^ (m + 1) * negPolylogAt m ω = (negPolylogNum m).eval₂ (Int.castRingHom R) ω := by
  unfold negPolylogAt
  rw [mul_comm, mul_assoc, ← mul_pow, mul_comm ω, oneSub_mul_self hω, one_pow, mul_one]

theorem negPolylogNum_zero : negPolylogNum 0 = X := rfl

theorem negPolylogNum_one : negPolylogNum 1 = X := by
  simp [negPolylogNum]

theorem negPolylogNum_two : negPolylogNum 2 = X ^ 2 + X := by
  rw [negPolylogNum, negPolylogNum_one]; simp; ring

theorem negPolylogNum_three : negPolylogNum 3 = X ^ 3 + 4 * X ^ 2 + X := by
  rw [negPolylogNum, negPolylogNum_two]; simp; ring

theorem negPolylogNum_four :
    negPolylogNum 4 = X ^ 4 + 11 * X ^ 3 + 11 * X ^ 2 + X := by
  rw [negPolylogNum, negPolylogNum_three]; simp; ring

theorem negPolylogNum_five :
    negPolylogNum 5 = X ^ 5 + 26 * X ^ 4 + 66 * X ^ 3 + 26 * X ^ 2 + X := by
  rw [negPolylogNum, negPolylogNum_four]; simp; ring

theorem negPolylogNum_six :
    negPolylogNum 6 = X ^ 6 + 57 * X ^ 5 + 302 * X ^ 4 + 302 * X ^ 3 + 57 * X ^ 2 + X := by
  rw [negPolylogNum, negPolylogNum_five]; simp; ring

theorem negPolylogNum_seven :
    negPolylogNum 7 = X ^ 7 + 120 * X ^ 6 + 1191 * X ^ 5 + 2416 * X ^ 4 + 1191 * X ^ 3
      + 120 * X ^ 2 + X := by
  rw [negPolylogNum, negPolylogNum_six]; simp; ring

theorem negPolylogNum_eight :
    negPolylogNum 8 = X ^ 8 + 247 * X ^ 7 + 4293 * X ^ 6 + 15619 * X ^ 5 + 15619 * X ^ 4
      + 4293 * X ^ 3 + 247 * X ^ 2 + X := by
  rw [negPolylogNum, negPolylogNum_seven]; simp; ring

variable (hω : ω ^ 2 - ω + 1 = 0)
include hω

theorem negPolylogAt_zero : negPolylogAt 0 ω = ω - 1 := by
  simp [negPolylogAt, negPolylogNum_zero]; linear_combination hω

theorem negPolylogAt_one : negPolylogAt 1 ω = -1 := by
  simp [negPolylogAt, negPolylogNum_one]; linear_combination (ω + 1) * hω

theorem negPolylogAt_two : negPolylogAt 2 ω = -(2 * ω - 1) := by
  simp [negPolylogAt, negPolylogNum_two]
  linear_combination (ω ^ 3 + 2 * ω ^ 2 + ω - 1) * hω

theorem negPolylogAt_three : negPolylogAt 3 ω = 5 := by
  simp [negPolylogAt, negPolylogNum_three]
  linear_combination (ω ^ 5 + 5 * ω ^ 4 + 5 * ω ^ 3 - 5 * ω - 5) * hω

theorem negPolylogAt_four : negPolylogAt 4 ω = 11 * (2 * ω - 1) := by
  simp [negPolylogAt, negPolylogNum_four]
  linear_combination (ω ^ 7 + 12 * ω ^ 6 + 22 * ω ^ 5 + 11 * ω ^ 4 - 11 * ω ^ 3 - 22 * ω ^ 2
    - 11 * ω + 11) * hω

theorem negPolylogAt_five : negPolylogAt 5 ω = -91 := by
  simp [negPolylogAt, negPolylogNum_five]
  linear_combination (ω ^ 9 + 27 * ω ^ 8 + 92 * ω ^ 7 + 91 * ω ^ 6 - 91 * ω ^ 4 - 91 * ω ^ 3
    + 91 * ω + 91) * hω

theorem negPolylogAt_six : negPolylogAt 6 ω = -301 * (2 * ω - 1) := by
  simp [negPolylogAt, negPolylogNum_six]
  linear_combination (ω ^ 11 + 58 * ω ^ 10 + 359 * ω ^ 9 + 603 * ω ^ 8 + 301 * ω ^ 7
    - 301 * ω ^ 6 - 602 * ω ^ 5 - 301 * ω ^ 4 + 301 * ω ^ 3 + 602 * ω ^ 2 + 301 * ω - 301) * hω

theorem negPolylogAt_seven : negPolylogAt 7 ω = 3485 := by
  simp [negPolylogAt, negPolylogNum_seven]
  linear_combination (ω ^ 13 + 121 * ω ^ 12 + 1311 * ω ^ 11 + 3606 * ω ^ 10 + 3486 * ω ^ 9
    - 3485 * ω ^ 7 - 3485 * ω ^ 6 + 3485 * ω ^ 4 + 3485 * ω ^ 3 - 3485 * ω - 3485) * hω

theorem negPolylogAt_eight : negPolylogAt 8 ω = 15371 * (2 * ω - 1) := by
  simp [negPolylogAt, negPolylogNum_eight]
  linear_combination (ω ^ 15 + 248 * ω ^ 14 + 4540 * ω ^ 13 + 19911 * ω ^ 12 + 30990 * ω ^ 11
    + 15372 * ω ^ 10 - 15371 * ω ^ 9 - 30742 * ω ^ 8 - 15371 * ω ^ 7 + 15371 * ω ^ 6
    + 30742 * ω ^ 5 + 15371 * ω ^ 4 - 15371 * ω ^ 3 - 30742 * ω ^ 2 - 15371 * ω + 15371) * hω

/-- `s = 2ζ₆ − 1` squares to `−3`: it is `i√3`. -/
theorem two_mul_sub_one_sq : (2 * ω - 1) ^ 2 = -3 := by
  linear_combination 4 * hω

end Values

end QOU.Core.FourOneShapeDilogJet
