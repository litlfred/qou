import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereField
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.HelicityDecay

/-!
# The potential and the field in stereographic coordinates

`pull a` is the pull-back to `ℝ³` of the `1`-form `α = a(x) · dx`, and `vel ξ` the field `ξ` in the
chart. If `i_ξ μ = dα` for `μ = ρ det(x, ·, ·, ·)`, then
`curl (pull a) = 8 (1 + |x|²)⁻³ ρ(sph x) vel ξ` (`curl_pull`). Moreover `|pull a| ≤ C (1 + |x|²)⁻¹`
and `|curl (pull a)| ≤ C (1 + |x|²)⁻²`.

Archimedean step: T2 the exterior derivative commutes with pull-back
-/

open Filter Topology Set
open scoped NNReal RealInnerProductSpace
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.Stereographic

namespace MathlibExt.ArnoldSphere

variable {a ξ : Eu4 → Eu4} {ρ : Eu4 → ℝ}

/-- The pull-back of the `1`-form `u ↦ a(x) · u` to the chart. -/
noncomputable def pull (a : Eu4 → Eu4) (x : E3) : E3 := fun i => ⟪a (sph x), fderiv ℝ sph x (e i)⟫

/-- The derivative of the stereographic projection. -/
noncomputable def Dster (p d : Eu4) : E3 :=
  dsterR (1 - p 3)⁻¹ (WithLp.ofLp p) (WithLp.ofLp d)

/-- The field `ξ` in the chart. -/
noncomputable def vel (ξ : Eu4 → Eu4) (x : E3) : E3 := Dster (sph x) (ξ (sph x))

lemma Dsph_Dster {x : E3} {d : Eu4} (hd : ⟪sph x, d⟫ = 0) : Dsph x (Dster (sph x) d) = d := by
  rw [inner_eq_dot] at hd
  have e : 1 - sph x 3 = 2 * h1 x := by change 1 - (1 - 2 * h1 x) = _; ring
  refine congrArg (WithLp.toLp 2) (dsphR_dsterR (h1_mul x) ?_ hd)
  rw [e]
  exact inv_mul_cancel₀ (mul_pos two_pos (h1_pos x)).ne'

lemma contDiff_pull (ha : ContDiff ℝ 2 a) : ContDiff ℝ 2 (pull a) := by
  refine contDiff_pi.2 fun i => ?_
  have h1 : ContDiff ℝ 2 fun x => fderiv ℝ sph x (e i) :=
    ((contDiff_sph (k := 3)).fderiv_right (m := 2) (by norm_num)).clm_apply contDiff_const
  exact (ha.comp contDiff_sph).inner ℝ h1

lemma pull_dot (x u : E3) : pull a x ⬝ᵥ u = ⟪a (sph x), fderiv ℝ sph x u⟫ := by
  conv_rhs => rw [eq_sum_e u, map_sum, inner_sum]
  rw [dotProduct]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, inner_smul_right, mul_comm]; rfl

/-- `d` commutes with the pull-back. -/
lemma dForm_pull (ha : ContDiff ℝ 2 a) (x u v : E3) :
    dForm (pull a) x u v = dal a (sph x) (Dsph x u) (Dsph x v) := by
  have hD : Differentiable ℝ (fderiv ℝ sph) :=
    ((contDiff_sph (k := 2)).fderiv_right (m := 1) (by norm_num)).differentiable le_rfl
  have hs : ∀ u v : E3, fderiv ℝ (fderiv ℝ sph) x u v = fderiv ℝ (fderiv ℝ sph) x v u :=
    ((contDiff_sph (k := 2)).contDiffAt.isSymmSndFDerivAt (by simp)).eq
  have h1 : HasFDerivAt (fun z => a (sph z)) ((fderiv ℝ a (sph x)).comp (fderiv ℝ sph x)) x :=
    ((ha.differentiable (by norm_num)) (sph x)).hasFDerivAt.comp x
      ((contDiff_sph (k := 1)).differentiable le_rfl x).hasFDerivAt
  have h2 : ∀ w : E3, HasFDerivAt (fun z => fderiv ℝ sph z w)
      ((fderiv ℝ (fderiv ℝ sph) x).flip w) x := fun w => by
    have := (hD x).hasFDerivAt.clm_apply (hasFDerivAt_const w x)
    simpa using this
  have h3 : ∀ w u : E3, fderiv ℝ (fun z => pull a z ⬝ᵥ w) x u =
      ⟪a (sph x), fderiv ℝ (fderiv ℝ sph) x u w⟫ +
        ⟪fderiv ℝ a (sph x) (fderiv ℝ sph x u), fderiv ℝ sph x w⟫ := by
    intro w u
    simp only [pull_dot]
    rw [(h1.inner ℝ (h2 w)).fderiv]
    simp
  rw [dForm, h3, h3, dal, hs v u, fderiv_sph, fderiv_sph]
  ring

section Potential

variable (h : IsPotential ρ a ξ)
include h

lemma Dsph_vel (x : E3) : Dsph x (vel ξ x) = ξ (sph x) := Dsph_Dster (h.tan _ (norm_sph x))

