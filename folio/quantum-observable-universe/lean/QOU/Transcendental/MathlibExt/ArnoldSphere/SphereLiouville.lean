import QOU.Transcendental.MathlibExt.ArnoldSphere.WeightedLiouville
import QOU.Transcendental.MathlibExt.AsymptoticLinking.PolarRepresentation
import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
import Mathlib.Topology.MetricSpace.ThickenedIndicator

/-!
# Liouville's theorem on the unit sphere

`ξ` is a field on `ℝⁿ` that is tangent to every sphere about the origin, with `div (w ξ) = 0`. Its
flow maps the unit sphere to itself and preserves the measure `w σ` there, where `σ` is the area
measure (`integral_sphere_comp_flow`).

The proof. The flow preserves `w dx` on `ℝⁿ` and every sphere. In polar coordinates this says
`∫ rⁿ⁻¹ η(r) D(r) dr = 0` for every smooth `η` with compact support in `(0, ∞)`, where `D(r)` is
the difference of the two integrals over the sphere of radius `r`. `D` is continuous, so `D(1) = 0`.

Archimedean step: T2 polar coordinates and the fundamental lemma of the calculus of variations
-/

open MeasureTheory Filter Topology Set
open scoped NNReal RealInnerProductSpace
open MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {n : ℕ}

/-- The unit sphere of Euclidean `ℝⁿ`. -/
abbrev Sph (n : ℕ) := Metric.sphere (0 : EuclideanSpace ℝ (Fin n)) 1

/-- The area measure of the unit sphere. -/
noncomputable abbrev area (n : ℕ) : Measure (Sph n) :=
  (volume : Measure (EuclideanSpace ℝ (Fin n))).toSphere

/-- Polar coordinates, with the radius outside. -/
lemma integral_polar_radius [NeZero n] {F : EuclideanSpace ℝ (Fin n) → ℝ} (hF : Integrable F) :
    ∫ z, F z = ∫ r in Ioi (0 : ℝ), r ^ (n - 1) *
      ∫ ω : Sph n, F (r • (ω : EuclideanSpace ℝ (Fin n))) ∂area n := by
  haveI : Nontrivial (EuclideanSpace ℝ (Fin n)) :=
    Module.nontrivial_of_finrank_pos (R := ℝ) (by simpa using Nat.pos_of_neZero n)
  have hmp := (volume : Measure (EuclideanSpace ℝ (Fin n))).measurePreserving_homeomorphUnitSphereProd
  have hme := (homeomorphUnitSphereProd (EuclideanSpace ℝ (Fin n))).measurableEmbedding
  rw [finrank_euclideanSpace_fin] at hmp
  let Φ : Sph n × Ioi (0 : ℝ) → ℝ := fun p => F (p.2.1 • (p.1 : EuclideanSpace ℝ (Fin n)))
  have hΦ : ∀ x : ({(0 : EuclideanSpace ℝ (Fin n))}ᶜ : Set (EuclideanSpace ℝ (Fin n))),
      Φ (homeomorphUnitSphereProd _ x) = F x := by
    intro x
    have hx : ‖(x : EuclideanSpace ℝ (Fin n))‖ ≠ 0 := norm_ne_zero_iff.2 x.2
    simp only [Φ, homeomorphUnitSphereProd_apply_snd_coe, homeomorphUnitSphereProd_apply_fst_coe]
    rw [smul_smul, mul_inv_cancel₀ hx, one_smul]
  have hint : Integrable Φ ((area n).prod (Measure.volumeIoiPow (n - 1))) := by
    rw [← hmp.integrable_comp_emb hme]
    have h1 : Integrable
        (fun x : ({(0 : EuclideanSpace ℝ (Fin n))}ᶜ : Set (EuclideanSpace ℝ (Fin n))) => F x)
        ((volume : Measure (EuclideanSpace ℝ (Fin n))).comap (↑)) :=
      (integrableOn_iff_comap_subtypeVal (measurableSet_singleton _).compl).1 hF.integrableOn
    exact h1.congr (Eventually.of_forall fun x => (hΦ x).symm)
  calc ∫ z, F z
      = ∫ x : ({(0 : EuclideanSpace ℝ (Fin n))}ᶜ : Set (EuclideanSpace ℝ (Fin n))), F x
          ∂((volume : Measure (EuclideanSpace ℝ (Fin n))).comap (↑)) := by
        rw [integral_subtype_comap (measurableSet_singleton _).compl, restrict_compl_singleton]
    _ = ∫ p, Φ p ∂((area n).prod (Measure.volumeIoiPow (n - 1))) := by
        rw [← hmp.integral_comp hme]
        exact integral_congr_ae (Eventually.of_forall fun x => (hΦ x).symm)
    _ = ∫ r : Ioi (0 : ℝ), (∫ ω : Sph n, F (r.1 • (ω : EuclideanSpace ℝ (Fin n))) ∂area n)
          ∂(Measure.volumeIoiPow (n - 1)) := integral_prod_symm _ hint
    _ = _ := by
        simp only [Measure.volumeIoiPow, ENNReal.ofReal]
        rw [integral_withDensity_eq_integral_smul
            ((measurable_subtype_coe.pow_const _).real_toNNReal),
          integral_subtype_comap measurableSet_Ioi
            fun a : ℝ => Real.toNNReal (a ^ (n - 1)) •
              ∫ ω : Sph n, F (a • (ω : EuclideanSpace ℝ (Fin n))) ∂area n]
        refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
        change (Real.toNNReal (r ^ (n - 1)) : ℝ) •
          (∫ ω : Sph n, F (r • (ω : EuclideanSpace ℝ (Fin n))) ∂area n) = _
        rw [Real.coe_toNNReal _ (pow_nonneg (le_of_lt hr) _), smul_eq_mul]

