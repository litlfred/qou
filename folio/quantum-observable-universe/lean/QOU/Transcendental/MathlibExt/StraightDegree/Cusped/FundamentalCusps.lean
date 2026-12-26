/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.FundamentalCompact

/-!
# The ideal volume of the relative fundamental class is the volume of the manifold

Let `M` be a quotient `Γ\Y` of a geometry, exhausted by compact sets `K 0 ⊆ K 1 ⊆ …`, where the complement of
`K r` is covered by horoballs that shrink with `r`. Let `u` be a real chain of `M` with boundary off `K 0`, that
restricts to the orientation at each point of `K 0`: a relative fundamental cycle of `M` modulo its cusp
neighbourhoods. Replace each simplex of `u` by the simplex on the cusps of the vertices of a lift. The signed
volumes of these ideal simplices sum to the volume of `M`, and this volume is finite
(`Geom.Quot.sum_vol_cusps`).

**Why.** Over each `K r` the sum is the volume of `K r` (`Geom.Quot.sum_vol_cusps_compact`). Now let `r → ∞`.

Archimedean step: T3 Geom.Quot.sum_vol_cusps
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.SingularAffine MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.RelativeChains MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.CycleClass MathlibExt.FundamentalClass MathlibExt.OrbitChains MathlibExt.CuspChains
  MathlibExt.Smearing

