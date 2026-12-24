import QOU.Observations.QCltMarkovSecondMoment
import QOU.Core.LagrangeSpectralWeight

/-!
# Level one of the Temperley–Lieb tower: the spectrum of `S_1` and its two weights

Let `T` be a Markov trace on the Temperley–Lieb tower with loop value `δ` and Markov parameter
`ε`, and `S_1 = e_0 − ε`. Since `e_0² = δ e_0`, the element `S_1` is annihilated by
`(X + ε)(X − δ + ε)`, so its spectrum lies in `{−ε, δ − ε}`. When `δ ≠ 0` these two values are
distinct, and the trace gives them the weights `1 − ε/δ` and `ε/δ`: the Lagrange idempotent of
`δ − ε` is `e_0/δ`, whose trace is `ε/δ`.

* `S_one`, `specOne_ne`, `ann_one`: over any commutative ring.
* `wS_one_top`, `wS_one_bot`: over any commutative ring in which `δ` is a unit, with the
  Lagrange idempotents `idem` of `QOU.Core.LagrangeSpectralWeight`, which divide by
  `δ = (δ − ε) − (−ε)`.

These are the algebraic steps of `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure`,
which keeps only the step to a probability law on `ℝ`.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Core.QCltMarkovLevelOne

open Finset Polynomial
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Core.LagrangeSpectralWeight

section Ring

variable {K : Type*} [CommRing K] [DecidableEq K] {δ ε : K}

/-- The spectrum of `S_1 = e_0 − ε`: `{−ε, δ − ε}`. -/
noncomputable def specOne (δ ε : K) : Finset K := {-ε, δ - ε}

omit [DecidableEq K] in
theorem S_one : S (δ := δ) ε 1 = gen (0 : Fin 1) - algebraMap K _ ε := by
  simp [S, QOU.Observations.QCltMarkovSecondMoment.X]

omit [DecidableEq K] in
theorem specOne_ne (hδ : δ ≠ 0) : -ε ≠ δ - ε := by
  intro h; apply hδ; linear_combination -h

/-- `(S_1 + ε)(S_1 − δ + ε) = e_0 (e_0 − δ) = 0`. -/
theorem ann_one (hδ : δ ≠ 0) : aeval (S (δ := δ) ε 1) (Lagrange.nodal (specOne δ ε) id) = 0 := by
  rw [Lagrange.nodal, specOne, prod_insert (by simpa using specOne_ne hδ), prod_singleton]
  simp only [map_mul, map_sub, aeval_X, aeval_C, id, S_one, Algebra.algebraMap_eq_smul_one]
  have hsq := e_sq' (K := K) (δ := δ) (0 : Fin 1)
  rw [show gen (δ := δ) (0 : Fin 1) - ε • (1 : TLFin K δ 1) - (δ • 1 - ε • 1)
      = gen 0 - δ • 1 by abel,
    show gen (δ := δ) (0 : Fin 1) - ε • (1 : TLFin K δ 1) - (-ε) • 1 = gen 0 by
      rw [neg_smul, sub_neg_eq_add, sub_add_cancel],
    mul_sub, mul_smul_comm, mul_one]
  exact sub_eq_zero.2 hsq

end Ring

section Weights

variable {K : Type*} [CommRing K] [DecidableEq K] [Nontrivial K] {δ ε : K} (T : MarkovTower δ ε)

theorem specOne_erase_top (hδ : IsUnit δ) : (specOne δ ε).erase (δ - ε) = {-ε} := by
  rw [specOne, erase_insert_of_ne (specOne_ne hδ.ne_zero), erase_singleton, insert_empty]

theorem specOne_erase_bot (hδ : IsUnit δ) : (specOne δ ε).erase (-ε) = {δ - ε} := by
  rw [specOne, erase_insert_eq_erase, erase_eq_of_notMem (by rw [mem_singleton]; exact (specOne_ne hδ.ne_zero))]

/-- The weight of `δ − ε` is `ε/δ`. -/
theorem wS_one_top (hδ : IsUnit δ) :
    T.τ 1 (aeval (S (δ := δ) ε 1) (idem (specOne δ ε) (δ - ε))) = ε * Ring.inverse δ := by
  rw [idem, specOne_erase_top hδ, prod_singleton, show δ - ε - -ε = δ by ring]
  simp only [map_mul, map_sub, aeval_X, aeval_C, S_one, Algebra.algebraMap_eq_smul_one, map_neg]
  rw [sub_neg_eq_add, sub_add_cancel, smul_mul_assoc, one_mul, map_smul, tau_e T, smul_eq_mul, mul_comm]

/-- The weight of `−ε` is `1 − ε/δ`. -/
theorem wS_one_bot (hδ : IsUnit δ) :
    T.τ 1 (aeval (S (δ := δ) ε 1) (idem (specOne δ ε) (-ε))) = 1 - ε * Ring.inverse δ := by
  rw [idem, specOne_erase_bot hδ, prod_singleton, show -ε - (δ - ε) = -δ by ring]
  simp only [map_mul, map_sub, aeval_X, aeval_C, S_one, Algebra.algebraMap_eq_smul_one]
  rw [show gen (δ := δ) (0 : Fin 1) - ε • (1 : TLFin K δ 1) - (δ • 1 - ε • 1) = gen 0 - δ • 1 by
    abel, smul_mul_assoc, one_mul, map_smul, map_sub, map_smul, tau_e T, tau_one T,
    smul_eq_mul, smul_eq_mul, mul_one]
  have h1 : Ring.inverse (-δ) = -Ring.inverse δ := by
    obtain ⟨u, rfl⟩ := hδ
    rw [← Units.val_neg, Ring.inverse_unit, Ring.inverse_unit, inv_neg, Units.val_neg]
  have h2 : δ * Ring.inverse δ = 1 := Ring.mul_inverse_cancel _ hδ
  rw [h1]
  linear_combination h2

end Weights

end QOU.Core.QCltMarkovLevelOne
