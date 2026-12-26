/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CuspSmearing.RoundingExists
import QOU.Transcendental.MathlibExt.CuspSmearing.Estimate
import QOU.Transcendental.MathlibExt.CuspRank
import MathlibExt.CuspChains.Proportional
import MathlibExt.CuspChains.Depth

/-!
# The norm of cycles of cusp tuples is at most their volume divided by `V`

Let `Γ` act freely by isometries on `Y`, a manifold of dimension `n + 2`, with finite covolume in a
group `G` of isometries, and with a system of disjoint horoballs that is cocompact outside them. Let
`F` be an alternating `Γ`-invariant cocycle on tuples of cusps with values at most `V`, and suppose that `V` is
approached as in `Cuspidal`. Then each cycle `z` of cusp tuples modulo `Γ` satisfies `V ‖z‖ ≤ |F z|`: for each
`V₀ < V` it has a representative `c` with `V₀ ‖c‖ ≤ |F z|`.

For `Y = H³` and `F` the signed volume of ideal tetrahedra this is Thurston's `v₃ ‖M‖ ≤ Vol(M)` for
hyperbolic 3-manifolds with cusps, in terms of ideal tetrahedra.

**Why.** Smearing gives a cycle `w` with `V₀ ‖w‖ ≤ F w` and `F w > 0` (`exists_smeared_cycle`), and the
two cycles are proportional (`Cusps.Quot.exists_proportional`).

Archimedean step: T3 Horo.exists_rep_le
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Metric Set MeasureTheory Module MathlibExt.OrbitChains MathlibExt.Smearing GromovNorm