/-- **`curl (pull a) = 8 (1 + |x|²)⁻³ ρ vel ξ`.** -/
theorem curl_pull (ha : ContDiff ℝ 2 a) (x : E3) :
    curl (pull a) x = (8 * h1 x ^ 3 * ρ (sph x)) • vel ξ x := by
  have hd := (contDiff_pull ha).differentiable (by norm_num) x
  have key : ∀ u v : E3, curl (pull a) x ⬝ᵥ crossProduct u v =
      8 * h1 x ^ 3 * ρ (sph x) * (vel ξ x ⬝ᵥ crossProduct u v) := by
    intro u v
    have ho : ∀ w, ⟪sph x, Dsph x w⟫ = 0 := fun w => by
      rw [inner_eq_dot]; exact dot_sphR_dsphR (h1_mul x) w
    have hv : vol4 (sph x) (Dsph x (vel ξ x)) (Dsph x u) (Dsph x v) = _ :=
      (vol4_eq _ _ _ _).trans (alt4_sphR (h1_mul x) (vel ξ x) u v)
    rw [← dForm_eq_curl_dot_cross hd, dForm_pull ha,
      ← h.eq (sph x) _ _ (norm_sph x) (ho u) (ho v), ← Dsph_vel h x, hv]
    ring
  have k0 := key (e 1) (e 2)
  have k1 := key (e 2) (e 0)
  have k2 := key (e 0) (e 1)
  simp [dotProduct, Fin.sum_univ_three, cross_apply, e] at k0 k1 k2
  funext i
  fin_cases i
  · simpa using k0
  · simpa using k1
  · simpa using k2

lemma pull_dot_vel (x : E3) : pull a x ⬝ᵥ vel ξ x = ⟪a (sph x), ξ (sph x)⟫ := by
  rw [pull_dot, fderiv_sph, Dsph_vel h]

end Potential

lemma norm_Dsph (x u : E3) : ‖Dsph x u‖ = 2 * h1 x * nrm u := by
  have h := h1_pos x
  have h2 := nrm_nonneg u
  refine (pow_left_inj₀ (norm_nonneg _) (by positivity) two_ne_zero).1 ?_
  rw [← real_inner_self_eq_norm_sq, inner_eq_dot]
  refine (dot_dsphR (h1_mul x) u u).trans ?_
  rw [← nrm_sq]; ring

/-- `|pull a| ≤ C (1 + |x|²)⁻¹`. -/
lemma norm_pull_le {M : ℝ} (hM : ∀ x, ‖x‖ = 1 → ‖a x‖ ≤ M) (x : E3) :
    ‖pull a x‖ ≤ 2 * M * h1 x := by
  have h := h1_pos x
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM _ (norm_sph x))
  rw [pi_norm_le_iff_of_nonneg (by positivity)]
  intro i
  have he : nrm (e i) = 1 := by
    have : nrm (e i) ^ 2 = 1 := by rw [nrm_sq]; simp [e]
    exact (pow_eq_one_iff_of_nonneg (nrm_nonneg _) two_ne_zero).1 this
  calc ‖pull a x i‖ ≤ ‖a (sph x)‖ * ‖fderiv ℝ sph x (e i)‖ := norm_inner_le_norm _ _
    _ ≤ M * (2 * h1 x * 1) := by
        rw [fderiv_sph, norm_Dsph, he]
        gcongr
        exact hM _ (norm_sph x)
    _ = _ := by ring

/-- `|curl (pull a)| ≤ C (1 + |x|²)⁻²`. -/
lemma norm_curl_pull_le (h : IsPotential ρ a ξ) (ha : ContDiff ℝ 2 a) {M R : ℝ}
    (hρ : ∀ x, 0 < ρ x) (hR : ∀ x, ‖x‖ = 1 → ρ x ≤ R) (hM : ∀ x, ‖x‖ = 1 → ‖ξ x‖ ≤ M) (x : E3) :
    ‖curl (pull a) x‖ ≤ 4 * R * M * h1 x ^ 2 := by
  have hh := h1_pos x
  have h0 := hρ (sph x)
  have hn := norm_nonneg (vel ξ x)
  have h1' : 2 * h1 x * ‖vel ξ x‖ ≤ M := by
    refine le_trans ?_ (hM _ (norm_sph x))
    rw [← Dsph_vel h, norm_Dsph]
    exact mul_le_mul_of_nonneg_left (norm_le_nrm _) (by positivity)
  have hR0 : 0 ≤ R := h0.le.trans (hR _ (norm_sph x))
  rw [curl_pull h ha, norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]
  calc 8 * h1 x ^ 3 * ρ (sph x) * ‖vel ξ x‖
      = 4 * h1 x ^ 2 * (ρ (sph x) * (2 * h1 x * ‖vel ξ x‖)) := by ring
    _ ≤ 4 * h1 x ^ 2 * (R * M) := by
        gcongr
        exact hR _ (norm_sph x)
    _ = _ := by ring

end MathlibExt.ArnoldSphere