/-- **The ideal volume of a relative fundamental cycle is the volume of the manifold.** -/
theorem Geom.Quot.sum_vol_cusps {n : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : Geom (n + 1) V Y} [MeasurableSpace Y]
    [BorelSpace Y] {ν : Measure Y} {M : Type} [TopologicalSpace M] [T2Space M] [MeasurableSpace M]
    [BorelSpace M] {p : C(Y, M)} {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ Y]
    (h : g.Quot ν p) (hg : g.Full) (hν : g.NullPlanes ν) (hf : g.FinHull ν) {μ : Measure M}
    (hμ : Descends p ν μ) (J : g.Ideal ν Γ S) {o : Orientation ℝ M n}
    (ho : ∀ (y : M) (τ : C(Δ (n + 1), Y)) (x : Y) (H : g.Marks p y τ x), o.μ y = H.cls)
    {H : ℕ → Cusps Γ S Y} {κ : Y → S} (hκ : ∀ r, (H r).κ = κ) {K : ℕ → Set M} {st : Straight Γ Y}
    (Q : ∀ r, (H r).Quot st p (K r) (H r).B) (P : ∀ r, Paths Γ (H r).B) (hK : ∀ r, IsCompact (K r))
    (hmono : Monotone K) (hcov : ⋃ r, K r = univ)
    (hsep : ∀ r c, ∀ y ∈ K r, y ∉ closure (p '' (H (r + 1)).B c))
    (hconv : ∀ r c, g.Conv ((H r).B c))
    (hhull : ∀ r c (w : Fin (n + 2) → Y ⊕ S), (∀ i, w i ∈ Sum.inl '' (H r).B c ∪ {Sum.inr c}) →
      ∀ y, g.L y ∈ cone (K := ℝ) (Sum.elim g.L J.b ∘ w) → y ∈ (H r).B c)
    {l : C(Δ (n + 1), M) → C(Δ (n + 1), Y)} (hl : ∀ σ, p.comp (l σ) = σ)
    {u : SC (singular M) ℝ (n + 1)} (hu : u ∈ relCyc (onSetCpx ℝ (inS (K 0)ᶜ)) n)
    (hcl : ∀ (x : M) (hx : x ∈ K 0), restrictHS ℝ (singleton_subset_iff.2 hx) (n + 1)
      (relCls _ n ⟨u, hu⟩) = o.μ x) :
    (u.sum fun σ a => a * J.vol univ (Sum.inr ∘ κ ∘ vts (l σ))) = (μ univ).toReal ∧ μ univ ≠ ⊤ := by
  obtain ⟨hint, -⟩ := J.vol_cocycle hν
  choose l' hl' using fun (n : ℕ) (σ : C(Δ n, M)) => LinearSimplices.exists_lift h.cov h.surj σ
  obtain ⟨L, hL, rfl⟩ : ∃ L : ∀ n, C(Δ n, M) → C(Δ n, Y), (∀ n σ, p.comp (L n σ) = σ) ∧ L (n + 1) = l := by
    refine ⟨Function.update l' (n + 1) l, fun k σ => ?_, Function.update_self _ _ _⟩
    by_cases h : k = n + 1
    · subst h; rw [Function.update_self]; exact hl σ
    · rw [Function.update_of_ne h]; exact hl' k σ
  let Φ : Set M → C ℝ S (n + 2) →ₗ[ℝ] ℝ := fun A =>
    linearCombination ℝ fun s : Fin (n + 2) → S => J.vol (p ⁻¹' A) (Sum.inr ∘ s)
  let ζ : C ℝ S (n + 2) := OrbitChains.push ℝ κ (n + 2) (lvts ℝ (L (n + 1)) u)
  have key : ∀ r, Φ (K r) ζ = (μ (K r)).toReal ∧ μ (K r) ≠ ⊤ := fun r =>
    h.sum_vol_cusps_compact hg hν hf hμ J ho (hκ 0) (hκ (r + 1)) (Q 0) (Q (r + 1)) (P 0) (P (r + 1))
      (hK 0) (hK r) (hK (r + 1)) (hmono (Nat.zero_le _)) (hmono (Nat.le_succ r)) (hsep r)
      (hconv (r + 1)) (hhull (r + 1)) hL hu hcl
  -- the limit
  have hsm : ∀ r, MeasurableSet (p ⁻¹' K r) := fun r =>
    p.continuous.measurable (hK r).isClosed.measurableSet
  have hu1 : ⋃ r, p ⁻¹' K r = univ := by rw [← preimage_iUnion, hcov, preimage_univ]
  have hlim : Tendsto (fun r => Φ (K r) ζ) atTop (𝓝 (Φ univ ζ)) := by
    simp only [Φ, linearCombination_apply, Finsupp.sum]
    refine tendsto_finset_sum _ fun s _ => Tendsto.const_smul ?_ _
    have := tendsto_setIntegral_of_monotone (μ := ν) hsm (fun a b hab => preimage_mono (hmono hab))
      (f := fun y => (J.dg (Sum.inr ∘ s) y : ℝ)) (hint _).integrableOn
    rw [hu1] at this
    exact this
  have hlim' : Tendsto (fun r => μ (K r)) atTop (𝓝 (μ univ)) := by
    rw [← hcov]; exact tendsto_measure_iUnion_atTop hmono
  have hfin : μ univ ≠ ⊤ := by
    obtain ⟨C, hC⟩ := hlim.bddAbove_range
    refine ne_top_of_le_ne_top (ENNReal.ofReal_ne_top (r := C)) (le_of_tendsto' hlim' fun r => ?_)
    rw [← ENNReal.ofReal_toReal (key r).2, ← (key r).1]
    exact ENNReal.ofReal_le_ofReal (hC ⟨r, rfl⟩)
  refine ⟨?_, hfin⟩
  have h1 : Φ univ ζ = (μ univ).toReal := tendsto_nhds_unique hlim
    (((ENNReal.tendsto_toReal hfin).comp hlim').congr fun r => ((key r).1).symm)
  rw [← h1]
  suffices e : ∀ u : SC (singular M) ℝ (n + 1),
      (u.sum fun σ a => a * J.vol univ (Sum.inr ∘ κ ∘ vts (L (n + 1) σ))) =
        Φ univ (OrbitChains.push ℝ κ (n + 2) (lvts ℝ (L (n + 1)) u)) from e u
  intro u
  conv_rhs => rw [← Finsupp.sum_single u, Finsupp.sum, map_sum, map_sum, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [lvts, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, OrbitChains.push_single,
    Finsupp.linearCombination_single, smul_eq_mul, preimage_univ]

end MathlibExt.StraightDegree
