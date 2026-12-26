import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# A group with a fundamental domain in `ℍ³` acts properly discontinuously

Let a countable group `Γ` of elements of `SL(2, ℂ)` have a fundamental domain `D` in `ℍ³`. A part `A` of `D` inside a ball has positive
volume. If `γ` moves a point of a compact set `K` to a point of `K`, then `γ A` lies in a fixed larger ball. These translates are disjoint
up to sets of volume zero and have the same volume, so there are finitely many.

Archimedean step: T3 finite_smul_mem
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

set_option quotPrecheck false in
local notation "o" => (⟨0, 1, one_pos⟩ : H3)

/-- The element of `SLtwo ℂ` with the entries of `g`. -/
theorem exists_toSL2C (g : SL2C) : ∃ g' : SL2, toSL2C g' = g :=
  ⟨⟨⟨g 0 0, g 0 1, g 1 0, g 1 1⟩, (Matrix.det_fin_two _).symm.trans g.2⟩, Subtype.ext (funext fun i => funext fun j => by fin_cases i <;> fin_cases j <;> rfl)⟩

/-- The point of `ℍ³` with given real coordinates. -/
noncomputable def coordPt (y : H3) : Fin 3 → ℝ := (vecHomeo y).1

theorem continuous_coordPt : Continuous coordPt := continuous_subtype_val.comp vecHomeo.continuous

theorem coordPt_mem (y : H3) : coordPt y ∈ upperHalfSpace := (vecHomeo y).2