/-- **Cycles of cusp tuples have representatives of norm at most `|F z| / V₀`.** -/
theorem Horo.exists_rep_le {G Γ S Y M : Type} [Group G] [MeasurableSpace G] [MeasurableMul G]
    (μ : Measure G) [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] [Group Γ] [Countable Γ]
    [MulAction Γ S] [Countable S] [Nonempty S] [MetricSpace Y] [ProperSpace Y]
    [MulAction G Y] [IsIsometricSMul G Y] [MulAction Γ Y] [IsIsometricSMul Γ Y]
    [MeasurableSpace Y] [BorelSpace Y] [TopologicalSpace M] [T2Space M]
    {β : S → Y → ℝ} (H : Horo Γ β) (hf : Free2 Γ S) {p : C(Y, M)}
    (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ h : Γ, h • y = y') (hfree : ∀ (h : Γ) (y : Y), h • y = y → h = 1)
    (st : Straight Γ Y) (hconv : ∀ c (r : ℝ) (n : ℕ) (v : Fin (n + 1) → Y), (∀ i, β c (v i) < r) →
      ∀ t, β c (st.S n v t) < r)
    (hcc : ∀ A : Set Y, IsCompact A → ∃ A', A ⊆ A' ∧ IsCompact A' ∧ IsPreconnected A')
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] {n : ℕ}
    (hE : finrank ℝ E = n + 2) (hloc : ∀ x : M, ∃ W : Set M, IsOpen W ∧ x ∈ W ∧ Nonempty (W ≃ₜ E))
    (hmeas : ∀ y : Y, Measurable fun g : G => g • y) (φ : Γ → G)
    (hφ : ∀ γ (y : Y), φ γ • y = γ • y) {D : Set G} (hD : MeasurableSet D) (hDf : μ D ≠ ⊤)
    (hDc : ∀ g, ∃ γ, φ γ * g ∈ D) {y₀ : Y} (hpos : ∀ r > 0, 0 < μ {g : G | dist (g • y₀) y₀ < r})
    {F : (Fin (n + 3) → S) → ℝ} (h1 : ∀ s, ¬ Function.Injective s → F s = 0)
    (h2 : ∀ (g : Γ) s, F (g • s) = F s)
    (h3 : ∀ s (π : Equiv.Perm (Fin (n + 3))), F (s ∘ π) = ((Equiv.Perm.sign π : ℤ) : ℝ) * F s)
    (h4 : ∀ s : Fin (n + 4) → S, ∑ i : Fin (n + 4), (-1 : ℝ) ^ (i : ℕ) * F (s ∘ i.succAbove) = 0)
    {V : ℝ} (hV : ∀ s, |F s| ≤ V) {σ : Equiv.Perm (Fin (n + 3))} (hσ : Equiv.Perm.sign σ = -1)
    (h : Cuspidal G β y₀ σ F V) {z : C ℝ S (n + 3)} (hz : d ℝ S (n + 2) z ∈ rel ℝ Γ S (n + 2))
    {V₀ : ℝ} (h0 : 0 ≤ V₀) (hV₀ : V₀ < V) :
    ∃ c : C ℝ S (n + 3), c - z ∈ bd ℝ Γ S (n + 3) ∧ V₀ * l1 c ≤ |Finsupp.linearCombination ℝ F z| := by
  haveI : Nonempty Y := ⟨y₀⟩
  have hinv : ∀ (γ : Γ) y, p (γ • y) = p y := fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm
  have hinj : ∀ y, ∃ r > 0, InjOn p (ball y r) := fun y => by
    obtain ⟨e, hy, he⟩ := hc.isLocalHomeomorph y
    obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 e.open_source y hy
    exact ⟨r, hr, (he ▸ e.injOn).mono hb⟩
  have hβ : ∀ c, Continuous (β c) := fun c =>
    (LipschitzWith.of_le_add fun y y' => H.lip c y y').continuous
  obtain ⟨K, hK, C₀, hC₀⟩ := H.exists_rounding μ hf hinj hinv hfree (fun c => (hβ c).measurable)
    hmeas φ hφ hD hDf hDc
  -- the smeared cycle
  obtain ⟨r₀, hr₀⟩ := exists_le_of_disjoint H.disj y₀
  obtain ⟨ρ, hρ, hi⟩ := hinj y₀
  obtain ⟨w, hw, hw0, hwV⟩ := exists_smeared_cycle μ K φ hφ H.inv (p := y₀)
    (fun c => (hβ c).measurable.comp (hmeas y₀)) (exists_le_of_disjoint H.disj) hC₀ hD hDf hDc
    (U := {g : G | dist (g • y₀) y₀ < ρ})
    ((hmeas y₀) (isOpen_ball (x := y₀) (ε := ρ)).measurableSet) (hpos ρ hρ)
    (fun γ γ' g hg g' hg' he => by
      have e : γ • g • y₀ = γ' • g' • y₀ := by rw [← hφ, ← hφ, ← mul_smul, ← mul_smul, he]
      have e1 : g • y₀ = g' • y₀ := hi hg hg' (by rw [← hinv γ, e, hinv])
      rw [e1] at e
      exact (inv_mul_eq_one.1 (hfree (γ'⁻¹ * γ) (g' • y₀) (by
        rw [mul_smul, e, inv_smul_smul]))).symm)
    (r₀ := r₀ + ρ) (fun g hg c => by
      have h5 := H.lip c y₀ (g • y₀)
      have h6 : dist (g • y₀) y₀ < ρ := hg
      rw [dist_comm] at h5
      linarith [hr₀ c]) h2 (σ := σ) (fun s => by rw [h3, hσ]; simp) h1 hV h h0 hV₀
  -- the compact core
  obtain ⟨A, hA, hAc⟩ := H.thick
  obtain ⟨A', hAA', hA', hApc⟩ := hcc _ (hA.union (isCompact_singleton (x := y₀)))
  obtain ⟨R, hR⟩ := hA'.isBounded.subset_closedBall y₀
  have hy₀ : y₀ ∈ A' := hAA' (Or.inr rfl)
  have hR0 : 0 ≤ R := dist_nonneg.trans (mem_closedBall.1 (hR hy₀))
  let r : ℝ := |r₀| + R
  have hr0 : 0 ≤ r := add_nonneg (abs_nonneg _) hR0
  have hdeep : ∀ y ∈ A', ∀ c, -r ≤ β c y := fun y hy c => by
    have h5 := H.lip c y₀ y
    have h6 := mem_closedBall.1 (hR hy)
    rw [dist_comm] at h5
    show -(|r₀| + R) ≤ _
    linarith [hr₀ c, le_abs_self r₀]
  choose q hq using fun c => H.ray c y₀ (-r - 1 - β c y₀)
  let P : Cusps Γ S Y :=
    { B := fun c => {y | β c y < -r}, κ := K.κ, q := q
      smul_B := fun g c y hy => by show β _ _ < _; rwa [H.inv]
      κ_smul := K.equi
      κ_B := fun c y hy => hK c y (lt_of_lt_of_le hy (neg_nonpos.2 hr0))
      q_mem := fun c => by show β c (q c) < -r; rw [(hq c).2]; linarith
      free := hf }
  have Q : P.Quot st p (p '' A') fun c => {y | β c y < 0} :=
    { cov := hc, surj := hs, inv := hinv
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨γ, (IsometryEquiv.constSMul γ).toHomeomorph, fun _ => rfl, hγ⟩
      isOpen := fun c => isOpen_lt (hβ c) continuous_const
      κ_U := hK
      cover := fun y hy => by
        by_contra hn
        obtain ⟨γ, hγ⟩ := hAc y fun c => not_lt.1 fun hc => hn ⟨c, hc⟩
        exact hy ⟨γ • y, hAA' (Or.inl hγ), hinv γ y⟩
      off := by
        rintro c y hy ⟨a, ha, he⟩
        obtain ⟨γ, rfl⟩ := (hp y a).1 he.symm
        have := hdeep _ ha (γ • c)
        rw [H.inv] at this
        exact absurd hy (not_lt.2 this)
      conv := fun c n v hv t => hconv c _ n v hv t }
  obtain ⟨m, c, hm, hcz, hle⟩ := CuspChains.exists_rep_le (fun c hc => pairing_eq_zero h1 h2 h3 h4 hc)
    (pow_ne_zero 2 (Nat.factorial_ne_zero _))
    (Q.exists_proportional hE hloc (hA'.image p.continuous) (hApc.image p p.continuous.continuousOn)
      ⟨_, mem_image_of_mem p hy₀⟩ hz hw) hw0 hwV
  refine ⟨m⁻¹ • c, ?_, ?_⟩
  · have := Submodule.smul_mem _ m⁻¹ hcz
    rwa [smul_sub, inv_smul_smul₀ hm] at this
  · rw [l1_smul, abs_inv, mul_left_comm, inv_mul_le_iff₀ (abs_pos.2 hm), ← abs_mul]
    exact hle

end MathlibExt.CuspChains
