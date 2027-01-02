import MathlibExt.CoveringCompHomeomorph
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileDegree
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileLabels
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileOrientation
import QOU.Transcendental.MathlibExt.CompactConnected

/-!
# The relative cycle of an ideal triangulation of an oriented manifold

Let `M = Γ\Y` be an oriented 3-manifold with cusps and `f` an ideal triangulation of it, with a tetrahedron of degree `δ`.
For a compact connected subset `K` that contains the centre of this tetrahedron there is a relative cycle of `(M, M ∖ K)`
with two properties: its class is `δ` times the class that restricts to the orientation at each point of `K`, and its labels by
the cusps are homologous to the sum of the quadruples of cusps of the tetrahedra.

**Why.** Take a fine subdivision of the triangulation. At the centre its class is that of the tetrahedron, and one point of `K`
determines the class.

Archimedean step: T3 exists_relCyc_labels
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.OrbitChains MathlibExt.CuspChains MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.SmallSingularChains MathlibExt.LocalHomology
  MathlibExt.MayerVietorisChains MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.CycleClass
  MathlibExt.FundamentalClass MathlibExt.LimitSection MathlibExt.ClassOfHomeomorph MathlibExt.StraightDegree

theorem exists_relCyc_labels {R : Type} [CommRing R] {Γ S Y M : Type} [Group Γ] [MulAction Γ S] [TopologicalSpace Y]
    [MulAction Γ Y] [ContinuousConstSMul Γ Y] {B : S → Set Y} (h : CuspNbhds Γ B) [TopologicalSpace M] [T2Space M]
    [PreconnectedSpace M] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hE : Module.finrank ℝ E = 3) (hloc : ∀ x : M, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    (o : Orientation R M 2) {q : C(Y, M)} (hc : IsCoveringMap q) (hq : ∀ y y', q y = q y' ↔ ∃ γ : Γ, γ • y = y')
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) (f : GluedSimplices G ≃ₜ M) {i : Fin n} {δ : R} (hδ : HasDegree o f i δ)
    {s : Fin n → IdealSimplex → Y} (hsc : ∀ i, Continuous (s i)) (hqs : ∀ i x, q (s i x) = f (Quot.mk _ (i, x)))
    {c : Fin n → Fin 4 → S} (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s i x ∈ B (c i v))
    {k : Y → S} (hk : ∀ (γ : Γ) y, k (γ • y) = γ • k y) (hkB : ∀ c, ∀ y ∈ B c, k y = c)
    {l : C(Δ 3, M) → C(Δ 3, Y)} (hl : ∀ σ, q.comp (l σ) = σ) {K : Set M} (hK : IsCompact K) (hKc : IsPreconnected K)
    (hi : f (Quot.mk _ (i, centre)) ∈ K) {α : relHS R M Kᶜ 3}
    (hα : ∀ (x : M) (hx : x ∈ K), restrictHS R (singleton_subset_iff.2 hx) 3 α = o.μ x) :
    ∃ (u : SC (singular M) R 3) (hu : u ∈ relCyc (onSetCpx R (inS Kᶜ)) 2), relCls _ 2 ⟨u, hu⟩ = δ • α ∧
      labels R k l u - ∑ i, single (c i) 1 ∈ bd R Γ S 4 := by
  haveI : T2Space (GluedSimplices G) := f.symm.t2Space
  haveI : PreconnectedSpace (GluedSimplices G) :=
    ⟨by rw [← f.symm.surjective.range_eq]; exact isPreconnected_range f.symm.continuous⟩
  have hloc' : ∀ x : GluedSimplices G, ∃ U : Set (GluedSimplices G), IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E) := fun x => by
    obtain ⟨U, hU, hxU, ⟨g⟩⟩ := hloc (f x)
    exact ⟨f ⁻¹' U, hU.preimage f.continuous, hxU, ⟨(f.subtype fun _ => Iff.rfl).trans g⟩⟩
  let F : C(GluedSimplices G, M) := f
  let p : C(Y, GluedSimplices G) := (f.symm : C(M, GluedSimplices G)).comp q
  let l' : C(Δ 3, GluedSimplices G) → C(Δ 3, Y) := fun σ => l (F.comp σ)
  have hl' : ∀ σ, p.comp (l' σ) = σ := fun σ => ContinuousMap.ext fun t =>
    (congrArg f.symm (DFunLike.congr_fun (hl (F.comp σ)) t)).trans (f.symm_apply_apply _)
  obtain ⟨-, r₁, h1⟩ := labels_tileCycle R h hG (p := p) (f.symm.comp_isCoveringMap hc)
    (fun y y' => f.symm.injective.eq_iff.trans (hq y y')) hsc
    (fun i x => (congrArg f.symm (hqs i x)).trans (f.symm_apply_apply _)) hend hk hkB hl'
  obtain ⟨o', ho', hT⟩ := exists_orientation_tileCycle R hG i hloc'
  obtain ⟨r₂, h2⟩ := hT _ (f.isCompact_preimage.2 hK)
  have h3 := h1 _ (le_max_left r₁ r₂)
  obtain ⟨hu, h4⟩ := h2 _ (le_max_right r₁ r₂)
  set u := tileCycle R G (max r₁ r₂)
  have hw : (sing R F).g 3 u ∈ relCyc (onSetCpx R (inS Kᶜ)) 2 := sing_mem_relCyc F (fun _ hx => hx) hu
  refine ⟨_, hw, ?_, ?_⟩
  · -- the classes agree at the centre
    set x₀ : GluedSimplices G := Quot.mk _ (i, centre)
    have hux := relCyc_mono (compl_subset_compl.2 (singleton_subset_iff.2 hi : {x₀} ⊆ f ⁻¹' K)) hu
    have hbd : single (halfTile G i) (1 : R) ∈ relCyc (onSetCpx R (inS ({x₀}ᶜ : Set (GluedSimplices G)))) 2 :=
      (tileCycle_centre R G i).1
    let a : relCyc (onSetCpx R (inS ({x₀}ᶜ : Set (GluedSimplices G)))) 2 := ⟨u, hux⟩
    have h5 : relCls _ 2 (a - ⟨_, hbd⟩) = 0 := by rw [map_sub, h4 _ hi hux, ho' hbd, sub_self]
    obtain ⟨b, hb⟩ := (relCls_eq_zero_iff _ 2 _).1 h5
    obtain ⟨hd, hd'⟩ := hδ
    rw [← sub_eq_zero]
    refine MathlibExt.CompactConnected.restrict_injective hE hloc hK hKc hi ?_
    rw [map_sub, map_smul, restrict_relCls, hα _ hi, ← hd', sub_eq_zero]
    refine relCls_eq (b := (sing R F).g 4 b) ?_
    have hm : MapsTo F {x₀}ᶜ {f x₀}ᶜ := fun y hy h => hy (f.injective h)
    have h6 := carries_inS R F hm 3 hb
    rw [Submodule.mem_comap, map_sub, ← (sing R F).comm] at h6
    convert h6 using 2
    exact (map_sub ((sing R F).g 3) _ _).symm
  · have h7 : labels R k l ((sing R F).g 3 u) = labels R k l' u := by
      rw [labels_eq_mapDomain, labels_eq_mapDomain]
      exact mapDomain_comp.symm
    rw [h7]; exact h3

end QOU.HyperbolicVolume.TopologicalGluing

end
