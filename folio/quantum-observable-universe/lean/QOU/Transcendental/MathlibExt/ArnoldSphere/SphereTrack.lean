import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereArea
import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereFlow
import QOU.Transcendental.MathlibExt.ArnoldSphere.SpherePullback

/-!
# The flow on `S³` in the stereographic chart

The orbit of the pole has measure zero (`volS_poleOrbit`), because it is a curve of class `C¹` in a
`3`-dimensional manifold. Off this orbit the flow on `S³` is a moving point in `ℝ³`
(`sphereTrack`), and its momentum is `curl (pull a) dx`.

Archimedean step: T2 a curve of class `C¹` in `S³` is a null set
-/

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal RealInnerProductSpace Pointwise
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {a ξ : Eu4 → Eu4} {ρ : Eu4 → ℝ}

/-- The points whose orbit passes through the pole. -/
def poleOrbit (g : ℝ → Sph 4 → Sph 4) : Set (Sph 4) := {p | ∃ t, g t p = pole}

lemma volume_hyperplane : volume {y : Eu4 | y 2 = 0} = 0 := by
  have hmp := PiLp.volume_preserving_toLp (Fin 4)
  rw [← hmp.measure_preimage_emb
    (EuclideanSpace.measurableEquiv (Fin 4)).symm.measurableEmbedding]
  have : WithLp.toLp 2 ⁻¹' {y : Eu4 | y 2 = 0} = {f : Fin 4 → ℝ | f 2 = 0} := rfl
  rw [this, volume_pi]
  exact Measure.pi_hyperplane _ 2 0

/-- A differentiable curve in `S³` has area zero. -/
lemma area_range_curve {c : ℝ → Sph 4} (hc : Differentiable ℝ fun t => (c t : Eu4))
    (hm : MeasurableSet (range c)) : area 4 (range c) = 0 := by
  let F : Eu4 → Eu4 := fun y => y 0 • (c (y 1) : Eu4)
  have hF : Differentiable ℝ F := by
    have h : ∀ i, Differentiable ℝ fun y : Eu4 => y i := fun i =>
      (EuclideanSpace.proj i : Eu4 →L[ℝ] ℝ).differentiable
    exact (h 0).smul (hc.comp (h 1))
  have h0 := addHaar_image_eq_zero_of_differentiableOn_of_addHaar_eq_zero volume
    hF.differentiableOn volume_hyperplane
  rw [Measure.toSphere_apply' _ hm]
  refine mul_eq_zero_of_right _ (measure_mono_null ?_ h0)
  rintro _ ⟨r, -, _, ⟨_, ⟨t, rfl⟩, rfl⟩, rfl⟩
  refine ⟨WithLp.toLp 2 ![r, t, 0, 0], rfl, rfl⟩

section Flow

variable (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x)
  (h : IsPotential ρ a ξ) {g : ℝ → Sph 4 → Sph 4} (hg : IsSphereFlow ξ g)
include ha hρc hρ h hg

lemma poleOrbit_eq : poleOrbit g = range fun t => g t pole := by
  have hi : ∀ t p, g (-t) (g t p) = p := fun t p => by
    rw [← sphere_flow_add ha hρc hρ h hg, neg_add_cancel, hg.zero]
  ext p
  constructor
  · rintro ⟨t, ht⟩
    exact ⟨-t, by simp only [← ht, hi]⟩
  · rintro ⟨t, rfl⟩
    exact ⟨-t, hi t pole⟩

lemma measurableSet_poleOrbit : MeasurableSet (poleOrbit g) := by
  have hc : Continuous fun t => g t pole :=
    (continuous_sphere_flow ha hρc hρ h hg).comp (continuous_id.prodMk continuous_const)
  obtain ⟨K, hK, he⟩ := isSigmaCompact_range hc
  rw [poleOrbit_eq ha hρc hρ h hg, ← he]
  exact MeasurableSet.iUnion fun n => (hK n).measurableSet

lemma volS_poleOrbit : volS ρ (poleOrbit g) = 0 := by
  have hm := measurableSet_poleOrbit ha hρc hρ h hg
  refine withDensity_absolutelyContinuous _ _ ?_
  rw [poleOrbit_eq ha hρc hρ h hg] at hm ⊢
  exact area_range_curve (fun t => (hg.deriv pole t).differentiableAt) hm

lemma flow_mem_poleOrbit {t : ℝ} {p : Sph 4} : g t p ∈ poleOrbit g ↔ p ∈ poleOrbit g := by
  constructor
  · rintro ⟨s, hs⟩
    exact ⟨s + t, by rw [sphere_flow_add ha hρc hρ h hg, hs]⟩
  · rintro ⟨s, hs⟩
    refine ⟨s - t, ?_⟩
    rw [← sphere_flow_add ha hρc hρ h hg, sub_add_cancel, hs]

omit ha hρc hρ h in
lemma ne_pole {p : Sph 4} (hp : p ∉ poleOrbit g) : p ≠ pole := fun h' => hp ⟨0, by rw [hg.zero, h']⟩

end Flow

