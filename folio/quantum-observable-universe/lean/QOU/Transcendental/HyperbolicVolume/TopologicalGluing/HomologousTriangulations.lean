import MathlibExt.ClassOfHomeomorph
import QOU.Transcendental.HyperbolicVolume.Cusped.CompactBox
import QOU.Transcendental.HyperbolicVolume.Cusped.ExistsCuspMap
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileClass
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.TileLabels
import QOU.Transcendental.MathlibExt.CompactConnected
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Symmetry
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientChart

/-!
# Two ideal triangulations have homologous cycles

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, with two ideal triangulations: two spaces glued from ideal tetrahedra,
both covered by `H³` with the orbits of `Γ` as fibres. Each tetrahedron of either triangulation has four cusps, the ends of a
lift. Then the sums of these quadruples of cusps, one for each triangulation, are homologous modulo `Γ`, up to a unit of
the coefficient ring. Over `ℤ` the unit is a sign, for the two orientations.

**Why.** Subdivide both triangulations and compare them on a compact connected set of `M`. Each generates the local homology at
every point, so they differ by a unit at one point, and then as relative classes. The labels of a relative cycle depend
only on its class.

Archimedean step: T3 CuspSystem.exists_unit_homologous
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Finsupp Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics TopologicalGluing MathlibExt.OrbitChains
  MathlibExt.CuspChains MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SingularAffine
  MathlibExt.SmallSingularChains MathlibExt.StraightDegree MathlibExt.LocalHomology MathlibExt.MayerVietorisChains
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.CycleClass MathlibExt.FundamentalClass
  MathlibExt.LimitSection MathlibExt.ClassOfHomeomorph

