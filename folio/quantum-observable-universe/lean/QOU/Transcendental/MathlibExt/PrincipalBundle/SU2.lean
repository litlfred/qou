import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Geometry.Manifold.Instances.Sphere
import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection
import QOU.Transcendental.Representations.SU2Group

/-!
# `SU(2)` is a Lie group and a 3-sphere

* `SU2Sphere.homeo`: the first row is a homeomorphism from `SU(2)` to the unit sphere of `ℂ²`;
* `SU2Sphere.lieGroup`: with the smooth structure of that sphere, `SU(2)` is a Lie group;
* `SU2Sphere.trivial`, `SU2Sphere.smooth_trivial`: every continuous principal `SU(2)`-bundle over
  `ℙ¹(ℂ)` is trivial, and every smooth one, over a smooth surface homeomorphic to `ℙ¹(ℂ)`, is
  smoothly trivial.

Archimedean step: T3 SU2Sphere.lieGroup
-/

set_option autoImplicit false

open Set Topology Filter Manifold Metric
open scoped ContDiff

/-! ## The smooth structure carried by a homeomorphism -/

namespace Homeomorph

variable {E H X Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  [TopologicalSpace X] [TopologicalSpace Y] [ChartedSpace H Y] (h : X ≃ₜ Y)

/-- The charts of `Y`, read on `X` through a homeomorphism `X ≃ₜ Y`. -/
abbrev transportCharts : ChartedSpace H X where
  atlas := (fun e => h.toOpenPartialHomeomorph ≫ₕ e) '' atlas H Y
  chartAt x := h.toOpenPartialHomeomorph ≫ₕ chartAt H (h x)
  mem_chart_source x := by simp
  chart_mem_atlas x := mem_image_of_mem _ (chart_mem_atlas H (h x))

variable (I : ModelWithCorners ℝ E H) (n : WithTop ℕ∞)

theorem transport_isManifold [IsManifold I n Y] :
    letI := h.transportCharts (H := H)
    IsManifold I n X := by
  letI := h.transportCharts (H := H)
  refine { compatible := ?_ }
  rintro _ _ ⟨e, he, rfl⟩ ⟨e', he', rfl⟩
  refine (contDiffGroupoid n I).mem_of_eqOnSource (HasGroupoid.compatible he he') ?_
  refine ⟨?_, fun x _ => ?_⟩
  · ext x; simp
  · simp

theorem transport_contMDiff [IsManifold I n Y] :
    letI := h.transportCharts (H := H)
    ContMDiff I I n h := by
  letI := h.transportCharts (H := H)
  haveI := h.transport_isManifold I n
  intro x
  have h1 : ContMDiffAt I I n (chartAt H x) x := contMDiffAt_of_mem_maximalAtlas
    (IsManifold.chart_mem_maximalAtlas x) (mem_chart_source H x)
  have h2 : ContMDiffAt I I n (chartAt H (h x)).symm (chartAt H x x) :=
    contMDiffOn_chart_symm.contMDiffAt
      ((chartAt H (h x)).open_target.mem_nhds (mem_chart_target H (h x)))
  refine (h2.comp x h1).congr_of_eventuallyEq ?_
  filter_upwards [(chartAt H x).open_source.mem_nhds (mem_chart_source H x)] with y hy
  have hy' : h y ∈ (chartAt H (h x)).source := by
    have : y ∈ (h.toOpenPartialHomeomorph ≫ₕ chartAt H (h x)).source := hy
    simpa using this
  exact ((chartAt H (h x)).left_inv hy').symm

theorem transport_contMDiff_symm [IsManifold I n Y] :
    letI := h.transportCharts (H := H)
    ContMDiff I I n h.symm := by
  letI := h.transportCharts (H := H)
  haveI := h.transport_isManifold I n
  intro y
  obtain ⟨x, rfl⟩ := h.surjective y
  have h1 : ContMDiffAt I I n (chartAt H (h x)) (h x) := contMDiffAt_of_mem_maximalAtlas
    (IsManifold.chart_mem_maximalAtlas _) (mem_chart_source H _)
  have h2 : ContMDiffAt I I n (chartAt H x).symm (chartAt H (h x) (h x)) :=
    contMDiffOn_chart_symm.contMDiffAt
      ((chartAt H x).open_target.mem_nhds (mem_chart_target H x))
  refine (h2.comp (h x) h1).congr_of_eventuallyEq ?_
  filter_upwards [(chartAt H (h x)).open_source.mem_nhds (mem_chart_source H (h x))] with z hz
  exact congrArg h.symm ((chartAt H (h x)).left_inv hz).symm

end Homeomorph

/-! ## `SU(2)` -/

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem finrank_c2 : Module.finrank ℝ ℂ² = 3 + 1 := by
  rw [← Module.finrank_mul_finrank ℝ ℂ ℂ², finrank_euclideanSpace, Complex.finrank_real_complex]
  simp

instance : Fact (Module.finrank ℝ ℂ² = 3 + 1) := ⟨finrank_c2⟩

theorem mem_sphere_iff (z : ℂ²) :
    z ∈ sphere (0 : ℂ²) 1 ↔ z 0 * star (z 0) + z 1 * star (z 1) = 1 := by
  rw [mem_sphere_zero_iff_norm, ← sq_eq_sq₀ (norm_nonneg _) zero_le_one, one_pow,
    EuclideanSpace.norm_sq_eq, Fin.sum_univ_two, Complex.star_def, Complex.mul_conj,
    Complex.mul_conj, Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq,
    ← Complex.ofReal_add, ← Complex.ofReal_one, Complex.ofReal_inj]

/-- The first row of an element of `SU(2)`. -/
def row (u : SU₂) : sphere (0 : ℂ²) 1 := ⟨!₂[(toSL2 u).a, (toSL2 u).b], (mem_sphere_iff _).2 (by
  have hd := (toSL2 u).det
  rw [(toSL2_mem u).1, (toSL2_mem u).2] at hd
  change (toSL2 u).a * star (toSL2 u).a + (toSL2 u).b * star (toSL2 u).b = 1
  linear_combination hd)⟩

theorem row_bijective : Function.Bijective row := by
  constructor
  · intro u v h
    have ha : (toSL2 u).a = (toSL2 v).a := congrArg (fun z : sphere (0 : ℂ²) 1 => z.1 0) h
    have hb : (toSL2 u).b = (toSL2 v).b := congrArg (fun z : sphere (0 : ℂ²) 1 => z.1 1) h
    refine isSU2.inj (SL2.ext ha hb ?_ ?_)
    · rw [(toSL2_mem u).2, (toSL2_mem v).2, hb]
    · rw [(toSL2_mem u).1, (toSL2_mem v).1, ha]
  · intro z
    obtain ⟨u, hu⟩ := isSU2.surj ⟨z.1 0, z.1 1, -star (z.1 1), star (z.1 0), by
      linear_combination (mem_sphere_iff z.1).1 z.2⟩ ⟨rfl, rfl⟩
    refine ⟨u, Subtype.ext ?_⟩
    ext i
    fin_cases i
    · exact congrArg SL2.a hu
    · exact congrArg SL2.b hu

theorem continuous_row : Continuous row := by
  refine Continuous.subtype_mk ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)) _
  fin_cases i
  · exact isSU2.cont_a
  · exact isSU2.cont_b

/-- **`SU(2)` is the unit sphere of `ℂ²`**, through the first row. -/
noncomputable def homeo : SU₂ ≃ₜ sphere (0 : ℂ²) 1 :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective row row_bijective) continuous_row

