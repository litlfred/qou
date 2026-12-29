import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
import Mathlib.GroupTheory.Coset.Defs

/-!
# The manifold `H\G`

Let `G` be a Lie group and `H` a subgroup. A **slice** (`Slice`) consists of an open set `W ∋ 1` of
`G`, stable under left multiplication by `H`, and smooth maps `β : W → B`, `s : B → W` for an open set
`B` of a normed space `F`, such that `β` is constant on the cosets `H g`, `β ∘ s = id`, and `s (β g)`
lies in `H g`. So `β` identifies the cosets in `W` with `B`.

A slice makes the space `H\G` of cosets a manifold modelled on `F`: the chart at `H g₀` is
`H g ↦ β (g g₀⁻¹)` (`isManifold`). For this structure

* the projection `π : G → H\G` is smooth (`contMDiff_mk`) and has smooth local sections
  (`exists_section`);
* a map from `H\G` is smooth when its pull-back to `G` is (`contMDiff_of_mk`);
* the right action of `G` is smooth (`contMDiff_act`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace FothLeitner2003.QuotientManifold

open Set
open scoped Manifold Topology ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  [LieGroup J ∞ G] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A slice of the subgroup `H` of `G`. -/
structure Slice (J : ModelWithCorners ℝ E HG) (H : Subgroup G) (F : Type*) [NormedAddCommGroup F]
    [NormedSpace ℝ F] where
  /-- the open set of `G` -/
  W : Set G
  /-- the open set of the model space -/
  B : Set F
  /-- the coordinates of a coset -/
  β : G → F
  /-- the section -/
  s : F → G
  isOpen_W : IsOpen W
  isOpen_B : IsOpen B
  one_mem : 1 ∈ W
  mul_mem : ∀ σ ∈ H, ∀ g ∈ W, σ * g ∈ W
  β_mul : ∀ σ ∈ H, ∀ g ∈ W, β (σ * g) = β g
  s_mem : ∀ x ∈ B, s x ∈ W
  β_s : ∀ x ∈ B, β (s x) = x
  β_mem : ∀ g ∈ W, β g ∈ B
  s_β : ∀ g ∈ W, s (β g) * g⁻¹ ∈ H
  smooth_β : ContMDiffOn J 𝓘(ℝ, F) ∞ β W
  smooth_s : ContMDiffOn 𝓘(ℝ, F) J ∞ s B

variable {H : Subgroup G} (S : Slice J H F)

/-- The space `H\G` of cosets `H g`, with the slice that gives it its charts. -/
def Cosets (_ : Slice J H F) : Type _ := Quotient (QuotientGroup.rightRel H)

instance : TopologicalSpace (Cosets S) := inferInstanceAs (TopologicalSpace (Quotient _))

/-- The projection `g ↦ H g`. -/
def mk (g : G) : Cosets S := Quotient.mk _ g

variable {S}

lemma mk_eq {g h : G} : mk S g = mk S h ↔ h * g⁻¹ ∈ H :=
  Quotient.eq.trans QuotientGroup.rightRel_apply

lemma mk_mul_left {σ : G} (hσ : σ ∈ H) (g : G) : mk S (σ * g) = mk S g :=
  mk_eq.2 (by simpa using H.inv_mem hσ)

lemma mk_surjective : Function.Surjective (mk S) := Quotient.mk_surjective

lemma continuous_mk : Continuous (mk S) := continuous_quot_mk

variable (S) in
/-- A representative of a coset. -/
noncomputable def rep (p : Cosets S) : G := Quotient.out p

lemma mk_rep (p : Cosets S) : mk S (rep S p) = p := Quotient.out_eq p

lemma isOpenMap_mk [ContinuousMul G] : IsOpenMap (mk S) := by
  intro O hO
  have h : mk S ⁻¹' (mk S '' O) = ⋃ σ ∈ H, (σ * ·) ⁻¹' O := by
    ext g
    simp only [mem_preimage, mem_image, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨h, hh, e⟩
      exact ⟨h * g⁻¹, mk_eq.1 e.symm, by simpa using hh⟩
    · rintro ⟨σ, hσ, h⟩
      exact ⟨σ * g, h, mk_mul_left hσ g⟩
  refine isOpen_coinduced.2 ?_
  change IsOpen (mk S ⁻¹' (mk S '' O))
  rw [h]
  exact isOpen_biUnion fun σ _ => hO.preimage (continuous_const.mul continuous_id)

lemma mem_W_iff {g h : G} (e : mk S g = mk S h) (k : G) : g * k ∈ S.W ↔ h * k ∈ S.W := by
  have h1 := mk_eq.1 e
  constructor
  · intro hg
    have := S.mul_mem _ h1 _ hg
    rwa [mul_assoc, inv_mul_cancel_left] at this
  · intro hh
    have := S.mul_mem _ (H.inv_mem h1) _ hh
    rwa [mul_inv_rev, inv_inv, mul_assoc, inv_mul_cancel_left] at this

lemma β_eq {g h : G} (e : mk S g = mk S h) {k : G} (hg : g * k ∈ S.W) :
    S.β (h * k) = S.β (g * k) := by
  have := S.β_mul _ (mk_eq.1 e) _ hg
  rwa [mul_assoc, inv_mul_cancel_left] at this

variable (S) in
/-- The chart at `H g₀`. -/
noncomputable def chart [ContinuousMul G] (g₀ : G) : OpenPartialHomeomorph (Cosets S) F where
  toFun p := S.β (rep S p * g₀⁻¹)
  invFun x := mk S (S.s x * g₀)
  source := {p | rep S p * g₀⁻¹ ∈ S.W}
  target := S.B
  map_source' p hp := S.β_mem _ hp
  map_target' x hx := by
    refine (mem_W_iff (mk_rep _).symm g₀⁻¹).1 ?_
    rw [mul_inv_cancel_right]; exact S.s_mem x hx
  left_inv' p hp := by
    have h1 := S.s_β _ hp
    rw [mul_inv_rev, inv_inv, ← mul_assoc] at h1
    exact (mk_eq.2 h1).symm.trans (mk_rep p)
  right_inv' x hx := by
    have h1 : S.s x * g₀ * g₀⁻¹ ∈ S.W := by rw [mul_inv_cancel_right]; exact S.s_mem x hx
    rw [β_eq (mk_rep (mk S (S.s x * g₀))).symm h1, mul_inv_cancel_right, S.β_s x hx]
  open_source := by
    have h : {p | rep S p * g₀⁻¹ ∈ S.W} = mk S '' ((· * g₀⁻¹) ⁻¹' S.W) := by
      ext p
      constructor
      · exact fun hp => ⟨rep S p, hp, mk_rep p⟩
      · rintro ⟨g, hg, rfl⟩
        exact (mem_W_iff (mk_rep _).symm g₀⁻¹).1 hg
    rw [h]
    exact isOpenMap_mk _ (S.isOpen_W.preimage (continuous_id.mul continuous_const))
  open_target := S.isOpen_B
  continuousOn_toFun := by
    intro p hp
    have h1 : ContinuousAt (fun g => S.β (g * g₀⁻¹)) (rep S p) :=
      ContinuousAt.comp (f := fun g => g * g₀⁻¹)
        ((S.smooth_β.continuousOn _ hp).continuousAt (S.isOpen_W.mem_nhds hp))
        (continuous_id.mul continuous_const).continuousAt
    refine ContinuousAt.continuousWithinAt fun O hO => ?_
    have h2 : (fun g => S.β (g * g₀⁻¹)) ⁻¹' O ∩ (· * g₀⁻¹) ⁻¹' S.W ∈ 𝓝 (rep S p) :=
      Filter.inter_mem (h1 hO) ((S.isOpen_W.preimage
        (f := fun g => g * g₀⁻¹) (continuous_id.mul continuous_const)).mem_nhds hp)
    have h3 := (isOpenMap_mk (S := S)).image_mem_nhds h2
    rw [mk_rep] at h3
    refine Filter.mem_map.2 (Filter.mem_of_superset h3 ?_)
    rintro _ ⟨g, ⟨hg, hg'⟩, rfl⟩
    change S.β (rep S (mk S g) * g₀⁻¹) ∈ O
    rw [β_eq (mk_rep _).symm hg']; exact hg
  continuousOn_invFun := continuous_mk.comp_continuousOn
    (S.smooth_s.continuousOn.mul continuousOn_const)

section Manifold

variable [ContinuousMul G]

lemma mk_mem_source {g₀ g : G} : mk S g ∈ (chart S g₀).source ↔ g * g₀⁻¹ ∈ S.W :=
  mem_W_iff (mk_rep _) g₀⁻¹

lemma chart_mk {g₀ g : G} (h : g * g₀⁻¹ ∈ S.W) : chart S g₀ (mk S g) = S.β (g * g₀⁻¹) :=
  β_eq (mk_rep _).symm h

lemma chart_symm (g₀ : G) (x : F) : (chart S g₀).symm x = mk S (S.s x * g₀) := rfl

noncomputable instance : ChartedSpace F (Cosets S) where
  atlas := range (chart S)
  chartAt p := chart S (rep S p)
  mem_chart_source p := by
    change rep S p * (rep S p)⁻¹ ∈ S.W
    rw [mul_inv_cancel]; exact S.one_mem
  chart_mem_atlas p := ⟨_, rfl⟩

lemma contMDiffAt_β {g : G} (hg : g ∈ S.W) : ContMDiffAt J 𝓘(ℝ, F) ∞ S.β g :=
  (S.smooth_β g hg).contMDiffAt (S.isOpen_W.mem_nhds hg)

lemma contMDiffAt_s {x : F} (hx : x ∈ S.B) : ContMDiffAt 𝓘(ℝ, F) J ∞ S.s x :=
  (S.smooth_s x hx).contMDiffAt (S.isOpen_B.mem_nhds hx)

/-- **`H\G` is a manifold.** -/
instance isManifold : IsManifold 𝓘(ℝ, F) ∞ (Cosets S) := by
  refine isManifold_of_contDiffOn _ _ _ ?_
  rintro _ _ ⟨g₀, rfl⟩ ⟨g₁, rfl⟩ x hx
  simp only [modelWithCornersSelf_coe, modelWithCornersSelf_coe_symm, preimage_id, range_id,
    inter_univ] at hx
  rw [OpenPartialHomeomorph.trans_source] at hx
  obtain ⟨hx, hx'⟩ := hx
  have hx' : S.s x * g₀ * g₁⁻¹ ∈ S.W := mk_mem_source.1 hx'
  have h1 : ContMDiffAt 𝓘(ℝ, F) J ∞ (fun y => S.s y * g₀ * g₁⁻¹) x :=
    ((contMDiffAt_s hx).mul contMDiffAt_const).mul contMDiffAt_const
  have h2 : ContMDiffAt 𝓘(ℝ, F) 𝓘(ℝ, F) ∞ (fun y => S.β (S.s y * g₀ * g₁⁻¹)) x :=
    ContMDiffAt.comp (f := fun y => S.s y * g₀ * g₁⁻¹) x (contMDiffAt_β hx') h1
  refine (h2.contDiffAt.congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [h1.continuousAt.preimage_mem_nhds (S.isOpen_W.mem_nhds hx')] with y hy
  exact chart_mk hy

/-- The projection `G → H\G` is smooth. -/
theorem contMDiff_mk : ContMDiff J 𝓘(ℝ, F) ∞ (mk S) := by
  intro g
  refine (contMDiffAt_iff_target (I := J) (I' := 𝓘(ℝ, F))).2 ⟨continuous_mk.continuousAt, ?_⟩
  set g₀ := rep S (mk S g)
  have hg : g * g₀⁻¹ ∈ S.W := mk_mem_source.1 (mem_chart_source F (mk S g))
  have h1 : ContMDiffAt J J ∞ (fun h => h * g₀⁻¹) g := contMDiffAt_id.mul contMDiffAt_const
  refine (ContMDiffAt.comp (f := fun h => h * g₀⁻¹) g (contMDiffAt_β hg) h1).congr_of_eventuallyEq ?_
  filter_upwards [h1.continuousAt.preimage_mem_nhds (S.isOpen_W.mem_nhds hg)] with h hh
  exact chart_mk hh

/-- The projection `G → H\G` has smooth local sections. -/
theorem exists_section (p : Cosets S) : ∃ ζ : Cosets S → G, ContMDiffAt 𝓘(ℝ, F) J ∞ ζ p ∧
    ∀ᶠ q in 𝓝 p, mk S (ζ q) = q := by
  have hp := mem_chart_source F p
  refine ⟨fun q => S.s (chartAt F p q) * rep S p, ?_, ?_⟩
  · have h1 : ContMDiffAt 𝓘(ℝ, F) 𝓘(ℝ, F) ∞ (chartAt F p) p :=
      contMDiffAt_of_mem_maximalAtlas (IsManifold.chart_mem_maximalAtlas p) hp
    have h2 : chartAt F p p ∈ S.B := (chartAt F p).map_source hp
    exact (ContMDiffAt.comp (f := chartAt F p) p (contMDiffAt_s h2) h1).mul contMDiffAt_const
  · filter_upwards [(chartAt F p).open_source.mem_nhds hp] with q hq
    exact (chartAt F p).left_inv hq

variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] {H' : Type*} [TopologicalSpace H']
  {I' : ModelWithCorners ℝ E' H'} {M : Type*} [TopologicalSpace M] [ChartedSpace H' M]

/-- A map from `H\G` is smooth when its pull-back to `G` is. -/
theorem contMDiff_of_mk {f : Cosets S → M} (hf : ContMDiff J I' ∞ fun g => f (mk S g)) :
    ContMDiff 𝓘(ℝ, F) I' ∞ f := by
  intro p
  obtain ⟨ζ, h1, h2⟩ := exists_section p
  refine (ContMDiffAt.comp p (hf (ζ p)) h1).congr_of_eventuallyEq ?_
  filter_upwards [h2] with q hq
  exact (congrArg f hq).symm

variable (S) in
/-- The right action of `G` on `H\G`. -/
def act (p : Cosets S) (g : G) : Cosets S :=
  Quotient.map' (· * g) (fun a b h => by
    rw [QuotientGroup.rightRel_apply] at h ⊢
    simpa [mul_assoc] using h) p

lemma act_mk (h g : G) : act S (mk S h) g = mk S (h * g) := rfl

lemma act_one (p : Cosets S) : act S p 1 = p := by
  obtain ⟨h, rfl⟩ := mk_surjective p
  rw [act_mk, mul_one]

lemma act_mul (p : Cosets S) (g h : G) : act S p (g * h) = act S (act S p g) h := by
  obtain ⟨k, rfl⟩ := mk_surjective p
  simp only [act_mk, mul_assoc]

lemma act_transitive (p : Cosets S) : ∃ h, act S (mk S 1) h = p := by
  obtain ⟨k, rfl⟩ := mk_surjective p
  exact ⟨k, by rw [act_mk, one_mul]⟩

lemma act_stabiliser (σ : G) : act S (mk S 1) σ = mk S 1 ↔ σ ∈ H := by
  rw [act_mk, one_mul, mk_eq, one_mul, H.inv_mem_iff]

/-- The right action of `G` on `H\G` is smooth. -/
theorem contMDiff_act :
    ContMDiff (𝓘(ℝ, F).prod J) 𝓘(ℝ, F) ∞ fun x : Cosets S × G => act S x.1 x.2 := by
  rintro ⟨p, g⟩
  obtain ⟨ζ, h1, h2⟩ := exists_section p
  have h3 : ContMDiffAt (𝓘(ℝ, F).prod J) J ∞ (fun x : Cosets S × G => ζ x.1 * x.2) (p, g) :=
    (ContMDiffAt.comp (p, g) (f := fun x : Cosets S × G => x.1) (g := ζ) h1 contMDiffAt_fst).mul
      contMDiffAt_snd
  refine (ContMDiffAt.comp (p, g) (contMDiff_mk _) h3).congr_of_eventuallyEq ?_
  filter_upwards [(continuous_fst.tendsto (p, g)).eventually h2] with x hx
  change act S x.1 x.2 = mk S (ζ x.1 * x.2)
  rw [← act_mk, hx]

end Manifold

end FothLeitner2003.QuotientManifold