/-- **The cycles of two ideal triangulations are homologous, up to a unit.** -/
theorem CuspSystem.exists_unit_homologous (R : Type) [CommRing R] {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)]
    {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {s : Fin n → IdealSimplex → H3} (hsc : ∀ i, Continuous (s i)) (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x))
    {c : Fin n → Fin 4 → S}
    (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < 0)
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed) [T2Space (GluedSimplices G')]
    {p' : C(H3, GluedSimplices G')} (hc' : IsCoveringMap p') (hs' : Function.Surjective p')
    (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ, γ • y = y')
    {s' : Fin n' → IdealSimplex → H3} (hsc' : ∀ i, Continuous (s' i)) (hps' : ∀ i x, p' (s' i x) = Quot.mk _ (i, x))
    {c' : Fin n' → Fin 4 → S}
    (hend' : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c' i v)) (s' i x) < 0) :
    ∃ ε : Rˣ, (∑ i, single (c i) 1 - (ε : R) • ∑ j, single (c' j) 1 : C R S 4) ∈ bd R Γ S 4 := by
  obtain ⟨⟨i, -⟩, -⟩ := Quot.exists_rep (p basePt)
  obtain ⟨⟨i', -⟩, -⟩ := Quot.exists_rep (p' basePt)
  haveI : Nonempty S := ⟨c i 0⟩
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  haveI : PreconnectedSpace (GluedSimplices G) :=
    ⟨by rw [← range_eq_univ.2 hs]; exact isPreconnected_range p.continuous⟩
  haveI : PreconnectedSpace (GluedSimplices G') :=
    ⟨by rw [← range_eq_univ.2 hs']; exact isPreconnected_range p'.continuous⟩
  have hq : Hyperbolic.geom.Quot H3.vol p :=
    { cov := hc, surj := hs
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨Hyperbolic.act (φ γ), Hyperbolic.sym (φ γ),
          fun z => (congrArg p (h.act γ z)).trans ((hp z _).2 ⟨γ, rfl⟩).symm, (h.act γ y).trans hγ⟩ }
  have hq' : Hyperbolic.geom.Quot H3.vol p' :=
    { cov := hc', surj := hs'
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp' y y').1 he
        exact ⟨Hyperbolic.act (φ γ), Hyperbolic.sym (φ γ),
          fun z => (congrArg p' (h.act γ z)).trans ((hp' z _).2 ⟨γ, rfl⟩).symm, (h.act γ y).trans hγ⟩ }
  obtain ⟨o, -, -⟩ := hq.cover.exists_orientation (k := R) Hyperbolic.full
  obtain ⟨o', -, -⟩ := hq'.cover.exists_orientation (k := R) Hyperbolic.full
  have hloc := Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs
  have hloc' := Hyperbolic.full.exists_chart_quot hc'.isLocalHomeomorph hs'
  obtain ⟨k, hk, hkB⟩ := h.exists_cuspMap hfree hc hp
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
  -- a compact connected set that contains the compact core
  obtain ⟨A, hA, hAt⟩ := h.thick
  obtain ⟨A', hAA, hA', hA'c⟩ := exists_isPreconnected_superset (hA.insert basePt)
  have hcore : ∀ y, p y ∉ p '' A' → ∃ a, horo (cuspVec pt κ a) y < 0 := fun y hy => by
    by_contra hne
    push_neg at hne
    obtain ⟨γ, hγ⟩ := hAt y hne
    exact hy ⟨γ • y, hAA (mem_insert_of_mem _ hγ), ((hp y _).2 ⟨γ, rfl⟩).symm⟩
  have hK : IsCompact (p '' A') := hA'.image p.continuous
  have hx : p basePt ∈ p '' A' := ⟨_, hAA (mem_insert _ _), rfl⟩
  have hx' : p' basePt ∈ p' '' A' := ⟨_, hAA (mem_insert _ _), rfl⟩
  -- lifts
  choose l hl using fun σ : C(Δ 3, GluedSimplices G) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  choose l₄ hl₄ using fun σ : C(Δ 4, GluedSimplices G) => MathlibExt.LinearSimplices.exists_lift hc hs σ
  let l' : C(Δ 3, GluedSimplices G') → C(Δ 3, H3) := fun σ => l ((e : C(GluedSimplices G', GluedSimplices G)).comp σ)
  have hl' : ∀ σ, p'.comp (l' σ) = σ := fun σ => ContinuousMap.ext fun t =>
    e.injective ((he _).trans (DFunLike.congr_fun (hl ((e : C(GluedSimplices G', GluedSimplices G)).comp σ)) t))
  obtain ⟨-, r₁, h1⟩ := labels_tileCycle R h hG hc hs hp hsc hps hend hk hkB hl
  obtain ⟨-, r₁', h1'⟩ := labels_tileCycle R h hG' hc' hs' hp' hsc' hps' hend' hk hkB hl'
  -- the classes of the two triangulations
  obtain ⟨δ, -, hδ⟩ := exists_unit_class R hG i (E := EuclideanSpace ℝ (Fin 3)) (by simp) hloc o
  obtain ⟨δ', -, hδ'⟩ := exists_unit_class R hG' i' (E := EuclideanSpace ℝ (Fin 3)) (by simp) hloc' o'
  obtain ⟨r₂, h2⟩ := hδ _ hK
  obtain ⟨r₂', h2'⟩ := hδ' _ (hA'.image p'.continuous)
  have h3 := h1 _ (le_max_left r₁ r₂)
  have h3' := h1' _ (le_max_left r₁' r₂')
  obtain ⟨hu, h4⟩ := h2 _ (le_max_right r₁ r₂)
  obtain ⟨hu', h4'⟩ := h2' _ (le_max_right r₁' r₂')
  set u := tileCycle R G (max r₁ r₂)
  set u' := tileCycle R G' (max r₁' r₂')
  have hux := relCyc_mono (compl_subset_compl.2 (singleton_subset_iff.2 hx)) hu
  have hux' := relCyc_mono (compl_subset_compl.2 (singleton_subset_iff.2 hx')) hu'
  have hgen : Submodule.span R {relCls _ 2 ⟨u, hux⟩} = ⊤ := by
    rw [h4 _ hx hux, Submodule.span_singleton_smul_eq δ.isUnit]; exact o.gen _
  have hgen' : Submodule.span R {relCls _ 2 ⟨u', hux'⟩} = ⊤ := by
    rw [h4' _ hx' hux', Submodule.span_singleton_smul_eq δ'.isUnit]; exact o'.gen _
  rw [← he] at hx
  obtain ⟨U, hU, hxU, ⟨g⟩⟩ := hloc (e (p' basePt))
  obtain ⟨iso⟩ := manifold_local_top R hU hxU g (n := 2) (by simp)
  have hgen₂ : ∀ (x : GluedSimplices G) (_ : p basePt = x)
      (hux : u ∈ relCyc (onSetCpx R (inS ({x}ᶜ : Set (GluedSimplices G)))) 2),
      Submodule.span R {relCls _ 2 ⟨u, hux⟩} = ⊤ := by rintro _ rfl _; exact hgen
  have hux₂ := relCyc_mono (compl_subset_compl.2 (singleton_subset_iff.2 hx)) hu
  obtain ⟨a, ha⟩ := exists_unit_smul_relCls e iso hux₂ (hgen₂ _ (he _).symm hux₂) hux' hgen'
  have hw : (sing R (e : C(GluedSimplices G', GluedSimplices G))).g 3 u' ∈ relCyc (onSetCpx R (inS (p '' A')ᶜ)) 2 :=
    sing_mem_relCyc _ (fun x hx => by
      obtain ⟨y, rfl⟩ := hs' x
      rintro ⟨y', hy', e'⟩
      exact hx ⟨y', hy', e.injective ((he y').trans e')⟩) hu'
  have h5 : relCls _ 2 (⟨u, hu⟩ - (a : R) • ⟨_, hw⟩) = 0 := by
    refine MathlibExt.CompactConnected.restrict_injective (E := EuclideanSpace ℝ (Fin 3)) (by simp) hloc hK
      (hA'c.image _ p.continuous.continuousOn) hx ?_
    rw [map_sub, map_smul, map_sub, map_smul, restrict_relCls, restrict_relCls, sub_eq_zero]
    exact ha _
  obtain ⟨b, hb⟩ := (relCls_eq_zero_iff _ 2 _).1 h5
  have h6 := labels_sub_mem_bd (Γ := Γ) (R := R) (n := 2) hk (fun τ τ' ht => by
      obtain ⟨γ, hγ⟩ := (hp _ _).1 (DFunLike.congr_fun ht (vert 3 0))
      exact ⟨γ, fun t => (congrFun (hc.eq_of_comp_eq ((isometry_smul H3 γ).continuous.comp τ.continuous) τ'.continuous
        (funext fun t => ((hp _ _).2 ⟨γ, rfl⟩).symm.trans (DFunLike.congr_fun ht t)) (vert 3 0) hγ) t).symm⟩)
    (K := p '' A') (fun τ hτ => by
      have hlc : IsLocallyConstant (k ∘ τ) := (IsLocallyConstant.iff_exists_open _).2 fun t => by
        obtain ⟨a, ha⟩ := hcore _ (hτ t)
        have hcont : Continuous (horo (cuspVec pt κ a)) :=
          (LipschitzWith.of_le_add fun y y' => h.toHoro.1.lip a y y').continuous
        exact ⟨{t | horo (cuspVec pt κ a) (τ t) < 0}, isOpen_lt (hcont.comp τ.continuous) continuous_const, ha,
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

end QOU.HyperbolicVolume

end
