/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.VolumeCusps
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.CountCompact
import QOU.Transcendental.MathlibExt.CompactExtends
import QOU.Transcendental.MathlibExt.CompactGood
import MathlibExt.CuspChains.StraightPrism
import MathlibExt.CuspChains.Proportional
import MathlibExt.StraightDegree.MarkedFundamental

/-!
# The ideal volume of a relative fundamental cycle over a compact part

Let `M` be a quotient `Γ\Y` of a geometry, and `K₀ ⊆ K ⊆ K₁` compact subsets of `M`, where the complements of
`K₀` and `K₁` are covered by horoballs, and those of `K₁` stay away from `K`. Let `u` be a real chain of `M` with
boundary off `K₀` that restricts to the orientation at each point of `K₀`. Replace each simplex of `u` by the
simplex on the cusps of the vertices of a lift. The signed volumes over `K` of these ideal simplices sum to the
volume of `K` (`Geom.Quot.sum_vol_cusps_compact`).

**Why.** The sum over the ideal simplices depends only on the class of `u` modulo the horoballs. So it can be
computed with a relative fundamental cycle modulo the smaller horoballs of `K₁`. For this cycle moving the
vertices to the cusps does not change the volume over `K` (`Geom.Ideal.vol_push`), and the volume of the straight
simplices over `K` is the volume of `K` (`Geom.Quot.count_compact`).

Archimedean step: T3 Geom.Quot.sum_vol_cusps_compact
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

