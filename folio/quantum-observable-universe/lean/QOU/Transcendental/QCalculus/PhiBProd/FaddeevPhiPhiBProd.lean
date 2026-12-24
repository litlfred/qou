import QOU.Transcendental.QCalculus.PhiBProd.TprodDenShift

/-!
# `PhiBProd`, step 12 of 22: `faddeevPhi_phiBProd`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T2 faddeevPhi_phiBProd
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-! ## The class instance -/

/-- **`phiBProd` inhabits `FaddeevPhi`** (given the two analytic convergence
facts as explicit hypotheses — see the module docstring).  This turns the
conjecture-class into a theorem-class on the product-supported branch: the
open content that remains is (a) the `Multipliable` discharge (geometric
bounds, `Im b² > 0`) and (b) the `|q| = 1` fibre regime, where the product
diverges and only the contour integral defines `Φ_b`. -/
theorem faddeevPhi_phiBProd (b : ℂ) (hb : 0 < b.re)
    (hnum : ∀ w : ℂ, Multipliable (numFactor b w))
    (hden : ∀ w : ℂ, Multipliable (denFactor b w)) :
    FaddeevPhi b (phiBProd b) := by
  have hb0 : b ≠ 0 := by
    intro h
    rw [h] at hb
    simp at hb
  refine ⟨hb, ?_, ?_⟩
  · -- b-shift: numerator telescopes, denominator invariant.
    intro z
    have hden_eq : (fun k => denFactor b (z - I * (b / 2)) k)
        = fun k => denFactor b (z + I * (b / 2)) k :=
      funext (denFactor_shift_b_invariant hb0 z)
    unfold phiBProd
    rw [hden_eq, tprod_num_shift b z (hnum _), mul_div_assoc]
  · -- 1/b-shift (guarded): numerator invariant, denominator telescopes.
    intro z hpre
    have hnum_eq : (fun k => numFactor b (z - I / (2 * b)) k)
        = fun k => numFactor b (z + I / (2 * b)) k :=
      funext (numFactor_shift_binv_invariant hb0 z)
    unfold phiBProd
    rw [hnum_eq, tprod_den_shift hb0 z (hden _)]
    rw [eq_comm, mul_div_assoc']
    exact (mul_div_mul_left _ _ hpre).symm ▸ rfl

end QOU.MathlibExt.PhiBProd
