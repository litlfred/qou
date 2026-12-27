import MathlibExt.ClassOfHomeomorph
import MathlibExt.CompactConnectedSuperset
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileLabels
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileOrientation
import QOU.Transcendental.MathlibExt.CompactConnected

/-!
# Two ideal triangulations have homologous cycles

Let `M = Γ\Y` be a connected 3-manifold with cusps, with two ideal triangulations: two spaces glued from ideal tetrahedra,
both covered by `Y` with the orbits of `Γ` as fibres. Outside a set that is compact modulo `Γ`, the space `Y` is a union of
disjoint neighbourhoods of cusps (`CuspNbhds`). Each tetrahedron of either triangulation has four cusps, the ends of a lift.
Then the sums of these quadruples of cusps, one for each triangulation, are homologous modulo `Γ`, up to a unit of the
coefficient ring. Over `ℤ` the unit is a sign, for the two orientations. The manifold need not be hyperbolic, and `Y` need not
be simply connected.

**Why.** Subdivide both triangulations and compare them on a compact connected set of `M`. Each generates the local homology at
every point, so they differ by a unit at one point, and then as relative classes. The labels of a relative cycle depend
only on its class.

Archimedean step: T3 exists_unit_homologous
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Set QOU.Core.IdealGluingCombinatorics MathlibExt.OrbitChains
  MathlibExt.CuspChains MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SingularAffine
  MathlibExt.SmallSingularChains MathlibExt.StraightDegree MathlibExt.LocalHomology MathlibExt.MayerVietorisChains
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.CycleClass MathlibExt.FundamentalClass
  MathlibExt.LimitSection MathlibExt.ClassOfHomeomorph