/-- **The ideal volume of a relative fundamental cycle over a compact set `K`** is the volume of `K`. -/
theorem Geom.Quot.sum_vol_cusps_compact {n : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : Geom (n + 1) V Y} [MeasurableSpace Y]
    [BorelSpace Y] {ν : Measure Y} {M : Type} [TopologicalSpace M] [T2Space M] [MeasurableSpace M]
    [BorelSpace M] {p : C(Y, M)} {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ Y]
    (h : g.Quot ν p) (hg : g.Full) (hν : g.NullPlanes ν) (hf : g.FinHull ν) {μ : Measure M}
    (hμ : Descends p ν μ) (J : g.Ideal ν Γ S) {o : Orientation ℝ M n}
    (ho : ∀ (y : M) (τ : C(Δ (n + 1), Y)) (x : Y) (H : g.Marks p y τ x), o.μ y = H.cls)
    {H₀ H₁ : Cusps Γ S Y} {κ : Y → S} (hκ₀ : H₀.κ = κ) (hκ₁ : H₁.κ = κ) {K₀ K K₁ : Set M}
    {st : Straight Γ Y} (Q₀ : H₀.Quot st p K₀ H₀.B) (Q₁ : H₁.Quot st p K₁ H₁.B) (P₀ : Paths Γ H₀.B)
    (P₁ : Paths Γ H₁.B) (hK₀ : IsCompact K₀) (hK : IsCompact K) (hK₁ : IsCompact K₁)
    (h01 : K₀ ⊆ K₁) (h12 : K ⊆ K₁) (hsep : ∀ c, ∀ y ∈ K, y ∉ closure (p '' H₁.B c))
    (hconv : ∀ c, g.Conv (H₁.B c))
    (hhull : ∀ c (w : Fin (n + 2) → Y ⊕ S), (∀ i, w i ∈ Sum.inl '' H₁.B c ∪ {Sum.inr c}) →
      ∀ y, g.L y ∈ cone (K := ℝ) (Sum.elim g.L J.b ∘ w) → y ∈ H₁.B c)
    {L : ∀ n, C(Δ n, M) → C(Δ n, Y)} (hL : ∀ n σ, p.comp (L n σ) = σ)
    {u : SC (singular M) ℝ (n + 1)} (hu : u ∈ relCyc (onSetCpx ℝ (inS K₀ᶜ)) n)
    (hcl : ∀ (x : M) (hx : x ∈ K₀), restrictHS ℝ (singleton_subset_iff.2 hx) (n + 1)
      (relCls _ n ⟨u, hu⟩) = o.μ x) :
    linearCombination ℝ (fun s : Fin (n + 2) → S => J.vol (p ⁻¹' K) (Sum.inr ∘ s))
      (OrbitChains.push ℝ κ (n + 2) (lvts ℝ (L (n + 1)) u)) = (μ K).toReal ∧ μ K ≠ ⊤ := by
  have hp : ∀ (γ : Γ) y, p (γ • y) = p y := Q₀.inv
  have hE : Module.finrank ℝ (EuclideanSpace ℝ (Fin (n + 1))) = n + 1 := by simp
  have hloc := hg.exists_chart_quot h.cov.isLocalHomeomorph h.surj
  have hB : ∀ (γ : Γ), ∀ y, γ • y ∈ p ⁻¹' K ↔ y ∈ p ⁻¹' K := fun γ y => by
    rw [mem_preimage, mem_preimage, hp]
  obtain ⟨-, hJ⟩ := J.vol_cocycle hν
  obtain ⟨a1, a2, a3, a4⟩ := hJ hB
  let Φ : C ℝ S (n + 2) →ₗ[ℝ] ℝ :=
    linearCombination ℝ fun s : Fin (n + 2) → S => J.vol (p ⁻¹' K) (Sum.inr ∘ s)
  have hΦ : ∀ c ∈ bd ℝ Γ S (n + 2), Φ c = 0 := fun c hc =>
    pairing_eq_zero (F := fun s : Fin (n + 2) → S => J.vol (p ⁻¹' K) (Sum.inr ∘ s))
      (fun s hs => a1 _ fun hi => hs hi.of_comp)
      (fun γ s => (congrArg (J.vol (p ⁻¹' K)) (funext fun _ => rfl)).trans (a2 γ (Sum.inr ∘ s)))
      (fun s π => a3 (Sum.inr ∘ s) π) (fun s => a4 (Sum.inr ∘ s)) hc
  let ζ : C ℝ S (n + 2) := OrbitChains.push ℝ κ (n + 2) (lvts ℝ (L (n + 1)) u)
  -- a relative fundamental cycle modulo the smaller horoballs
  obtain ⟨α, hα⟩ := CompactExtends.extends_of_isCompact (k := ℝ) hE hloc hK₁ fun x _ =>
    o.locallyConsistent x
  obtain ⟨⟨u', hu'⟩, rfl⟩ := relCls_surjective (onSetCpx ℝ (inS (K₁)ᶜ)) n α
  have h0 : K₀ ⊆ K₁ := h01
  have hu0 : u' ∈ relCyc (onSetCpx ℝ (inS (K₀)ᶜ)) n := le_compl ℝ h0 _ hu'
  -- the two cycles are homologous modulo the large horoballs
  have h1 : relCls _ n (⟨u, hu⟩ - ⟨u', hu0⟩ : relCyc (onSetCpx ℝ (inS (K₀)ᶜ)) n) = 0 := by
    rw [map_sub, sub_eq_zero]
    refine (CompactGood.good_of_isCompact hE hloc hK₀).eq fun x hx => ?_
    rw [hcl x hx, ← hα x (h0 hx)]
    refine Eq.trans ?_ (homologyMap_cls n _ _).symm
    exact homologyMap_cls n _ _
  obtain ⟨b, hb⟩ := (relCls_eq_zero_iff _ n _).1 h1
  obtain ⟨-, h2⟩ := Q₀.straighten P₀ hL hu
  obtain ⟨-, h3⟩ := Q₀.straighten P₀ hL hu0
  have h4 : ζ - OrbitChains.push ℝ κ (n + 2) (lvts ℝ (L (n + 1)) u') ∈ bd ℝ Γ S (n + 2) := by
    have h5 : str ℝ st p (n + 1) (lvts ℝ (L (n + 1)) u - lvts ℝ (L (n + 1)) u') ∈
        LinearMap.range (sbd (A := singular M) (k := ℝ) (n + 1)) ⊔
          (onSetCpx ℝ (inS (K₀)ᶜ)).N (n + 1) := by
      have h6 : u - u' ∈ LinearMap.range (sbd (A := singular M) (k := ℝ) (n + 1)) ⊔
          (onSetCpx ℝ (inS (K₀)ᶜ)).N (n + 1) := by
        have := Submodule.add_mem _ (Submodule.mem_sup_right hb) (Submodule.mem_sup_left
          (show sbd (n + 1) b ∈ LinearMap.range (sbd (A := singular M) (k := ℝ) (n + 1)) from ⟨b, rfl⟩))
        rwa [sub_add_cancel] at this
      have := Submodule.sub_mem _ (Submodule.sub_mem _ h6 h2) (Submodule.neg_mem _ h3)
      convert this using 1
      rw [map_sub]; abel
    obtain ⟨_, ⟨t, rfl⟩, w, hw, e⟩ := Submodule.mem_sup.1 h5
    have := Q₀.push_mem_bd t (by rw [← e, add_sub_cancel_left]; exact hw)
    rwa [map_sub, hκ₀] at this
  -- so they have the same ideal volume over `K`
  have h5 : Φ ζ = Φ (OrbitChains.push ℝ κ (n + 2) (lvts ℝ (L (n + 1)) u')) := by
    rw [← sub_eq_zero, ← map_sub]
    exact hΦ _ h4
  -- moving the vertices back from the cusps
  obtain ⟨h6, h7⟩ := Q₁.straighten P₁ hL hu'
  have hoff : ∀ c, ∀ y ∈ H₁.B c, y ∉ p ⁻¹' K := fun c y hy hy' =>
    hsep c _ hy' (subset_closure ⟨y, hy, rfl⟩)
  have h8 := J.vol_push hν H₁ hB (fun c w hw y hy hc =>
    hoff c y (hhull c w hw y hc) hy) h6
  rw [hκ₁] at h8
  show Φ ζ = _ ∧ _
  rw [h5]
  show linearCombination ℝ _ _ = _ ∧ _
  rw [h8]
  -- counting with the straight cycle
  obtain ⟨I, hI⟩ := h.exists_cochain
  set y' := lvts ℝ (L (n + 1)) u'
  have h9 : ∀ y : C ℝ Y (n + 2), linearCombination ℝ (fun v : Fin (n + 2) → Y =>
      g.svol ν (p ⁻¹' K) v) y = I (K) (str ℝ st p (n + 1) y) := fun y => by
    refine LinearMap.congr_fun (f := linearCombination ℝ (fun v : Fin (n + 2) → Y =>
      g.svol ν (p ⁻¹' K) v)) (g := I (K) ∘ₗ str ℝ st p (n + 1)) (chain_ext fun v => ?_) y
    have e : vts (st.S (n + 1) v) = v := funext fun i => st.vertex _ _ i
    have := hI (K) (st.S (n + 1) v)
    rw [e] at this
    rw [linearCombination_single, one_smul, LinearMap.comp_apply, str_single]
    exact this.symm
  rw [h9]
  refine h.count_compact hν hf hμ hI (hK) fun y hy => ?_
  have hyK : ({y} : Set M) ⊆ K₁ := singleton_subset_iff.2 (h12 hy)
  have hs : ∀ e ∈ trans ℝ Y Γ (n + 1) ⊔ H₁.on ℝ (n + 1),
      str ℝ st p n e ∈ Csm (push p (g.awayM p y)) ℝ n := by
    have : trans ℝ Y Γ (n + 1) ⊔ H₁.on ℝ (n + 1) ≤
        (Csm (push p (g.awayM p y)) ℝ n).comap (str ℝ st p n) := by
      refine sup_le (trans_le_comap _ _ fun s γ => ?_) fun e he =>
        mem_of_single (str ℝ st p n) (Csm (push p (g.awayM p y)) ℝ n) (fun s hs => ?_) he
      · have : p.comp (st.S n (γ • s)) = p.comp (st.S n s) := ContinuousMap.ext fun t =>
          (congrArg p (st.smul n γ s t)).trans (hp γ _)
        rw [str_single, str_single, this, sub_self]; exact Submodule.zero_mem _
      · obtain ⟨c, hc⟩ := hs
        rw [str_single]
        refine single_mem_Csm (V := push p (g.awayM p y)) ⟨st.S n s,
          ⟨⟨H₁.B c, hconv c, hsep c y hy⟩, ?_⟩, rfl⟩
        rintro _ ⟨t, rfl⟩
        exact Q₁.conv c n s hc t
    exact this
  have hc1 : str ℝ st p (n + 1) y' ∈ relCyc (onSetCpx ℝ (inS (K₁)ᶜ)) n := by
    show sbd n _ ∈ (onSetCpx ℝ (inS (K₁)ᶜ)).N n
    rw [sbd_str]; exact Q₁.str_mem h6
  refine ⟨le_compl ℝ hyK _ hc1, by rw [sbd_str]; exact hs _ h6, ?_⟩
  obtain ⟨x, rfl⟩ := h.surj y
  obtain ⟨τ, Hm, -⟩ := hg.exists_marks h.cov.isLocalHomeomorph x isOpen_univ (mem_univ _)
  refine ⟨τ, x, Hm, ?_⟩
  rw [← ho _ _ _ Hm, ← hα _ (hyK rfl)]
  have e1 : relCls _ n (⟨str ℝ st p (n + 1) y', hc1⟩ : relCyc (onSetCpx ℝ (inS (K₁)ᶜ)) n) =
      relCls _ n ⟨u', hu'⟩ := by
    symm
    rw [← sub_eq_zero, ← map_sub]
    obtain ⟨_, ⟨t, rfl⟩, w, hw, e⟩ := Submodule.mem_sup.1 h7
    refine (relCls_eq_zero_iff _ n _).2 ⟨t, ?_⟩
    show u' - str ℝ st p (n + 1) y' - sbd (n + 1) t ∈ _
    rw [← e, add_sub_cancel_left]; exact hw
  rw [← e1]
  symm
  exact homologyMap_cls n _ _

end MathlibExt.StraightDegree
