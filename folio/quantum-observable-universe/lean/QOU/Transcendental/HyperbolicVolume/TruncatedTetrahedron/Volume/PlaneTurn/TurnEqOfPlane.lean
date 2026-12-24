import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.ConjSubMulNu
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.HasDerivAtConj
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn.NuNeZero

/-!
# Turning in a moving plane: `turn_eq_of_plane`

A step of `PlaneTurn.lean`.

Archimedean step: T3 turn_eq_of_plane
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate

namespace QOU.HyperbolicVolume.IdealSchlafli

/-- **Turning in a moving plane.** -/
theorem turn_eq_of_plane {P : ℝ → ℝ × ℂ × ℝ} {a b : ℝ → ℂ} {t : ℝ} {a' b' n m : ℂ}
    (ha : HasDerivAt a a' t) (hb : HasDerivAt b b' t)
    (hna : HasDerivAt (fun s => nu (P s) (a s)) n t) (hnb : HasDerivAt (fun s => nu (P s) (b s)) m t)
    (h1 : ∀ᶠ s in 𝓝 t, Bf (P s) (P s) = -1) (hPa : ∀ᶠ s in 𝓝 t, Bf (P s) (liftB (some (a s))) = 0)
    (hPb : ∀ᶠ s in 𝓝 t, Bf (P s) (liftB (some (b s))) = 0) (hab : a t ≠ b t) :
    turn (a t) (b t) a' b' = (n / nu (P t) (a t)).im / 2 + (m / nu (P t) (b t)).im / 2 := by
  have hd := ha.sub hb
  have hc : HasDerivAt (fun s => conj (a s - b s)) (conj (a' - b')) t :=
    hasDerivAt_conj hd
  have hl := hc.mul (hna.mul hnb)
  have hr := hd.neg
  have he : (fun s => conj (a s - b s) * (nu (P s) (a s) * nu (P s) (b s))) =ᶠ[𝓝 t]
      fun s => -(a s - b s) := by
    filter_upwards [h1, hPa, hPb] with s h ha hb using conj_sub_mul_nu h ha hb
  have h := (hl.congr_of_eventuallyEq he.symm).unique hr
  have h0 := conj_sub_mul_nu h1.self_of_nhds hPa.self_of_nhds hPb.self_of_nhds
  have na := nu_ne_zero h1.self_of_nhds hPa.self_of_nhds
  have nb := nu_ne_zero h1.self_of_nhds hPb.self_of_nhds
  have hδ : a t - b t ≠ 0 := sub_ne_zero.2 hab
  have hδ' : conj (a t - b t) ≠ 0 := (map_ne_zero _).2 hδ
  have key : (a' - b') / (a t - b t) = conj ((a' - b') / (a t - b t)) + n / nu (P t) (a t) +
      m / nu (P t) (b t) := by
    rw [map_div₀, div_add_div _ _ hδ' na, div_add_div _ _ (mul_ne_zero hδ' na) nb,
      div_eq_div_iff hδ (mul_ne_zero (mul_ne_zero hδ' na) nb)]
    have h' : conj (a' - b') * (nu (P t) (a t) * nu (P t) (b t)) +
        conj (a t - b t) * (n * nu (P t) (b t) + nu (P t) (a t) * m) = -(a' - b') := h
    linear_combination (a' - b') * h0 - (a t - b t) * h'
  have := congrArg Complex.im key
  rw [Complex.add_im, Complex.add_im, Complex.conj_im] at this
  unfold turn
  linarith

end QOU.HyperbolicVolume.IdealSchlafli