theorem homeo_zero (u : SU₂) : (homeo u : ℂ²) 0 = (toSL2 u).a := rfl

theorem homeo_one (u : SU₂) : (homeo u : ℂ²) 1 = (toSL2 u).b := rfl

/-- The charts of the 3-sphere, read on `SU(2)`. -/
noncomputable instance : ChartedSpace (EuclideanSpace ℝ (Fin 3)) SU₂ := homeo.transportCharts

/-- **`SU(2)` is a Lie group.** -/
instance lieGroup : LieGroup (𝓡 3) ∞ SU₂ := by
  have hm : IsManifold (𝓡 3) ∞ SU₂ := homeo.transport_isManifold (𝓡 3) ∞
  have sh : ContMDiff (𝓡 3) (𝓡 3) ∞ homeo := homeo.transport_contMDiff (𝓡 3) ∞
  have ss : ContMDiff (𝓡 3) (𝓡 3) ∞ homeo.symm := homeo.transport_contMDiff_symm (𝓡 3) ∞
  have sc : ContMDiff (𝓡 3) 𝓘(ℝ, ℂ²) ∞ fun u : SU₂ => (homeo u : ℂ²) :=
    contMDiff_coe_sphere.comp sh
  have hp : ∀ i, ContDiff ℝ ∞ fun z : ℂ² => z i := fun i =>
    ((EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ).contDiff
  have hc : ContDiff ℝ ∞ fun z : ℂ => star z := Complex.conjCLE.contDiff
  have hE : ∀ {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] {f : V → Fin 2 → ℂ},
      ContDiff ℝ ∞ f → ContDiff ℝ ∞ fun v => (WithLp.toLp 2 (f v) : ℂ²) := fun hf =>
    ((PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin 2 => ℂ).symm.contDiff).comp hf
  have hmul : ContMDiff ((𝓡 3).prod (𝓡 3)) (𝓡 3) ∞ fun p : SU₂ × SU₂ => p.1 * p.2 := by
    have key : ContDiff ℝ ∞ fun p : ℂ² × ℂ² =>
        (!₂[p.1 0 * p.2 0 - p.1 1 * star (p.2 1), p.1 0 * p.2 1 + p.1 1 * star (p.2 0)] : ℂ²) := by
      have a : ∀ i, ContDiff ℝ ∞ fun p : ℂ² × ℂ² => p.1 i := fun i => (hp i).comp contDiff_fst
      have b : ∀ i, ContDiff ℝ ∞ fun p : ℂ² × ℂ² => p.2 i := fun i => (hp i).comp contDiff_snd
      refine hE (contDiff_pi.2 fun i => ?_)
      fin_cases i
      · exact ((a 0).mul (b 0)).sub ((a 1).mul (hc.comp (b 1)))
      · exact ((a 0).mul (b 1)).add ((a 1).mul (hc.comp (b 0)))
    have h1 : ContMDiff ((𝓡 3).prod (𝓡 3)) 𝓘(ℝ, ℂ²) ∞
        fun p : SU₂ × SU₂ => (homeo (p.1 * p.2) : ℂ²) := by
      refine (key.contMDiff.comp ((sc.comp contMDiff_fst).prodMk_space (sc.comp contMDiff_snd))).congr
        fun p => ?_
      have hm := map_mul toSL2 p.1 p.2
      ext i
      fin_cases i
      · change (toSL2 (p.1 * p.2)).a = (toSL2 p.1).a * (toSL2 p.2).a -
          (toSL2 p.1).b * star (toSL2 p.2).b
        rw [hm, SL2.mul_a, (toSL2_mem p.2).2]; ring
      · change (toSL2 (p.1 * p.2)).b = (toSL2 p.1).a * (toSL2 p.2).b +
          (toSL2 p.1).b * star (toSL2 p.2).a
        rw [hm, SL2.mul_b, (toSL2_mem p.2).1]
    refine (ss.comp (h1.codRestrict_sphere fun p => (homeo (p.1 * p.2)).2)).congr fun p => ?_
    exact (homeo.symm_apply_apply _).symm
  have hinv : ContMDiff (𝓡 3) (𝓡 3) ∞ fun u : SU₂ => u⁻¹ := by
    have key : ContDiff ℝ ∞ fun p : ℂ² => (!₂[star (p 0), -p 1] : ℂ²) := by
      refine hE (contDiff_pi.2 fun i => ?_)
      fin_cases i
      · exact hc.comp (hp 0)
      · exact (hp 1).neg
    have h1 : ContMDiff (𝓡 3) 𝓘(ℝ, ℂ²) ∞ fun u : SU₂ => (homeo u⁻¹ : ℂ²) := by
      refine (key.contMDiff.comp sc).congr fun u => ?_
      have hm := map_inv toSL2 u
      ext i
      fin_cases i
      · change (toSL2 u⁻¹).a = star (toSL2 u).a
        rw [hm, SL2.inv_a, (toSL2_mem u).1]
      · change (toSL2 u⁻¹).b = -(toSL2 u).b
        rw [hm, SL2.inv_b]
    refine (ss.comp (h1.codRestrict_sphere fun u => (homeo u⁻¹).2)).congr fun p => ?_
    exact (homeo.symm_apply_apply _).symm
  exact { hm with contMDiff_mul := hmul, contMDiff_inv := hinv }

/-- **Every continuous principal `SU(2)`-bundle over `ℙ¹(ℂ)` is trivial.** -/
theorem trivial {P : Type*} [TopologicalSpace P] [MulAction SU₂ P] [ContinuousSMul SU₂ P]
    {π : P → OnePoint ℂ} (hπ : PrincipalBundle.IsPrincipalBundle SU₂ π) :
    ∃ s : OnePoint ℂ → P, Continuous s ∧ (∀ x, π (s x) = x) ∧
      ∃ Φ : OnePoint ℂ × SU₂ ≃ₜ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 := by
  exact PrincipalBundle.trivial_of_group_sphere (by rw [finrank_c2]; norm_num) homeo hπ

/-- **Every smooth principal `SU(2)`-bundle over a smooth surface homeomorphic to `ℙ¹(ℂ)` is
smoothly trivial.** -/
theorem smooth_trivial {EM HM M EP HP P : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
    [FiniteDimensional ℝ EM] [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM}
    [TopologicalSpace M] [ChartedSpace HM M] [IsManifold IM ∞ M] [NormedAddCommGroup EP]
    [NormedSpace ℝ EP] [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P]
    [ChartedSpace HP P] [MulAction SU₂ P] {π : P → M}
    (hπ : PrincipalBundle.IsSmoothPrincipalBundle (G := SU₂) IM IP (𝓡 3) ⊤ π)
    (e : M ≃ₜ OnePoint ℂ) :
    ∃ s : M → P, ContMDiff IM IP ∞ s ∧ (∀ x, π (s x) = x) ∧
      ∃ Φ : (M × SU₂) ≃ₘ⟮IM.prod (𝓡 3), IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧
        ∀ z, π (Φ z) = z.1 := by
  haveI : LieGroup (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) SU₂ := lieGroup
  exact hπ.smooth_trivial_of_group_sphere (by rw [finrank_c2]; norm_num) homeo e

/-- **`prop:su2-bundle-sphere-trivial`.**

1. If a topological group is homeomorphic to the unit sphere of a real vector space of dimension
   greater than `2`, then every principal bundle for it over `ℙ¹(ℂ)` is trivial.
2. If a Lie group is homeomorphic to such a sphere, then every `C^n` principal bundle for it over a
   smooth manifold homeomorphic to `ℙ¹(ℂ)` is trivial, by a `C^n` diffeomorphism.
3. `SU(2)` is a Lie group, and it is homeomorphic to the unit sphere of `ℂ²`, which has real
   dimension `4`. -/
theorem sphere_bundles_trivial :
    (∀ (F G P : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F] [Group G]
      [TopologicalSpace G] [IsTopologicalGroup G] [TopologicalSpace P] [MulAction G P]
      [ContinuousSMul G P] (π : P → OnePoint ℂ), 2 < Module.finrank ℝ F →
      Nonempty (G ≃ₜ sphere (0 : F) 1) → PrincipalBundle.IsPrincipalBundle G π →
      ∃ s : OnePoint ℂ → P, Continuous s ∧ (∀ x, π (s x) = x) ∧
        ∃ Φ : OnePoint ℂ × G ≃ₜ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1) ∧
    (∀ (F EM HM M EP HP P E H G : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]
      [FiniteDimensional ℝ F] [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
      [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [TopologicalSpace M]
      [ChartedSpace HM M] [IsManifold IM ∞ M] [NormedAddCommGroup EP] [NormedSpace ℝ EP]
      [TopologicalSpace HP] (IP : ModelWithCorners ℝ EP HP) [TopologicalSpace P]
      [ChartedSpace HP P] [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
      (I : ModelWithCorners ℝ E H) [I.Boundaryless] [TopologicalSpace G] [ChartedSpace H G]
      [Group G] [MulAction G P] (n : ℕ∞) [LieGroup I n G] (π : P → M), 2 < Module.finrank ℝ F →
      Nonempty (G ≃ₜ sphere (0 : F) 1) → Nonempty (M ≃ₜ OnePoint ℂ) →
      PrincipalBundle.IsSmoothPrincipalBundle (G := G) IM IP I n π →
      ∃ s : M → P, ContMDiff IM IP n s ∧ (∀ x, π (s x) = x) ∧
        ∃ Φ : (M × G) ≃ₘ^n⟮IM.prod I, IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1) ∧
    LieGroup (𝓡 3) ∞ SU₂ ∧ Nonempty (SU₂ ≃ₜ sphere (0 : ℂ²) 1) ∧ Module.finrank ℝ ℂ² = 4 :=
  ⟨fun _ _ _ _ _ _ _ _ _ _ _ _ _ hF h hπ => PrincipalBundle.trivial_of_group_sphere hF h.some hπ,
    fun _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ hF h e hπ =>
      hπ.smooth_trivial_of_group_sphere hF h.some e.some,
    lieGroup, ⟨homeo⟩, finrank_c2⟩

end SU2Sphere
