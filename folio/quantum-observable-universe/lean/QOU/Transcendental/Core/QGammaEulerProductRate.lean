import QOU.Core.QGammaEulerBound
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# The q-Gamma Euler product is a located cut at the real place

Place 1 of the q-Gamma continuation. Everything algebraic is in
`QOU.Core.QGammaEulerBound` (the tail bound) and `QOU.Core.QGammaEulerTower` (the finite places
`(qⁿ)`), stated over any ordered field. The single archimedean statement is that `ℝ` carries
an exponential-like map (`Real.exp`: `exp(x+y) = exp x · exp y`, `1 + x ≤ exp x`) with `qⁿ → 0` for `q < 1`.
With it, for `0 < q < 1` the realised Euler-product stages form a located cut.

Archimedean step: T2 eulerStep_located

No empirical value enters this file.
-/

namespace QOU.Transcendental.QGammaEulerProductRate

open QOU.Core.QGammaEulerBound QOU.Core.QGammaEulerTower QOU.Core.QGammaTower QOU.Core.ArchimedeanStep

/-- `ℝ` carries an exponential-like map. -/
noncomputable def realExpLike : ExpLike ℝ where
  E := Real.exp
  E_zero := Real.exp_zero
  E_add := Real.exp_add
  E_pos := Real.exp_pos
  one_add_le x := by linarith [Real.add_one_le_exp x]
  pow_lt {q B ε} hε hB hq0 hq1 := by
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (div_pos hε (by linarith : 0 < B + 1)) hq1
    refine ⟨n, ?_⟩
    calc B * q ^ n ≤ B * (ε / (B + 1)) := by gcongr
      _ < ε := by rw [mul_div_assoc', div_lt_iff₀ (by linarith)]; nlinarith

/-- The Euler product as an adelic step at the real place: finite places `(qⁿ)` from Core,
one explicit rate. -/
noncomputable def eulerStep {R : Type*} [CommRing R] (φ : R →+* ℝ) (q a : R)
    (h0 : 0 < φ q) (h1 : φ q < 1) : AdelicStep R ℝ where
  tower := eulerCut q a
  real := φ
  rate n := eulerRate realExpLike (φ a) (φ q) (1 - φ q)⁻¹ n
  tail n m hnm := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hnm
    have hmap : ∀ j, φ (cPoch q a j) = cPoch (φ q) (φ a) j := fun j => by
      simp [cPoch, map_prod]
    show |φ (cPoch q a (n + k)) - φ (cPoch q a n)| ≤ _
    rw [hmap, hmap]
    exact euler_tail realExpLike h0 h1 (mul_inv_cancel₀ (by linarith : (1 - φ q) ≠ 0)) (φ a) n k
  rate_small ε hε :=
    eulerRate_small realExpLike (φ a) h0 h1 (mul_inv_cancel₀ (by linarith : (1 - φ q) ≠ 0)) hε

/-- **For `0 < q < 1` the realised Euler-product stages form a located cut.** -/
theorem eulerStep_located {R : Type*} [CommRing R] (φ : R →+* ℝ) (q a : R)
    (h0 : 0 < φ q) (h1 : φ q < 1) : (eulerStep φ q a h0 h1).realCut.Located :=
  (eulerStep φ q a h0 h1).located

end QOU.Transcendental.QGammaEulerProductRate
