/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.BringsSurface.KuribayashiKomiyaQuartic
import QOU.Transcendental.MathlibExt.ProjectiveZeros.ExistsChart

set_option autoImplicit false

/-!
# Kuribayashi–Komiya quartics: `finrank_tangent_kk`


Archimedean step: T3 `finrank_tangent_kk`
-/

open MvPolynomial Topology ContDiff

namespace KuribayashiKomiya

open ProjectiveZeros QOU.BringsSurface.ReyesCaroccaWeierstrass

/-- **The quartic is smooth.** At each point the tangent space of the affine cone has dimension at most 2. -/
theorem finrank_tangent_kk {t : ℂ} (ht : KKAdmissible t) {v : Fin 3 → ℂ} (hv : v ≠ 0) (_ : ∀ j, eval v (kkFamily t j) = 0) :
    Module.finrank ℂ (tangent (kkFamily t) v) ≤ 2 := by
  let φ : (Fin 3 → ℂ) →ₗ[ℂ] ℂ := ∑ a, (eval v (pderiv a (kkQuartic t))) • LinearMap.proj a
  have hφ : tangent (kkFamily t) v ≤ LinearMap.ker φ := fun w hw => by
    have := hw 0
    simpa [φ, LinearMap.mem_ker, kkFamily] using this
  have hne : φ ≠ 0 := fun h => by
    have hc : ∀ a, eval v (pderiv a (kkQuartic t)) = 0 := fun a => by
      have := congrArg (fun f => f (Pi.single a 1)) h
      simpa [φ, Pi.single_apply] using this
    have h0 := hc 0
    have h1 := hc 1
    have h2 := hc 2
    simp [kkQuartic, pderiv_X] at h0 h1 h2
    obtain ⟨e0, e1, e2⟩ := eq_zero_of_gradient (x := v 0) (y := v 1) (z := v 2) two_ne_zero ht
      (by linear_combination h0 / 2) (by linear_combination h1 / 2) (by linear_combination h2 / 2)
    exact hv (funext fun i => by fin_cases i <;> assumption)
  have h3 := LinearMap.finrank_range_add_finrank_ker φ
  have h4 : 0 < Module.finrank ℂ (LinearMap.range φ) :=
    Module.finrank_pos_iff.2 ((Submodule.nontrivial_iff_ne_bot).2 fun h => hne (LinearMap.range_eq_bot.1 h))
  rw [Module.finrank_fin_fun] at h3
  exact (Submodule.finrank_mono hφ).trans (by omega)

end KuribayashiKomiya
