import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.ExistsInverse

/-!
# Curves of smallest energy satisfy the geodesic equation: `Minimal.velocity`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 Minimal.velocity
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)
variable {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ}

/-- The velocity of a curve of smallest energy is continuous. -/
lemma Minimal.velocity {a b : ℝ} {S : Set ℝ} {w w' : ℝ → R3} (h : Minimal g a b S w w')
    (hab : a < b) (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v)
    {J : R3 → R3 →L[ℝ] R3} (hJ : ∀ x, ContDiffAt ℝ 1 J x)
    (hJ' : ∀ x v, J x (evals (g x v)) = v ∧ evals (g x (J x v)) = v) :
    ∃ ζ : ℝ → R3, (∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = J (w t) (ζ t)) ∧
      ∀ t ∈ Icc a b, HasDerivWithinAt w (J (w t) (ζ t)) (Icc a b) t ∧
        HasDerivWithinAt ζ (fun i => fderiv ℝ g (w t) (Pi.single i 1) (J (w t) (ζ t))
          (J (w t) (ζ t)) / 2) (Icc a b) t := by
  have hm := fun i : Fin 3 => h.momentum hab hg hs (Pi.single i 1)
  let R : Fin 3 → ℝ → ℝ := fun i t => ∫ r in a..t, fderiv ℝ g (w r) (Pi.single i 1) (w' r) (w' r)
  have hR : ∃ c : Fin 3 → ℝ, ∀ i, ∀ᵐ t : ℝ, t ∈ Ioo a b →
      2 * g (w t) (w' t) (Pi.single i 1) = R i t + c i := by
    choose c hc using fun i => (hm i).2
    exact ⟨c, hc⟩
  obtain ⟨c, hc⟩ := hR
  have hRc : ∀ i, ContinuousOn (R i) (Icc a b) := fun i => by
    have := intervalIntegral.continuousOn_primitive_interval' (hm i).1 left_mem_uIcc
    rwa [uIcc_of_le hab.le] at this
  have hRd := fun (i : Fin 3) (v : ℝ → R3) (hv : ContinuousOn v (Icc a b)) hae =>
    hasDeriv_force (w := w) (w' := w') (v := v) hab hg (Pi.single i 1) h.cont hv hae
  change ∀ i v, _ → _ → ∀ t ∈ Icc a b, HasDerivWithinAt (R i) _ _ _ at hRd
  clear_value R
  let ζ : ℝ → R3 := fun t i => (R i t + c i) / 2
  have hζ : ContinuousOn ζ (Icc a b) := continuousOn_pi.2 fun i =>
    ((hRc i).add continuousOn_const).div_const 2
  have hvc : ContinuousOn (fun t => J (w t) (ζ t)) (Icc a b) := fun t ht =>
    ((hJ (w t)).continuousAt.comp_continuousWithinAt (h.cont t ht)).clm_apply (hζ t ht)
  have hae : ∀ᵐ t : ℝ, t ∈ Ioo a b → w' t = J (w t) (ζ t) := by
    filter_upwards [ae_all_iff.2 hc] with t h0 ht
    have h1 : evals (g (w t) (w' t)) = ζ t := funext fun i => by
      have := h0 i ht
      change g (w t) (w' t) (Pi.single i 1) = (R i t + c i) / 2
      linarith
    rw [← h1, (hJ' _ _).1]
  exact ⟨ζ, hae, fun t ht => ⟨h.hasDeriv hab hvc hae t ht, hasDerivWithinAt_pi.2 fun i =>
    ((hRd i _ hvc hae t ht).add_const (c i)).div_const 2⟩⟩

end MathlibExt.KhesinClosed
