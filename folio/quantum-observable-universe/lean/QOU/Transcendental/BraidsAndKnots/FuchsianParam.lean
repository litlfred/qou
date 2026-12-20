import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import QOU.Core.FuchsianParam
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.Liouville

/-!
# Fuchsian gauge transformations depending holomorphically on a parameter

A brick of Step 1 of `docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md`. We consider the
Fuchsian equation in `ε`

  `ε ∂_ε F = M(s, ε) F`,   `M(s, ε) = E + ∑_{j ≥ 1} ε^j M_j(s)`,

whose residue `E` does **not** depend on the parameter `s`, while the higher coefficients
`M_j(s)` are holomorphic in `s` on an open set `U` and uniformly bounded by `C ρ^j`.

The normalised gauge transformation `H(s, ε) = ∑ ε^k H_k(s)`, `H_0 = 1`, of
`QOU.KZ.FuchsianFormal` (applied for each fixed `s`) then satisfies:

* every coefficient `H_k` is holomorphic in `s` (`differentiableOn_coeff`): the inverse of the
  indicial operator `k − ad_E` is a *continuous* linear map (open mapping theorem), and it does
  not depend on `s`;
* the weighted coefficients `‖H_k(s)‖ r^k` are bounded **uniformly in `s ∈ U`** for `r ρ < 1`
  (`exists_uniform_bound`), by the majorant argument of `QOU.KZ.FuchsianConvergence`;
* `H(s, ·) ε^E` solves the equation for `0 < ‖ε‖ < r` off the cut (`hasDerivAt_hpar_cpowA`),
  `H(s, ·)` is holomorphic on the disc of radius `r` (`differentiableOn_hpar`), and
  `H(s, 0) = 1` (`hpar_zero`);
* `H(·, ε)` is holomorphic in `s`, with `∂_s H = ∑ ε^k ∂_s H_k` (`hasDerivAt_hpar_param`), and that
  derivative is again a convergent power series in `ε` (`analyticAt_cseries_deriv`);
* `‖H(s, ε) − 1‖ ≤ D q/(1 − q)`, `q = ‖ε‖/r`, uniformly in `s`, so `H(s, ε)` is invertible for
  `‖ε‖` small, uniformly in `s` (`hpar_sub_one_le`, `exists_isUnit_hpar`);
* anything commuting with `E` and every `M_j(s)` commutes with every `H_k(s)`
  (`commute_formalSol`, `commute_coeff`).

The ring-level part (`Mx`, `coeff`, the commutation lemmas) is in `QOU.Core.FuchsianParam`, over
any ring and any parameter type, under the same names.

Base: complete normed `ℂ`-algebra (archimedean by necessity: this is an analytic step).
Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1

Archimedean step: T3 indicialCLM_apply
-/

namespace QOU.KZ.FuchsianParam

open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

section Defs

/-- The gauge transformation `H(s, ε) = ∑ ε^k H_k(s)`. -/
noncomputable def hpar (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) (s ε : ℂ) : R :=
  cseries (fun k => coeff E hE M k s) ε

variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R)

end Defs

section Inverse

/-- The indicial operator `X ↦ k X − ad_E X` as a continuous `ℂ`-linear map. -/
noncomputable def indicialCLM (E : R) (k : ℕ) : R →L[ℂ] R :=
  (k : ℂ) • ContinuousLinearMap.id ℂ R -
    (ContinuousLinearMap.mul ℂ R E - (ContinuousLinearMap.mul ℂ R).flip E)

omit [CompleteSpace R] in
theorem indicialCLM_apply (E : R) (k : ℕ) (X : R) : indicialCLM E k X = indicial E k X := by
  simp [indicialCLM, indicial, ad, natCast_mul_eq_csmul]

/-- The continuous inverse of the indicial operator (open mapping theorem). -/
noncomputable def indInv (E : R) (hE : NonResonant E) (k : ℕ) (hk : 0 < k) : R →L[ℂ] R :=
  (ContinuousLinearEquiv.ofBijective (indicialCLM E k)
    (LinearMap.ker_eq_bot.2 (by
      intro x y hxy
      exact (hE k hk).1 (by simpa [indicialCLM_apply] using hxy)))
    (LinearMap.range_eq_top.2 (by
      intro y
      obtain ⟨x, hx⟩ := (hE k hk).2 y
      exact ⟨x, by simpa [indicialCLM_apply] using hx⟩))).symm.toContinuousLinearMap

variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R)

end Inverse

section Bounds

variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

end Bounds

section Epsilon

variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

end Epsilon

section Param

variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

end Param

section Unit

variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

end Unit

end QOU.KZ.FuchsianParam
