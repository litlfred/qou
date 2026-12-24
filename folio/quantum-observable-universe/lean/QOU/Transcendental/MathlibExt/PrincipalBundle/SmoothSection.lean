import Mathlib.Geometry.Manifold.Diffeomorph
import QOU.Transcendental.MathlibExt.PrincipalBundle.Smoothing
import QOU.Transcendental.MathlibExt.PrincipalBundle.SphereGroup

/-!
# Smooth principal bundles

`IsSmoothPrincipalBundle IM IP I n π`: `π : P → M` is a principal bundle of class `C^n` whose group
is the Lie group `G`.

* `exists_smooth_section`: over a σ-compact Hausdorff finite-dimensional manifold, a `C^n` principal
  bundle with a continuous global section has a `C^n` global section. The group is any Lie group
  without boundary, also of infinite dimension;
* `exists_diffeomorph`: a `C^n` section `s` gives the `C^n` trivialisation `(x, g) ↦ g • s x`;
* `smooth_trivial_of_group_sphere`: if `M` is homeomorphic to `ℙ¹(ℂ)` and `G` is homeomorphic to the
  unit sphere of a real vector space of dimension greater than `2`, then every `C^n` principal
  `G`-bundle over `M` is trivial, by a `C^n` diffeomorphism.

Archimedean step: T3 exists_smooth_section
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Filter Manifold
open scoped ContDiff

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G] [Group G]
  [MulAction G P] {n : ℕ∞}