lemma lipschitz_mul_bdd {X : Type*} [PseudoMetricSpace X] {f h : X → ℝ} {L M : ℝ≥0}
    (hf : LipschitzWith L f) (hh : LipschitzWith M h) {A B : ℝ≥0} (hA : ∀ x, |f x| ≤ A)
    (hB : ∀ x, |h x| ≤ B) : LipschitzWith (A * M + B * L) fun x => f x * h x := by
  refine LipschitzWith.of_dist_le_mul fun x y => ?_
  have a1 := hf.dist_le_mul x y
  have a2 := hh.dist_le_mul x y
  rw [Real.dist_eq] at a1 a2 ⊢
  calc |f x * h x - f y * h y| = |f x * (h x - h y) + h y * (f x - f y)| := by congr 1; ring
    _ ≤ |f x| * |h x - h y| + |h y| * |f x - f y| := by
        refine (abs_add_le _ _).trans (le_of_eq ?_); rw [abs_mul, abs_mul]
    _ ≤ A * (M * dist x y) + B * (L * dist x y) := by gcongr <;> simp [hA, hB]
    _ = _ := by push_cast; ring

section Flow

variable [NeZero n] {ξ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
  {K : ℝ≥0} (hK : LipschitzWith K ξ) (hs : HasCompactSupport ξ) (htan : ∀ x, ⟪x, ξ x⟫ = 0)
  {w : EuclideanSpace ℝ (Fin n) → ℝ} (hw : Continuous w) (hV : ContDiff ℝ 1 fun x => w x • ξ x)
  (hdiv : ∀ x, divE (fun x => w x • ξ x) x = 0)
  {g : ℝ → EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)} (h0 : ∀ x, g 0 x = x)
  (hd : ∀ x t, HasDerivAt (fun s => g s x) (ξ (g t x)) t)
include h0 hd

omit [NeZero n] in
include htan in
/-- The flow preserves the length. -/
lemma norm_flow (t : ℝ) (x : EuclideanSpace ℝ (Fin n)) : ‖g t x‖ = ‖x‖ := by
  have h1 : ∀ s, HasDerivAt (fun s => ‖g s x‖ ^ 2) 0 s := fun s => by
    have := (hd x s).norm_sq
    rwa [htan, mul_zero] at this
  have h2 := is_const_of_deriv_eq_zero (fun s => (h1 s).differentiableAt) (fun s => (h1 s).deriv) t 0
  simp only [h0] at h2
  exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 h2

include hK hs htan hw hV hdiv

