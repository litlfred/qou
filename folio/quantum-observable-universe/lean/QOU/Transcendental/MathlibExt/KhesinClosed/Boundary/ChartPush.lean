import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.HalfSpacePushBump
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.PushOnCompose
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorOpen

/-!
# One chart push, extended to the manifold by the identity

Toward the collar push of bean `qou-uw6b`. Take the chart `φ = extChartAt I x₀`, and assume the
model is a half-space chart: `range I = {x | 0 ≤ x₂}`. Take the bumped push `P = pushB ε c χ`
of `HalfSpacePushBump`, and assume its box
`Kb = {x | 0 ≤ x₂ ≤ ε + cε², tang x ∈ tsupport χ}` lies in the chart's target.

Then `chartPush`, which is `φ⁻¹ ∘ P ∘ φ` on the chart's domain and the identity elsewhere, is a
push (`PushOn`, `pushOn_chartPush`):

* `C¹`, because it is the identity off the compact set `φ⁻¹(Kb)`, which lies in the domain;
* injective, because `P` is injective on the half-space and keeps the target;
* it sends every point of the domain where `χ(tang (φ y)) > 0` into the interior;
* it is the identity near any set disjoint from `φ⁻¹(Kb)`.

Covering the boundary part of a compact set by finitely many such charts, `PushOn.biUnion` then
gives one push for the whole set.
-/

set_option autoImplicit false
open Set Filter Topology
open scoped Manifold
open MathlibExt.KhesinCorrected MathlibExt.KhesinClosed.HalfSpacePush

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

local notation "e₂" => EuclideanSpace.single (2 : Fin 3) (1 : ℝ)

/-- The box outside which the bumped push is the identity. -/
def pushBox (ε c : ℝ) (χ : E3 → ℝ) : Set E3 :=
  {x | 0 ≤ x 2 ∧ x 2 ≤ ε + c * ε ^ 2 ∧ tang x ∈ tsupport χ}

lemma tang_add (x : E3) : x = tang x + x 2 • e₂ := by simp [tang]

lemma continuous_two : Continuous fun x : E3 => x 2 :=
  (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 3) 2).continuous

