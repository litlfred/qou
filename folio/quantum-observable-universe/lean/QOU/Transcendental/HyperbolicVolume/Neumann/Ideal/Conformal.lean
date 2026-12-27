import QOU.BraidsAndKnots.NeumannFrames.CoordPt
import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.HyperbolicVolume.Moebius.DistSmulH
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmulDet

/-!
# The derivative of an isometry in the upper half space

Archimedean step: T1 abs_fderiv_smul_le
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **The derivative of an isometry** multiplies the length by the quotient of the heights, so its entries are at most this quotient. -/
theorem abs_fderiv_smul_le (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) (j i : Fin 3) :
    |fderiv ℝ (fun q : Fin 3 → ℝ => g • q) p (Pi.single j 1) i| * p 2 ≤ (g • p) 2 := by
  have hup : ∀ q ∈ upperHalfSpace, g • q ∈ upperHalfSpace := fun q hq => (mobiusSMul_mem_iff g q).2 hq
  -- the invariant quotient
  have h1 : ∀ p ∈ upperHalfSpace, ∀ q ∈ upperHalfSpace, ((g • p) 0 - (g • q) 0) ^ 2 + ((g • p) 1 - (g • q) 1) ^ 2 + ((g • p) 2 - (g • q) 2) ^ 2 =
      ((p 0 - q 0) ^ 2 + (p 1 - q 1) ^ 2 + (p 2 - q 2) ^ 2) / (p 2 * q 2) * ((g • p) 2 * (g • q) 2) := fun p hp q hq => by
    obtain ⟨g', rfl⟩ := exists_toSL2C g
    obtain ⟨y, rfl⟩ := exists_coordPt hp
    obtain ⟨y', rfl⟩ := exists_coordPt hq
    have hact : ∀ y, toSL2C g' • coordPt y = coordPt (smulH g' y) := fun y => (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH g' y)
    have hd : ∀ y y' : H3, (coordPt y 0 - coordPt y' 0) ^ 2 + (coordPt y 1 - coordPt y' 1) ^ 2 + (coordPt y 2 - coordPt y' 2) ^ 2 =
        2 * (Real.cosh (dist y y') - 1) * (coordPt y 2 * coordPt y' 2) := fun y y' => by
      have a := y.pos
      have b := y'.pos
      rw [H3.cosh_dist]
      show (y.z.re - y'.z.re) ^ 2 + (y.z.im - y'.z.im) ^ 2 + (y.t - y'.t) ^ 2 = _ * (y.t * y'.t)
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.sub_re, Complex.sub_im]
      field_simp
      ring
    have h2 : coordPt y 2 * coordPt y' 2 ≠ 0 := (mul_pos y.pos y'.pos).ne'
    rw [hact, hact, hd, hd, dist_smulH, mul_div_cancel_right₀ _ h2]
  let v : Fin 3 → ℝ := Pi.single j 1
  have hv : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = 1 := by fin_cases j <;> simp [v]
  set L := fderiv ℝ (fun q : Fin 3 → ℝ => g • q) p
  have hL : HasFDerivAt (fun q : Fin 3 → ℝ => g • q) L p := (det_fderiv_smul g hp).1
  have hl : HasDerivAt (fun s : ℝ => p + s • v) v 0 := by simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add p
  have hc : HasDerivAt (fun s : ℝ => (g • (p + s • v)) i) (L v i) 0 := by
    have h2 : HasFDerivAt (fun q : Fin 3 → ℝ => g • q) L (p + (0 : ℝ) • v) := by simpa using hL
    exact hasDerivAt_pi.1 (h2.comp_hasDerivAt (0 : ℝ) hl) i
  have ht : Tendsto (fun s : ℝ => p + s • v) (𝓝[≠] 0) (𝓝 p) := by
    have := hl.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {(0 : ℝ)}ᶜ))
    simpa using this
  have hs := (hasDerivAt_iff_tendsto_slope.1 hc).pow 2
  have hr : Tendsto (fun s : ℝ => (g • p) 2 * (g • (p + s • v)) 2 / (p 2 * (p + s • v) 2)) (𝓝[≠] 0) (𝓝 ((g • p) 2 * (g • p) 2 / (p 2 * p 2))) := by
    have a : Tendsto (fun s : ℝ => (g • (p + s • v)) 2) (𝓝[≠] 0) (𝓝 ((g • p) 2)) :=
      ((continuous_apply 2).tendsto _).comp (hL.continuousAt.tendsto.comp ht)
    have b : Tendsto (fun s : ℝ => (p + s • v) 2) (𝓝[≠] 0) (𝓝 (p 2)) := ((continuous_apply 2).tendsto _).comp ht
    exact (a.const_mul _).div (b.const_mul _) (mul_pos hp hp).ne'
  have hle : (L v i) ^ 2 ≤ (g • p) 2 * (g • p) 2 / (p 2 * p 2) := by
    refine le_of_tendsto_of_tendsto hs hr ?_
    filter_upwards [self_mem_nhdsWithin, ht.eventually ((isOpen_lt continuous_const (continuous_apply 2) : IsOpen upperHalfSpace).mem_nhds hp)] with s h0 h3
    have h0' : s ≠ 0 := h0
    have h4 := h1 p hp _ h3
    have e : ∀ k, p k - (p + s • v) k = -(s * v k) := fun k => by simp
    rw [e, e, e, show (-(s * v 0)) ^ 2 + (-(s * v 1)) ^ 2 + (-(s * v 2)) ^ 2 = s ^ 2 by linear_combination s ^ 2 * hv] at h4
    rw [slope_def_field, sub_zero, zero_smul, add_zero, div_pow, div_le_iff₀ (by positivity)]
    have h5 : ∀ (a b : Fin 3 → ℝ) i, (b i - a i) ^ 2 ≤ (a 0 - b 0) ^ 2 + (a 1 - b 1) ^ 2 + (a 2 - b 2) ^ 2 := fun a b i => by
      have a0 := sq_nonneg (a 0 - b 0)
      have a1 := sq_nonneg (a 1 - b 1)
      have a2 := sq_nonneg (a 2 - b 2)
      fin_cases i
      · show (b 0 - a 0) ^ 2 ≤ _; linarith [sub_sq_comm (b 0) (a 0)]
      · show (b 1 - a 1) ^ 2 ≤ _; linarith [sub_sq_comm (b 1) (a 1)]
      · show (b 2 - a 2) ^ 2 ≤ _; linarith [sub_sq_comm (b 2) (a 2)]
    refine (h5 _ _ i).trans (h4.trans ?_).le
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, mul_comm (s ^ 2)]
  have hp2 : 0 < p 2 := hp
  have hg2 : 0 < (g • p) 2 := hup p hp
  have h6 : (|L v i| * p 2) ^ 2 ≤ (g • p) 2 ^ 2 := by
    rw [mul_pow, sq_abs, ← le_div_iff₀ (by positivity)]
    exact hle.trans_eq (by rw [sq, sq])
  exact (pow_le_pow_iff_left₀ (by positivity) hg2.le two_ne_zero).1 h6

end QOU.HyperbolicVolume.Neumann