lemma hasDerivAt_ster {c : ℝ → Eu4} {d : Eu4} {t : ℝ} (hc : HasDerivAt c d t) (h1 : c t 3 ≠ 1) :
    HasDerivAt (fun s => ster (c s)) (Dster (c t) d) t := by
  have hi : ∀ i, HasDerivAt (fun s => c s i) (d i) t := fun i =>
    (EuclideanSpace.proj i : Eu4 →L[ℝ] ℝ).hasFDerivAt.comp_hasDerivAt t hc
  have hn : 1 - c t 3 ≠ 0 := sub_ne_zero.2 (Ne.symm h1)
  have h2 : HasDerivAt (fun s => (1 - c s 3)⁻¹) ((1 - c t 3)⁻¹ ^ 2 * d 3) t := by
    refine (((hi 3).const_sub 1).inv hn).congr_deriv ?_
    field_simp
  have h3 : HasDerivAt (fun s => (![c s 0, c s 1, c s 2] : E3)) ![d 0, d 1, d 2] t := by
    refine hasDerivAt_pi.2 fun i => ?_
    fin_cases i
    · exact hi 0
    · exact hi 1
    · exact hi 2
  exact h2.smul h3

/-- The position in the chart. -/
noncomputable def pos (P : Set (Sph 4)) (p : Sph 4) : E3 := Pᶜ.indicator (fun p => ster (p : Eu4)) p

/-- The velocity in the chart. -/
noncomputable def velS (P : Set (Sph 4)) (ξ : Eu4 → Eu4) (p : Sph 4) : E3 :=
  Pᶜ.indicator (fun p => Dster (p : Eu4) (ξ p)) p

lemma measurable_ster : Measurable ster := by
  have h : ∀ i : Fin 4, Measurable fun p : Eu4 => p i := fun i =>
    (EuclideanSpace.proj i : Eu4 →L[ℝ] ℝ).measurable
  refine (measurable_const.sub (h 3)).inv.smul (measurable_pi_iff.2 fun i => ?_)
  fin_cases i
  · exact h 0
  · exact h 1
  · exact h 2

lemma measurable_Dster {f d : Sph 4 → Eu4} (hf : Measurable f) (hd : Measurable d) :
    Measurable fun p => Dster (f p) (d p) := by
  have h : ∀ i : Fin 4, Measurable fun p : Eu4 => p i := fun i =>
    (EuclideanSpace.proj i : Eu4 →L[ℝ] ℝ).measurable
  have v3 : ∀ {f : Sph 4 → Eu4}, Measurable f → Measurable fun p => (![f p 0, f p 1, f p 2] : E3) := by
    intro f hf
    refine measurable_pi_iff.2 fun i => ?_
    fin_cases i
    · exact (h 0).comp hf
    · exact (h 1).comp hf
    · exact (h 2).comp hf
  have hi : Measurable fun p => (1 - f p 3)⁻¹ := (measurable_const.sub ((h 3).comp hf)).inv
  exact (hi.smul (v3 hd)).add (((hi.pow_const 2).mul ((h 3).comp hd)).smul (v3 hf))

section Flow

variable (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x)
  (h : IsPotential ρ a ξ) {g : ℝ → Sph 4 → Sph 4} (hg : IsSphereFlow ξ g)
include ha hρc hρ h hg

omit hg in
lemma measurable_field : Measurable fun p : Sph 4 => ξ p := by
  have : (fun p : Sph 4 => ξ p) = fun p : Sph 4 => fld ρ a p :=
    funext fun p => h.eq_fld hρ (norm_eq_of_mem_sphere p)
  rw [this]
  exact ((contDiff_fld ha hρc hρ).continuous.comp continuous_subtype_val).measurable

/-- **The flow on `S³` in the chart.** -/
noncomputable def sphereTrack : Track (sphereFlow ha hρc hρ h hg) where
  X := pos (poleOrbit g)
  v := velS (poleOrbit g) ξ
  measX := (measurable_ster.comp measurable_subtype_coe).indicator
    (measurableSet_poleOrbit ha hρc hρ h hg).compl
  measV := (measurable_Dster measurable_subtype_coe (measurable_field ha hρc hρ h)).indicator
    (measurableSet_poleOrbit ha hρc hρ h hg).compl
  deriv := fun p t => by
    change HasDerivAt (fun s => pos (poleOrbit g) (g s p)) (velS (poleOrbit g) ξ (g t p)) t
    by_cases hp : p ∈ poleOrbit g
    · have h1 : ∀ s, g s p ∉ (poleOrbit g)ᶜ := fun s =>
        not_not.2 ((flow_mem_poleOrbit ha hρc hρ h hg).2 hp)
      simp only [pos, velS, indicator_of_notMem (h1 _)]
      exact hasDerivAt_const t _
    · have h1 : ∀ s, g s p ∈ (poleOrbit g)ᶜ := fun s =>
        fun h' => hp ((flow_mem_poleOrbit ha hρc hρ h hg).1 h')
      simp only [pos, velS, indicator_of_mem (h1 _)]
      refine hasDerivAt_ster (hg.deriv p t) fun h3 => ?_
      exact ne_pole hg (h1 t) (eq_pole_of h3)

end Flow

end MathlibExt.ArnoldSphere