lemma isCompact_pushBox (ε c : ℝ) {χ : E3 → ℝ} (hχ : HasCompactSupport χ) :
    IsCompact (pushBox ε c χ) := by
  have hK : IsCompact ((fun p : E3 × ℝ => p.1 + p.2 • e₂) ''
      (tsupport χ ×ˢ Icc 0 (ε + c * ε ^ 2))) :=
    (hχ.isCompact.prod isCompact_Icc).image (by fun_prop)
  refine hK.of_isClosed_subset ?_ ?_
  · have ht : Continuous tang := contDiff_tang.continuous
    show IsClosed ({x : E3 | 0 ≤ x 2} ∩ ({x : E3 | x 2 ≤ ε + c * ε ^ 2} ∩ tang ⁻¹' tsupport χ))
    exact (isClosed_le continuous_const continuous_two).inter
      ((isClosed_le continuous_two continuous_const).inter ((isClosed_tsupport χ).preimage ht))
  · rintro x ⟨h0, h1, h2⟩
    exact ⟨(tang x, x 2), ⟨h2, h0, h1⟩, (tang_add x).symm⟩

/-- Where the bumped push moves a point of the half-space, that point is in the box. -/
lemma mem_pushBox_of_ne {ε c : ℝ} {χ : E3 → ℝ} {x : E3} (hc : 0 ≤ c) (hx : 0 ≤ x 2)
    (h : pushB ε c χ x ≠ x) : x ∈ pushBox ε c χ := by
  refine ⟨hx, ?_, subset_tsupport _ fun h0 => h (pushB_of_chi_zero ε c h0)⟩
  by_contra hlt
  exact h (pushB_of_le χ (by nlinarith [sq_nonneg ε, hlt]))

variable [IsManifold I 1 M]

/-- **The chart push**: `φ⁻¹ ∘ P ∘ φ` on the chart's domain, the identity elsewhere. -/
noncomputable def chartPush (x₀ : M) (ε c : ℝ) (χ : E3 → ℝ) (y : M) : M := by
  classical
  exact if y ∈ (extChartAt I x₀).source then (extChartAt I x₀).symm
    (pushB ε c χ (extChartAt I x₀ y)) else y

lemma chartPush_of_not_source {x₀ y : M} {ε c : ℝ} {χ : E3 → ℝ}
    (hy : y ∉ (extChartAt I x₀).source) : chartPush (I := I) x₀ ε c χ y = y := by
  unfold chartPush; rw [if_neg hy]

variable (hrange : range I = {x : E3 | 0 ≤ x 2})
  {x₀ : M} {ε c : ℝ} {χ : E3 → ℝ} (hε : 0 < ε) (hc : 0 < c) (hcε : 2 * c * ε < 1)
  (hχ : ContDiff ℝ 1 χ) (hχs : HasCompactSupport χ) (hχ0 : ∀ y, 0 ≤ χ y) (hχ1 : ∀ y, χ y ≤ 1)
  (hbox : pushBox ε c χ ⊆ (extChartAt I x₀).target)

include hrange in
lemma two_nonneg_of_target {x : E3} (hx : x ∈ (extChartAt I x₀).target) : 0 ≤ x 2 := by
  have := extChartAt_target_subset_range (I := I) x₀ hx
  rw [hrange] at this; exact this

include hrange hε hc hχ0 hχ1 hbox in
/-- The bumped push keeps the chart's target. -/
lemma pushB_mem_target {x : E3} (hx : x ∈ (extChartAt I x₀).target) :
    pushB ε c χ x ∈ (extChartAt I x₀).target := by
  by_cases h : pushB ε c χ x = x
  · rw [h]; exact hx
  have hx0 := two_nonneg_of_target hrange hx
  obtain ⟨_, h1, h2⟩ := mem_pushBox_of_ne hc.le hx0 h
  have hlt : x 2 < ε := by
    by_contra hle; exact h (pushB_of_le χ (not_lt.1 hle))
  obtain ⟨hp0, hp1⟩ := pushB_two_le hε.le hc.le hχ0 hχ1 hx0
  refine hbox ⟨by linarith, by linarith, ?_⟩
  rw [tang_pushB]; exact h2

/-- The image under the chart's inverse of the box, outside which the chart push is the
identity. -/
def chartBox (x₀ : M) (ε c : ℝ) (χ : E3 → ℝ) : Set M :=
  (extChartAt I x₀).symm '' pushBox ε c χ

include hrange hc in
lemma chartPush_of_not_mem {y : M} (hy : y ∉ chartBox (I := I) x₀ ε c χ) :
    chartPush (I := I) x₀ ε c χ y = y := by
  unfold chartPush
  split_ifs with hs
  · have ht := (extChartAt I x₀).map_source hs
    have hne : pushB ε c χ (extChartAt I x₀ y) = extChartAt I x₀ y := by
      by_contra hne
      exact hy ⟨_, mem_pushBox_of_ne hc.le (two_nonneg_of_target hrange ht) hne,
        (extChartAt I x₀).left_inv hs⟩
    rw [hne]; exact (extChartAt I x₀).left_inv hs
  · rfl

include hbox in
lemma chartBox_subset_source : chartBox (I := I) x₀ ε c χ ⊆ (extChartAt I x₀).source := by
  rintro _ ⟨x, hx, rfl⟩; exact (extChartAt I x₀).map_target (hbox hx)

variable [T2Space M]

include hχs hbox in
lemma isClosed_chartBox : IsClosed (chartBox (I := I) x₀ ε c χ) :=
  ((isCompact_pushBox ε c hχs).image_of_continuousOn
    ((continuousOn_extChartAt_symm x₀).mono hbox)).isClosed

include hrange hc hχs hbox in
lemma chartPush_eventually_id {y : M} (hy : y ∉ chartBox (I := I) x₀ ε c χ) :
    chartPush (I := I) x₀ ε c χ =ᶠ[𝓝 y] id :=
  Filter.mem_of_superset ((isClosed_chartBox hχs hbox).isOpen_compl.mem_nhds hy)
    fun _ hz => chartPush_of_not_mem hrange hc hz

omit [T2Space M] in
include hrange hε hc hχ0 hχ1 hbox in
lemma chartPush_of_mem {y : M} (hy : y ∈ (extChartAt I x₀).source) :
    chartPush (I := I) x₀ ε c χ y ∈ (extChartAt I x₀).source ∧
      extChartAt I x₀ (chartPush (I := I) x₀ ε c χ y) = pushB ε c χ (extChartAt I x₀ y) := by
  have hP := pushB_mem_target hrange hε hc hχ0 hχ1 hbox ((extChartAt I x₀).map_source hy)
  simp only [chartPush, if_pos hy]
  exact ⟨(extChartAt I x₀).map_target hP, (extChartAt I x₀).right_inv hP⟩

include hrange in
lemma interior_of_two_pos {y : M} (hy : y ∈ (extChartAt I x₀).source)
    (h : 0 < extChartAt I x₀ y 2) : y ∈ interiorPoints I M := by
  refine isInteriorPoint_of_chart hy ?_
  have hsub : {x : E3 | 0 < x 2} ⊆ {x : E3 | 0 ≤ x 2} := fun _ hx => Set.mem_setOf.2 (le_of_lt hx)
  rw [hrange]
  exact interior_maximal hsub (isOpen_lt continuous_const continuous_two) h

include hrange hε hc hχ0 hχ1 hbox in
/-- The chart push either fixes a point or sends it into the interior. -/
lemma chartPush_fix_or_interior (y : M) :
    chartPush (I := I) x₀ ε c χ y = y ∨ chartPush (I := I) x₀ ε c χ y ∈ interiorPoints I M := by
  by_cases hs : y ∈ (extChartAt I x₀).source
  · obtain ⟨hs', he⟩ := chartPush_of_mem hrange hε hc hχ0 hχ1 hbox hs
    by_cases hm : pushB ε c χ (extChartAt I x₀ y) = extChartAt I x₀ y
    · left; simp only [chartPush, if_pos hs, hm]; exact (extChartAt I x₀).left_inv hs
    · right
      have hx0 := two_nonneg_of_target hrange ((extChartAt I x₀).map_source hs)
      have hχpos : 0 < χ (tang (extChartAt I x₀ y)) :=
        (hχ0 _).lt_of_ne' fun h0 => hm (pushB_of_chi_zero ε c h0)
      refine interior_of_two_pos hrange hs' ?_
      rw [he]; exact pushB_pos hε hc hχ0 hx0 (Or.inr hχpos)
  · left; exact chartPush_of_not_source hs

include hrange hε hc hcε hχ hχs hχ0 hχ1 hbox in
/-- **One chart push is a push** on the points of the chart where the bump is positive. -/
theorem pushOn_chartPush {K : Set M} (hK : Disjoint K (chartBox (I := I) x₀ ε c χ)) :
    PushOn I (interiorPoints I M)
      {y | y ∈ (extChartAt I x₀).source ∧ 0 < χ (tang (extChartAt I x₀ y))} K
      (chartPush (I := I) x₀ ε c χ) where
  smooth := by
    intro y
    by_cases hy : y ∈ chartBox (I := I) x₀ ε c χ
    · have hs := chartBox_subset_source hbox hy
      have hnhds : (extChartAt I x₀).source ∈ 𝓝 y := (isOpen_extChartAt_source x₀).mem_nhds hs
      have heq : chartPush (I := I) x₀ ε c χ =ᶠ[𝓝 y]
          (extChartAt I x₀).symm ∘ pushB ε c χ ∘ extChartAt I x₀ :=
        Filter.mem_of_superset hnhds fun z hz => by
          show chartPush (I := I) x₀ ε c χ z = _; unfold chartPush; rw [if_pos hz]; rfl
      refine ContMDiffAt.congr_of_eventuallyEq ?_ heq
      have hP : ContMDiff 𝓘(ℝ, E3) 𝓘(ℝ, E3) 1 (pushB ε c χ) :=
        contMDiff_iff_contDiff.2 (contDiff_pushB ε c hχ)
      have hE : ContMDiffAt I 𝓘(ℝ, E3) 1 (extChartAt I x₀) y :=
        contMDiffAt_extChartAt' (by rwa [← extChartAt_source (I := I)])
      have h1 : ContMDiffWithinAt I 𝓘(ℝ, E3) 1 (pushB ε c χ ∘ extChartAt I x₀)
          (extChartAt I x₀).source y :=
        ((hP (extChartAt I x₀ y)).comp y hE).contMDiffWithinAt
      have h2 := (contMDiffOn_extChartAt_symm (n := 1) (I := I) x₀) _
        (pushB_mem_target hrange hε hc hχ0 hχ1 hbox ((extChartAt I x₀).map_source hs))
      exact (h2.comp y h1 fun z hz =>
        pushB_mem_target hrange hε hc hχ0 hχ1 hbox ((extChartAt I x₀).map_source hz)).contMDiffAt
          hnhds
    · exact contMDiffAt_id.congr_of_eventuallyEq (chartPush_eventually_id hrange hc hχs hbox hy)
  inj := by
    intro y y' h
    by_cases hy : y ∈ (extChartAt I x₀).source <;> by_cases hy' : y' ∈ (extChartAt I x₀).source
    · obtain ⟨_, he⟩ := chartPush_of_mem hrange hε hc hχ0 hχ1 hbox hy
      obtain ⟨_, he'⟩ := chartPush_of_mem hrange hε hc hχ0 hχ1 hbox hy'
      have hp : pushB ε c χ (extChartAt I x₀ y) = pushB ε c χ (extChartAt I x₀ y') := by
        rw [← he, ← he', h]
      have ht := (extChartAt I x₀).map_source hy
      have ht' := (extChartAt I x₀).map_source hy'
      have := pushB_injOn hε.le hc.le hcε hχ0 hχ1 (two_nonneg_of_target hrange ht)
        (two_nonneg_of_target hrange ht') hp
      exact (extChartAt I x₀).injOn hy hy' this
    · exfalso; apply hy'
      have := (chartPush_of_mem hrange hε hc hχ0 hχ1 hbox hy).1
      rwa [h, chartPush_of_not_source hy'] at this
    · exfalso; apply hy
      have := (chartPush_of_mem hrange hε hc hχ0 hχ1 hbox hy').1
      rwa [← h, chartPush_of_not_source hy] at this
    · rwa [chartPush_of_not_source hy, chartPush_of_not_source hy'] at h
  keep := fun y hy => by
    rcases chartPush_fix_or_interior hrange hε hc hχ0 hχ1 hbox y with h | h
    · rw [h]; exact hy
    · exact h
  outside := fun y _ => (chartPush_fix_or_interior hrange hε hc hχ0 hχ1 hbox y).symm
  into := fun y ⟨hs, hpos⟩ => by
    obtain ⟨hs', he⟩ := chartPush_of_mem hrange hε hc hχ0 hχ1 hbox hs
    refine interior_of_two_pos hrange hs' ?_
    rw [he]
    exact pushB_pos hε hc hχ0 (two_nonneg_of_target hrange ((extChartAt I x₀).map_source hs))
      (Or.inr hpos)
  fix := fun y hy => chartPush_eventually_id hrange hc hχs hbox (hK.notMem_of_mem_left hy)

end MathlibExt.KhesinClosed