variable (IM IP I n) in
/-- `π : P → M` is a principal bundle of class `C^n` for the Lie group `G`. -/
structure IsSmoothPrincipalBundle (π : P → M) : Prop where
  /-- The projection is `C^n`. -/
  contMDiff_proj : ContMDiff IP IM n π
  /-- The action is `C^n`. -/
  contMDiff_smul : ContMDiff (I.prod IP) IP n fun z : G × P => z.1 • z.2
  /-- The action preserves the fibres. -/
  proj_smul : ∀ (g : G) (p : P), π (g • p) = π p
  /-- The action is free. -/
  free : ∀ (g : G) (p : P), g • p = p → g = 1
  /-- Near each point there is a `C^n` section `σ`, and the group element that carries `σ (π p)` to
  `p` is a `C^n` function of `p`. -/
  local_triv : ∀ x : M, ∃ U, IsOpen U ∧ x ∈ U ∧ ∃ (σ : M → P) (κ : P → G),
    ContMDiffOn IM IP n σ U ∧ (∀ y ∈ U, π (σ y) = y) ∧ ContMDiffOn IP I n κ (π ⁻¹' U) ∧
      ∀ p ∈ π ⁻¹' U, κ p • σ (π p) = p

namespace IsSmoothPrincipalBundle

variable {π : P → M} (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π)
include hπ

theorem smul_cancel {a b : G} {p : P} (h : a • p = b • p) : a = b := by
  have h1 := hπ.free (b⁻¹ * a) p (by rw [mul_smul, h, inv_smul_smul])
  exact (inv_mul_eq_one.1 h1).symm

theorem coord_smul {U : Set M} {σ : M → P} {κ : P → G} (hκ : ∀ p ∈ π ⁻¹' U, κ p • σ (π p) = p)
    {p : P} (hp : π p ∈ U) (g : G) : κ (g • p) = g * κ p := by
  refine hπ.smul_cancel (p := σ (π p)) ?_
  have h := hκ (g • p) (by simpa [hπ.proj_smul] using hp)
  rw [hπ.proj_smul] at h
  rw [h, mul_smul, hκ p hp]

/-- A smooth principal bundle is a principal bundle. -/
theorem isPrincipalBundle [LieGroup I n G] : IsPrincipalBundle G π where
  continuous_proj := hπ.contMDiff_proj.continuous
  proj_smul := hπ.proj_smul
  free := hπ.free
  translation := by
    haveI : IsTopologicalGroup G := topologicalGroup_of_lieGroup I n
    have ex : ∀ z : P × P, ∃ g : G, π z.1 = π z.2 → g • z.1 = z.2 := fun z => by
      by_cases h : π z.1 = π z.2
      · obtain ⟨U, -, hx, σ, κ, -, -, -, hκ⟩ := hπ.local_triv (π z.2)
        refine ⟨κ z.2 * (κ z.1)⁻¹, fun _ => ?_⟩
        have h1 : κ z.1 • σ (π z.1) = z.1 := hκ z.1 (by rw [mem_preimage, h]; exact hx)
        rw [mul_smul, ← eq_inv_smul_iff.2 h1, h]
        exact hκ z.2 hx
      · exact ⟨1, fun h' => absurd h' h⟩
    choose τ hτ using ex
    refine ⟨τ, fun z hz => ?_, hτ⟩
    obtain ⟨U, hU, hx, σ, κ, -, -, sκ, hκ⟩ := hπ.local_triv (π z.2)
    have hUo : IsOpen (π ⁻¹' U) := hU.preimage hπ.contMDiff_proj.continuous
    have h1 : π z.1 ∈ U := by rw [show π z.1 = π z.2 from hz]; exact hx
    have c1 : ContinuousAt (fun z : P × P => κ z.1) z :=
      (sκ.continuousOn.continuousAt (hUo.mem_nhds h1)).comp continuousAt_fst
    have c2 : ContinuousAt (fun z : P × P => κ z.2) z :=
      (sκ.continuousOn.continuousAt (hUo.mem_nhds hx)).comp continuousAt_snd
    refine (c2.mul c1.inv).continuousWithinAt.congr_of_eventuallyEq ?_ ?_
    · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
        ((hUo.preimage continuous_fst).mem_nhds h1)] with w hw hw1
      have := hπ.coord_smul hκ hw1 (τ w)
      rw [hτ w hw] at this
      rw [this, mul_inv_cancel_right]
    · have := hπ.coord_smul hκ h1 (τ z)
      rw [hτ z hz] at this
      rw [this, mul_inv_cancel_right]
  local_section := fun x => by
    obtain ⟨U, hU, hx, σ, κ, sσ, hσ, -, -⟩ := hπ.local_triv x
    exact ⟨U, hU.mem_nhds hx, σ, sσ.continuousOn, hσ⟩

/-- **A smooth principal bundle with a continuous section has a smooth one.** -/
theorem exists_smooth_section [FiniteDimensional ℝ EM] [IsManifold IM ∞ M] [T2Space M]
    [SigmaCompactSpace M] [I.Boundaryless] [LieGroup I n G] {s : M → P} (hs : Continuous s)
    (hs' : ∀ x, π (s x) = x) : ∃ s' : M → P, ContMDiff IM IP n s' ∧ ∀ x, π (s' x) = x := by
  have hS : LieSmoothing.Twisted IM I n
      fun (g : M → G) x => ContMDiffAt IM IP n (fun y => g y • s y) x := by
    intro x₀
    obtain ⟨U, hU, hx, σ, κ, sσ, -, sκ, hκ⟩ := hπ.local_triv x₀
    refine ⟨U, hU, hx, fun y => κ (s y), sκ.continuousOn.comp hs.continuousOn
      fun y hy => by rwa [mem_preimage, hs'], fun g x hxU => ⟨fun h => ?_, fun h => ?_⟩⟩
    · have h1 : π (g x • s x) ∈ U := by rwa [hπ.proj_smul, hs']
      refine (ContMDiffAt.comp x (sκ.contMDiffAt
        ((hU.preimage hπ.contMDiff_proj.continuous).mem_nhds h1)) h).congr_of_eventuallyEq ?_
      filter_upwards [hU.mem_nhds hxU] with y hy
      exact (hπ.coord_smul hκ (by rwa [hs']) (g y)).symm
    · refine (ContMDiffAt.comp x (hπ.contMDiff_smul.contMDiffAt)
        (h.prodMk (sσ.contMDiffAt (hU.mem_nhds hxU)))).congr_of_eventuallyEq ?_
      filter_upwards [hU.mem_nhds hxU] with y hy
      have := hκ (s y) (by rwa [mem_preimage, hs'])
      rw [hs'] at this
      simp only [Function.comp_apply, mul_smul, this]
  obtain ⟨g, -, hg⟩ := LieSmoothing.exists_twisted (topologicalGroup_of_lieGroup I n) hS
  exact ⟨fun y => g y • s y, hg, fun x => by rw [hπ.proj_smul, hs']⟩

/-- **A smooth section trivialises the bundle smoothly.** -/
theorem exists_diffeomorph [LieGroup I n G] {s : M → P} (hs : ContMDiff IM IP n s)
    (hs' : ∀ x, π (s x) = x) :
    ∃ Φ : (M × G) ≃ₘ^n⟮IM.prod I, IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 := by
  have ex : ∀ p : P, ∃ g : G, g • s (π p) = p := fun p => by
    obtain ⟨τ, -, hτ⟩ := hπ.isPrincipalBundle.translation
    exact ⟨_, hτ (s (π p), p) (hs' _)⟩
  choose t ht using ex
  have ht' : ∀ x g, t (g • s x) = g := fun x g => by
    have := ht (g • s x)
    rw [hπ.proj_smul, hs'] at this
    exact hπ.smul_cancel this
  have st : ContMDiff IP I n t := fun p => by
    obtain ⟨U, hU, hx, σ, κ, -, -, sκ, hκ⟩ := hπ.local_triv (π p)
    have hUo : IsOpen (π ⁻¹' U) := hU.preimage hπ.contMDiff_proj.continuous
    have h1 : s (π p) ∈ π ⁻¹' U := by rwa [mem_preimage, hs']
    have a : ContMDiffAt IP I n κ p := sκ.contMDiffAt (hUo.mem_nhds hx)
    have b : ContMDiffAt IP I n (fun q => κ (s (π q))) p :=
      ContMDiffAt.comp p (sκ.contMDiffAt (hUo.mem_nhds h1)) (hs.comp hπ.contMDiff_proj).contMDiffAt
    refine (a.mul b.inv).congr_of_eventuallyEq ?_
    filter_upwards [hUo.mem_nhds hx] with q hq
    have := hπ.coord_smul hκ (p := s (π q)) (by rwa [hs']) (t q)
    rw [ht] at this
    simp only [Pi.mul_apply, this, mul_inv_cancel_right]
  refine ⟨⟨⟨fun z => z.2 • s z.1, fun p => (π p, t p), fun z => ?_, ht⟩, ?_, ?_⟩,
    fun _ _ => rfl, fun z => ?_⟩
  · exact Prod.ext (by simp [hπ.proj_smul, hs']) (ht' _ _)
  · exact hπ.contMDiff_smul.comp (contMDiff_snd.prodMk (hs.comp contMDiff_fst))
  · exact hπ.contMDiff_proj.prodMk st
  · change π (z.2 • s z.1) = z.1
    rw [hπ.proj_smul, hs']

/-- **A smooth principal bundle over the 2-sphere whose group is a sphere of dimension at least `2`
is smoothly trivial.** -/
theorem smooth_trivial_of_group_sphere [FiniteDimensional ℝ EM] [IsManifold IM ∞ M]
    [I.Boundaryless] [LieGroup I n G] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] (hF : 2 < Module.finrank ℝ F) (h : G ≃ₜ Metric.sphere (0 : F) 1)
    (e : M ≃ₜ OnePoint ℂ) :
    ∃ s : M → P, ContMDiff IM IP n s ∧ (∀ x, π (s x) = x) ∧
      ∃ Φ : (M × G) ≃ₘ^n⟮IM.prod I, IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 := by
  haveI : IsTopologicalGroup G := topologicalGroup_of_lieGroup I n
  haveI : T2Space M := e.symm.t2Space
  haveI : CompactSpace M := e.symm.compactSpace
  haveI : ContinuousSMul G P := ⟨hπ.contMDiff_smul.continuous⟩
  have hb := hπ.isPrincipalBundle
  have he : IsPrincipalBundle G (e ∘ π) :=
    { continuous_proj := e.continuous.comp hb.continuous_proj
      proj_smul := fun g p => congrArg e (hb.proj_smul g p)
      free := hb.free
      translation := by
        obtain ⟨τ, cτ, hτ⟩ := hb.translation
        exact ⟨τ, cτ.mono fun z hz => e.injective hz, fun z hz => hτ z (e.injective hz)⟩
      local_section := fun x => by
        obtain ⟨U, hU, σ, cσ, hσ⟩ := hb.local_section (e.symm x)
        refine ⟨e.symm ⁻¹' U, e.symm.continuous.continuousAt.preimage_mem_nhds hU, σ ∘ e.symm,
          cσ.comp e.symm.continuous.continuousOn fun _ hy => hy, fun y hy => ?_⟩
        simp [hσ _ hy] }
  obtain ⟨s, cs, hs, -⟩ := trivial_of_group_sphere hF h he
  obtain ⟨s', ss', hs'⟩ := hπ.exists_smooth_section (cs.comp e.continuous)
    fun x => e.injective (hs (e x))
  exact ⟨s', ss', hs', hπ.exists_diffeomorph ss' hs'⟩

end IsSmoothPrincipalBundle

/-- **`prop:principal-bundle-smooth-section`.** Let `π : P → M` be a principal bundle of class `C^n`
over a smooth σ-compact Hausdorff finite-dimensional manifold, for a Lie group `G` without boundary.

1. If `π` has a continuous global section, it has a `C^n` global section.
2. A `C^n` global section `s` gives a `C^n` diffeomorphism `(x, g) ↦ g • s x` over `M`. -/
theorem smooth_section_and_trivialisation [FiniteDimensional ℝ EM] [IsManifold IM ∞ M] [T2Space M]
    [SigmaCompactSpace M] [I.Boundaryless] [LieGroup I n G] {π : P → M}
    (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π) :
    ((∃ s : M → P, Continuous s ∧ ∀ x, π (s x) = x) →
      ∃ s : M → P, ContMDiff IM IP n s ∧ ∀ x, π (s x) = x) ∧
    ∀ s : M → P, ContMDiff IM IP n s → (∀ x, π (s x) = x) →
      ∃ Φ : (M × G) ≃ₘ^n⟮IM.prod I, IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 :=
  ⟨fun ⟨_, hs, hs'⟩ => hπ.exists_smooth_section hs hs', fun _ hs hs' => hπ.exists_diffeomorph hs hs'⟩

end PrincipalBundle