/-- **Liouville's theorem on the sphere.** -/
theorem integral_sphere_comp_flow {f : EuclideanSpace ℝ (Fin n) → ℝ} {L B : ℝ≥0}
    (hf : LipschitzWith L f) (hB : ∀ x, |f x| ≤ B) (t : ℝ) :
    ∫ ω : Sph n, f (g t ω) * w ω ∂area n = ∫ ω : Sph n, f ω * w ω ∂area n := by
  have hgc : Continuous (g t) := (lipschitz_space h0 hd hK t).continuous
  let I : (EuclideanSpace ℝ (Fin n) → ℝ) → ℝ → ℝ := fun F r =>
    ∫ ω : Sph n, F (r • (ω : EuclideanSpace ℝ (Fin n))) ∂area n
  have hIc : ∀ F : EuclideanSpace ℝ (Fin n) → ℝ, Continuous F → Continuous (I F) := fun F hF => by
    refine continuous_parametric_integral_of_continuous (μ := area n)
      (f := fun r (ω : Sph n) => F (r • (ω : EuclideanSpace ℝ (Fin n)))) ?_ isCompact_univ |>.congr ?_
    · exact hF.comp (continuous_fst.smul (continuous_subtype_val.comp continuous_snd))
    · intro r; rw [Measure.restrict_univ]
  let F1 : EuclideanSpace ℝ (Fin n) → ℝ := fun x => f (g t x) * w x
  let F0 : EuclideanSpace ℝ (Fin n) → ℝ := fun x => f x * w x
  have c1 : Continuous F1 := (hf.continuous.comp hgc).mul hw
  have c0 : Continuous F0 := hf.continuous.mul hw
  let D : ℝ → ℝ := fun r => r ^ (n - 1) * (I F1 r - I F0 r)
  have hD : Continuous D := (continuous_id.pow _).mul ((hIc _ c1).sub (hIc _ c0))
  have hz : ∀ η : ℝ → ℝ, ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) η → HasCompactSupport η →
      tsupport η ⊆ Ioi 0 → ∫ r, η r • D r = 0 := by
    intro η hη hηs hη0
    obtain ⟨M, hM⟩ := hη.lipschitzWith_of_hasCompactSupport hηs (by simp)
    obtain ⟨A, hA⟩ := hηs.exists_bound_of_continuous hη.continuous
    have hA0 : 0 ≤ A := (norm_nonneg _).trans (hA 0)
    let φ : EuclideanSpace ℝ (Fin n) → ℝ := fun x => η ‖x‖ * f x
    have hφ := lipschitz_mul_bdd (hM.comp lipschitzWith_one_norm) hf (A := ⟨A, hA0⟩) (B := B)
      (fun x => hA _) hB
    have hsupp : ∀ F : EuclideanSpace ℝ (Fin n) → ℝ, HasCompactSupport fun x => η ‖x‖ * F x := by
      intro F
      obtain ⟨R, hR⟩ := hηs.isCompact.isBounded.subset_closedBall 0
      refine HasCompactSupport.intro (isCompact_closedBall (0 : EuclideanSpace ℝ (Fin n)) R)
        fun x hx => ?_
      rw [image_eq_zero_of_notMem_tsupport (f := η) fun h => hx ?_, zero_mul]
      have := hR h
      rw [mem_closedBall_zero_iff] at this ⊢
      simpa using this
    have key := integral_comp_flow_weight hK hs hw hV hdiv h0 hd hφ (hsupp f) t
    have hcη : Continuous fun x : EuclideanSpace ℝ (Fin n) => η ‖x‖ :=
      hη.continuous.comp continuous_norm
    have i1 : Integrable fun x => η ‖x‖ * F1 x :=
      (hcη.mul c1).integrable_of_hasCompactSupport (hsupp F1)
    have i0 : Integrable fun x => η ‖x‖ * F0 x :=
      (hcη.mul c0).integrable_of_hasCompactSupport (hsupp F0)
    have e1 : ∫ x, η ‖x‖ * F1 x = ∫ x, η ‖x‖ * F0 x := by
      refine Eq.trans ?_ (key.trans ?_)
      · refine integral_congr_ae (Eventually.of_forall fun x => ?_)
        simp only [F1, Function.comp_apply, norm_flow htan h0 hd]; ring
      · refine integral_congr_ae (Eventually.of_forall fun x => ?_)
        simp only [F0, Function.comp_apply]; ring
    have pol : ∀ F : EuclideanSpace ℝ (Fin n) → ℝ, Continuous F →
        ∫ x, η ‖x‖ * F x = ∫ r, η r * (r ^ (n - 1) * I F r) := by
      intro F hF
      rw [integral_polar_radius ((hcη.fun_mul hF).integrable_of_hasCompactSupport (hsupp F)),
        ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := Ioi (0 : ℝ))
          (f := fun r => η r * (r ^ (n - 1) * I F r))]
      · refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
        have : ∀ ω : Sph n, ‖r • (ω : EuclideanSpace ℝ (Fin n))‖ = r := fun ω => by
          rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr, norm_eq_of_mem_sphere, mul_one]
        simp only [this, I]
        rw [integral_const_mul]; ring
      · intro r hr
        rw [image_eq_zero_of_notMem_tsupport fun h => hr (hη0 h), zero_mul]
    rw [pol F1 c1, pol F0 c0] at e1
    have j : ∀ F : EuclideanSpace ℝ (Fin n) → ℝ, Continuous F →
        Integrable fun r => η r * (r ^ (n - 1) * I F r) := fun F hF =>
      (hη.continuous.mul ((continuous_id.pow _).mul (hIc F hF))).integrable_of_hasCompactSupport
        hηs.mul_right
    rw [← sub_eq_zero, ← integral_sub (j F1 c1) (j F0 c0)] at e1
    rw [← e1]
    refine integral_congr_ae (Eventually.of_forall fun r => ?_)
    simp only [D, smul_eq_mul]; ring
  have hae := isOpen_Ioi.ae_eq_zero_of_integral_contDiff_smul_eq_zero (μ := volume)
    (hD.locallyIntegrable.locallyIntegrableOn _) hz
  have heq : EqOn D 0 (Ioi 0) := by
    refine Measure.eqOn_open_of_ae_eq (μ := volume) ?_ isOpen_Ioi hD.continuousOn
      continuousOn_const
    exact (ae_restrict_iff' measurableSet_Ioi).2 hae
  have h1 : D 1 = 0 := heq (mem_Ioi.2 one_pos)
  simp only [D, one_pow, one_mul, I, one_smul, F1, F0] at h1
  exact sub_eq_zero.1 h1

end Flow

end MathlibExt.ArnoldSphere