/-- **The cycles of two ideal triangulations are homologous, up to a unit.** -/
theorem exists_unit_homologous (R : Type) [CommRing R] {Γ S Y : Type} [Group Γ] [MulAction Γ S] [TopologicalSpace Y]
    [MulAction Γ Y] [ContinuousConstSMul Γ Y] {B : S → Set Y} (h : CuspNbhds Γ B)
    (hfree : ∀ (γ : Γ) (y : Y), γ • y = y → γ = 1) {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)]
    [ConnectedSpace (GluedSimplices G)] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hE : Module.finrank ℝ E = 3)
    (hloc : ∀ x : GluedSimplices G, ∃ U : Set (GluedSimplices G), IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    {p : C(Y, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {s : Fin n → IdealSimplex → Y} (hsc : ∀ i, Continuous (s i)) (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x))
    {c : Fin n → Fin 4 → S} (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s i x ∈ B (c i v))
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed)
    {p' : C(Y, GluedSimplices G')} (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ, γ • y = y')
    {s' : Fin n' → IdealSimplex → Y} (hsc' : ∀ i, Continuous (s' i)) (hps' : ∀ i x, p' (s' i x) = Quot.mk _ (i, x))
    {c' : Fin n' → Fin 4 → S} (hend' : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s' i x ∈ B (c' i v)) :
    ∃ ε : Rˣ, (∑ i, single (c i) 1 - (ε : R) • ∑ j, single (c' j) 1 : C R S 4) ∈ bd R Γ S 4 := by
  haveI : ProperSpace E := FiniteDimensional.proper ℝ E
  -- the two glued spaces are homeomorphic
  have fac : Function.FactorsThrough p p' := fun a b e => (hp a b).2 ((hp' a b).1 e)
  have fac' : Function.FactorsThrough p' p := fun a b e => (hp' a b).2 ((hp a b).1 e)
  obtain ⟨f, hf⟩ : ∃ f : C(GluedSimplices G', GluedSimplices G), ∀ y, f (p' y) = p y :=
    ⟨(hc'.isQuotientMap hs').lift p fac, fun y => DFunLike.congr_fun ((hc'.isQuotientMap hs').lift_comp p fac) y⟩
  obtain ⟨f', hf'⟩ : ∃ f' : C(GluedSimplices G, GluedSimplices G'), ∀ y, f' (p y) = p' y :=
    ⟨(hc.isQuotientMap hs).lift p' fac', fun y => DFunLike.congr_fun ((hc.isQuotientMap hs).lift_comp p' fac') y⟩
  let e : GluedSimplices G' ≃ₜ GluedSimplices G :=
    { toFun := f, invFun := f'
      left_inv := fun x => by obtain ⟨y, rfl⟩ := hs' x; rw [hf, hf']
      right_inv := fun x => by obtain ⟨y, rfl⟩ := hs x; rw [hf', hf]
      continuous_toFun := f.continuous, continuous_invFun := f'.continuous }
  have he : ∀ y, e (p' y) = p y := hf
  haveI : T2Space (GluedSimplices G') := e.symm.t2Space
  haveI : ConnectedSpace (GluedSimplices G') := e.symm.surjective.connectedSpace e.symm.continuous
  have hloc' : ∀ x : GluedSimplices G', ∃ U : Set (GluedSimplices G'), IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E) := fun x => by
    obtain ⟨U, hU, hxU, ⟨g⟩⟩ := hloc (e x)
    exact ⟨e ⁻¹' U, hU.preimage e.continuous, hxU, ⟨(e.subtype fun _ => Iff.rfl).trans g⟩⟩
  obtain ⟨m₀⟩ : Nonempty (GluedSimplices G) := inferInstance
  obtain ⟨y₀, rfl⟩ := hs m₀
  obtain ⟨⟨i, -⟩, -⟩ := Quot.exists_rep (p y₀)
  obtain ⟨⟨i', -⟩, -⟩ := Quot.exists_rep (p' y₀)
  haveI : Nonempty S := ⟨c i 0⟩
  obtain ⟨k, hk, hkB⟩ := h.exists_cuspMap hfree
  -- a compact connected set that contains the compact core
  obtain ⟨A, hA, hAt⟩ := h.thick
  obtain ⟨K, hAK, hK, hKc⟩ :=
    MathlibExt.CompactConnected.exists_isPreconnected_superset hloc ((hA.image p.continuous).insert (p y₀))
  have hcore : ∀ y, p y ∉ K → ∃ a, y ∈ B a := fun y hy => by
    by_contra hne
    push_neg at hne
    obtain ⟨γ, hγ⟩ := hAt y hne
    exact hy (hAK (mem_insert_of_mem _ ⟨γ • y, hγ, ((hp y _).2 ⟨γ, rfl⟩).symm⟩))
  have hK' : IsCompact (e ⁻¹' K) := e.isCompact_preimage.2 hK
  have hx : p y₀ ∈ K := hAK (mem_insert _ _)
  have hx' : p' y₀ ∈ e ⁻¹' K := by show e _ ∈ K; rwa [he]
  -- lifts
  choose l hl using fun σ : C(Δ 3, GluedSimplices G) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  choose l₄ hl₄ using fun σ : C(Δ 4, GluedSimplices G) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  let l' : C(Δ 3, GluedSimplices G') → C(Δ 3, Y) := fun σ => l ((e : C(GluedSimplices G', GluedSimplices G)).comp σ)
  have hl' : ∀ σ, p'.comp (l' σ) = σ := fun σ => ContinuousMap.ext fun t =>
    e.injective ((he _).trans (DFunLike.congr_fun (hl ((e : C(GluedSimplices G', GluedSimplices G)).comp σ)) t))
  obtain ⟨-, r₁, h1⟩ := labels_tileCycle R h hG hc hp hsc hps hend hk hkB hl
  obtain ⟨-, r₁', h1'⟩ := labels_tileCycle R h hG' hc' hp' hsc' hps' hend' hk hkB hl'
  -- the classes of the two triangulations
  obtain ⟨o, -, hδ⟩ := exists_orientation_tileCycle R hG i hloc
  obtain ⟨o', -, hδ'⟩ := exists_orientation_tileCycle R hG' i' hloc'
  obtain ⟨r₂, h2⟩ := hδ _ hK
  obtain ⟨r₂', h2'⟩ := hδ' _ hK'
  have h3 := h1 _ (le_max_left r₁ r₂)
  have h3' := h1' _ (le_max_left r₁' r₂')
  obtain ⟨hu, h4⟩ := h2 _ (le_max_right r₁ r₂)
  obtain ⟨hu', h4'⟩ := h2' _ (le_max_right r₁' r₂')
  set u := tileCycle R G (max r₁ r₂)
  set u' := tileCycle R G' (max r₁' r₂')
  have hux := relCyc_mono (compl_subset_compl.2 (singleton_subset_iff.2 hx)) hu
  have hux' := relCyc_mono (compl_subset_compl.2 (singleton_subset_iff.2 hx')) hu'
  have hgen : Submodule.span R {relCls _ 2 ⟨u, hux⟩} = ⊤ := by
    rw [h4 _ hx hux]; exact o.gen _
  have hgen' : Submodule.span R {relCls _ 2 ⟨u', hux'⟩} = ⊤ := by
    rw [h4' _ hx' hux']; exact o'.gen _
  rw [← he] at hx
  obtain ⟨U, hU, hxU, ⟨g⟩⟩ := hloc (e (p' y₀))
  obtain ⟨iso⟩ := manifold_local_top R hU hxU g (n := 2) hE
  have hgen₂ : ∀ (x : GluedSimplices G) (_ : p y₀ = x)
      (hux : u ∈ relCyc (onSetCpx R (inS ({x}ᶜ : Set (GluedSimplices G)))) 2),
      Submodule.span R {relCls _ 2 ⟨u, hux⟩} = ⊤ := by rintro _ rfl _; exact hgen
  have hux₂ := relCyc_mono (compl_subset_compl.2 (singleton_subset_iff.2 hx)) hu
  obtain ⟨a, ha⟩ := exists_unit_smul_relCls e iso hux₂ (hgen₂ _ (he _).symm hux₂) hux' hgen'
  have hw : (sing R (e : C(GluedSimplices G', GluedSimplices G))).g 3 u' ∈ relCyc (onSetCpx R (inS Kᶜ)) 2 :=
    sing_mem_relCyc _ (fun _ hx => hx) hu'
  have h5 : relCls _ 2 (⟨u, hu⟩ - (a : R) • ⟨_, hw⟩) = 0 := by
    refine MathlibExt.CompactConnected.restrict_injective hE hloc hK
      hKc hx ?_
    rw [map_sub, map_smul, map_sub, map_smul, restrict_relCls, restrict_relCls, sub_eq_zero]
    exact ha _
  obtain ⟨b, hb⟩ := (relCls_eq_zero_iff _ 2 _).1 h5
  have h6 := labels_sub_mem_bd (Γ := Γ) (R := R) (n := 2) hk (fun τ τ' ht => by
      obtain ⟨γ, hγ⟩ := (hp _ _).1 (DFunLike.congr_fun ht (vert 3 0))
      exact ⟨γ, fun t => (congrFun (hc.eq_of_comp_eq ((continuous_const_smul γ).comp τ.continuous) τ'.continuous
        (funext fun t => ((hp _ _).2 ⟨γ, rfl⟩).symm.trans (DFunLike.congr_fun ht t)) (vert 3 0) hγ) t).symm⟩)
    (K := K) (fun τ hτ => by
      have hlc : IsLocallyConstant (k ∘ τ) := (IsLocallyConstant.iff_exists_open _).2 fun t => by
        obtain ⟨a, ha⟩ := hcore _ (hτ t)
        exact ⟨τ ⁻¹' B a, (h.isOpen a).preimage τ.continuous, ha,
          fun t' ht' => (hkB a _ ht').trans (hkB a _ ha).symm⟩
      exact fun t t' => hlc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ t) (mem_univ t'))
    hl hl₄ (u := u) (u' := (a : R) • (sing R (e : C(GluedSimplices G', GluedSimplices G))).g 3 u') (b := b) hb
  have h7 : labels R k l ((sing R (e : C(GluedSimplices G', GluedSimplices G))).g 3 u') = labels R k l' u' := by
    rw [labels_eq_mapDomain, labels_eq_mapDomain]
    exact mapDomain_comp.symm
  rw [map_smul, h7] at h6
  refine ⟨a, ?_⟩
  have h8 : (∑ i, single (c i) 1 - (a : R) • ∑ j, single (c' j) 1 : C R S 4) =
      (labels R k l u - (a : R) • labels R k l' u') - (labels R k l u - ∑ i, single (c i) 1) +
        (a : R) • (labels R k l' u' - ∑ j, single (c' j) 1) := by
    rw [smul_sub]; abel
  rw [h8]
  exact Submodule.add_mem _ (Submodule.sub_mem _ h6 h3) (Submodule.smul_mem _ _ h3')

end QOU.HyperbolicVolume.TopologicalGluing

end