theorem exists_coordPt {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : ∃ y, coordPt y = p :=
  ⟨vecHomeo.symm ⟨p, hp⟩, congrArg Subtype.val (vecHomeo.apply_symm_apply ⟨p, hp⟩)⟩

/-- An element of `SL(2, ℂ)` acts by an isometry. -/
theorem exists_smul_coordPt (g : SL2C) : ∃ T : H3 → H3, (∀ y y', dist (T y) (T y') = dist y y') ∧ ∀ y, g • coordPt y = coordPt (T y) := by
  obtain ⟨g', rfl⟩ := exists_toSL2C g
  exact ⟨smulH g', dist_smulH g', fun y => (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH g' y)⟩

/-- The volume of a compact set is finite. -/
theorem hypVolume_lt_top {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) : hypVolume K < ⊤ := by
  have hc : ContinuousOn (fun p : Fin 3 → ℝ => (p 2 ^ 3)⁻¹) K :=
    ((continuous_apply 2).pow 3).continuousOn.inv₀ fun p hp => (pow_pos (show (0 : ℝ) < p 2 from hKU hp) 3).ne'
  rw [hypVolume, withDensity_apply _ hK.measurableSet]
  simp only [hypDensity, one_div]
  exact (hc.integrableOn_compact (μ := volume) hK).lintegral_lt_top

/-- **The action is properly discontinuous.** -/
theorem finite_smul_mem {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) : {γ : Γ | ∃ p ∈ K, γ • p ∈ K}.Finite := by
  let B : ℕ → Set (Fin 3 → ℝ) := fun n => coordPt '' closedBall o n
  have hB : ∀ n, IsCompact (B n) := fun n => (isCompact_closedBall _ _).image continuous_coordPt
  have hBU : ∀ n, B n ⊆ upperHalfSpace := fun n => by rintro _ ⟨y, -, rfl⟩; exact coordPt_mem y
  -- a part of the fundamental domain with positive volume
  obtain ⟨n, hn⟩ : ∃ n, hypVolume (D ∩ B n) ≠ 0 := by
    by_contra hc
    push_neg at hc
    have h1 : hypVolume (upperHalfSpace : Set (Fin 3 → ℝ))ᶜ = 0 := by
      rw [hypVolume, withDensity_apply _ measurableSet_upperHalfSpace.compl]
      refine (setLIntegral_congr_fun measurableSet_upperHalfSpace.compl fun p hp => ?_).trans lintegral_zero
      have h2 : p 2 ≤ 0 := not_lt.1 hp
      exact ENNReal.ofReal_of_nonpos (one_div_nonpos.2 ((show Odd 3 by decide).pow_nonpos h2))
    have h3 : hypVolume D = 0 := by
      refine measure_mono_null (t := (⋃ n, D ∩ B n) ∪ (upperHalfSpace : Set (Fin 3 → ℝ))ᶜ) (fun p hp => ?_)
        (measure_union_null (measure_iUnion_null hc) h1)
      by_cases hpU : p ∈ upperHalfSpace
      · obtain ⟨y, rfl⟩ := exists_coordPt hpU
        obtain ⟨n, hn⟩ := exists_nat_ge (dist y o)
        exact Or.inl (mem_iUnion.2 ⟨n, hp, y, hn, rfl⟩)
      · exact Or.inr hpU
    refine h.measure_ne_zero (fun h0 => ?_) h3
    have h4 : hypVolume upperHalfSpace = 0 := by rw [h0]; rfl
    rw [hypVolume, withDensity_apply_eq_zero measurable_hypDensity] at h4
    have h5 : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
    refine (h5.measure_pos volume ⟨coordPt o, coordPt_mem _⟩).ne' (measure_mono_null (fun p hp => And.intro ?_ hp) h4)
    exact (ENNReal.ofReal_pos.2 (one_div_pos.2 (pow_pos hp 3))).ne'
  obtain ⟨R, hR⟩ : ∃ R : ℝ, ∀ y, coordPt y ∈ K → dist y o ≤ R := by
    have h1 : IsCompact (coordPt ⁻¹' K) := by
      have : coordPt ⁻¹' K = vecHomeo ⁻¹' (Subtype.val ⁻¹' K) := rfl
      rw [this, Homeomorph.isCompact_preimage]
      refine Subtype.isCompact_iff.2 ?_
      rw [Subtype.image_preimage_coe]
      exact (inter_eq_right.2 hKU).symm ▸ hK
    obtain ⟨R, hR⟩ := h1.isBounded.subset_closedBall o
    exact ⟨R, fun y hy => hR hy⟩
  obtain ⟨m, hm⟩ := exists_nat_ge (n + 2 * R)
  have hfin := Measure.finite_const_le_meas_of_disjoint_iUnion₀ (hypVolume.restrict (B m)) (pos_iff_ne_zero.2 hn)
    (As := fun γ : Γ => γ • D) (fun γ => (h.nullMeasurableSet_smul γ).mono_ac Measure.restrict_le_self.absolutelyContinuous)
    (h.aedisjoint.mono fun i j hij => Measure.restrict_le_self.absolutelyContinuous hij)
    (ne_top_of_le_ne_top (hypVolume_lt_top (hB m) (hBU m)).ne ((measure_mono (subset_univ _)).trans_eq (Measure.restrict_apply_univ _)))
  refine hfin.subset fun γ ⟨p, hp, hγp⟩ => ?_
  obtain ⟨T, hT, hTe⟩ := exists_smul_coordPt γ
  obtain ⟨y, rfl⟩ := exists_coordPt (hKU hp)
  have hsub : γ • (D ∩ B n) ⊆ γ • D ∩ B m := by
    rintro _ ⟨_, ⟨hq, z, hz, rfl⟩, rfl⟩
    refine ⟨smul_mem_smul_set hq, T z, ?_, (hTe z).symm⟩
    have h1 : dist (T y) o ≤ R := hR _ (by rw [← hTe]; exact hγp)
    have h2 := dist_triangle4 (T z) (T y) (T y) o
    have h3 := dist_triangle z o y
    have h4 := hR y hp
    have h5 : dist z o ≤ n := hz
    rw [hT, dist_self] at h2
    rw [dist_comm o y] at h3
    exact mem_closedBall.2 (by linarith)
  calc hypVolume (D ∩ B n) = hypVolume (γ • (D ∩ B n)) := (measure_smul hypVolume γ _).symm
    _ ≤ hypVolume (γ • D ∩ B m) := measure_mono hsub
    _ = hypVolume.restrict (B m) (γ • D) := (Measure.restrict_apply' (hB m).measurableSet).symm

end QOU.HyperbolicVolume.Neumann
