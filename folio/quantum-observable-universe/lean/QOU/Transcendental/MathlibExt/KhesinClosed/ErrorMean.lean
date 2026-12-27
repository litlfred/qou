import QOU.Transcendental.MathlibExt.KhesinClosed.SplitTwo
import QOU.Transcendental.MathlibExt.KhesinClosed.MeanOfSums

/-!
# The mean of the error

For the paths through a middle point, the linking number of the closed orbits of `x` and `y`
differs in the mean from the double sum of the linking numbers of their unit loops by at most `C (1
+ S + T)` (`error_mean`).

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
  [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]

/-- **The linking number as a measurable function**, zero for loops that meet. -/
theorem exists_linkFun (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) {Z : Type*} [MeasurableSpace Z] {X Y : Z → ℝ → M}
    (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => Y z t)
    (lX : ∀ z, IsLoop I (X z)) (lY : ∀ z, IsLoop I (Y z)) :
    ∃ L : Z → ℝ, Measurable L ∧ (∀ z, ∀ n : ℤ, Link μ (X z) (Y z) n → L z = n) ∧
      ∀ z, (∀ n : ℤ, ¬ Link μ (X z) (Y z) n) → L z = 0 := by
  have h1 : ∀ z, ∃ v : ℝ, (∀ n : ℤ, Link μ (X z) (Y z) n → v = n) ∧
      ((∀ n : ℤ, ¬ Link μ (X z) (Y z) n) → v = 0) := fun z => by
    by_cases h : ∃ n : ℤ, Link μ (X z) (Y z) n
    · obtain ⟨n, hn⟩ := h
      exact ⟨n, fun m hm => congrArg _ (Link.unique hI hμ (lY z) hn hm),
        fun h => absurd hn (h n)⟩
    · exact ⟨0, fun n hn => absurd ⟨n, hn⟩ h, fun _ => rfl⟩
  choose L hL hL0 using h1
  refine ⟨L, fun S _ => ?_, hL, hL0⟩
  have hm := measurableSet_link hI hμ hX hY lX lY
  have h2 : L ⁻¹' S = (⋃ n ∈ {n : ℤ | (n : ℝ) ∈ S}, {z | Link μ (X z) (Y z) n}) ∪
      ((⋃ n : ℤ, {z | Link μ (X z) (Y z) n})ᶜ ∩ {_z | (0 : ℝ) ∈ S}) := by
    ext z
    simp only [mem_preimage, mem_union, mem_iUnion, mem_setOf_eq, exists_prop, mem_inter_iff,
      mem_compl_iff, not_exists]
    constructor
    · intro h
      by_cases h3 : ∃ n : ℤ, Link μ (X z) (Y z) n
      · obtain ⟨n, hn⟩ := h3
        exact Or.inl ⟨n, hL z n hn ▸ h, hn⟩
      · have h4 : ∀ n : ℤ, ¬ Link μ (X z) (Y z) n := fun n hn => h3 ⟨n, hn⟩
        exact Or.inr ⟨h4, hL0 z h4 ▸ h⟩
    · rintro (⟨n, h3, h4⟩ | ⟨h3, h4⟩)
      · rw [hL z n h4]; exact h3
      · rw [hL0 z h3]; exact h4
  rw [h2]
  exact (MeasurableSet.biUnion (to_countable _) fun n _ => hm n).union
    ((MeasurableSet.iUnion hm).compl.inter (MeasurableSet.const _))

variable [IsFiniteMeasure ν]

/-- A bound for two families, for almost all pairs. -/
lemma ae_prod_bound (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) {X Y : M → ℝ → M}
    (hX : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => X z t)
    (hY : ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => Y z t)
    (lX : ∀ z, IsLoop I (X z)) (lY : ∀ z, IsLoop I (Y z)) {F : M × M → ℝ≥0∞} (hF : Measurable F)
    (h : ∀ᵐ y ∂ν, ∀ᵐ x ∂ν, ∀ n : ℤ, Link μ (X x) (Y y) n → ENNReal.ofReal |(n : ℝ)| ≤ F (x, y)) :
    ∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ, Link μ (X p.1) (Y p.2) n → ENNReal.ofReal |(n : ℝ)| ≤ F p := by
  let S : Set (M × M) := {p | ∀ n : ℤ, Link μ (X p.1) (Y p.2) n → ENNReal.ofReal |(n : ℝ)| ≤ F p}
  have hS : MeasurableSet S := by
    have h1 : S = ⋂ n : ℤ, {p : M × M | Link μ (X p.1) (Y p.2) n}ᶜ ∪
        {p | ENNReal.ofReal |(n : ℝ)| ≤ F p} := by
      ext p
      simp only [S, mem_setOf_eq, mem_iInter, mem_union, mem_compl_iff]
      exact forall_congr' fun n => imp_iff_not_or
    rw [h1]
    refine MeasurableSet.iInter fun n => (measurableSet_link hI hμ (X := fun p : M × M => X p.1)
      (Y := fun p : M × M => Y p.2) (fun t ht => (hX t ht).comp measurable_fst)
        (fun t ht => (hY t ht).comp measurable_snd) (fun _ => lX _) (fun _ => lY _) n).compl.union
          (measurableSet_le measurable_const hF)
  exact (Measure.ae_prod_mem_iff_ae_ae_mem hS).2
    ((Measure.ae_ae_comm (p := fun x y => (x, y) ∈ S) hS).2 h)

omit [BorelSpace M] [SimplyConnectedSpace M] in
/-- The mean of a function of two points of two orbits. -/
lemma lintegral_orbit_pair {φ ψ : M → M} (hφ : MeasurePreserving φ ν ν)
    (hψ : MeasurePreserving ψ ν ν) {F : M × M → ℝ≥0∞} (hF : Measurable F) :
    ∫⁻ p, F (φ p.1, ψ p.2) ∂(ν.prod ν) = ∫⁻ p, F p ∂(ν.prod ν) ∧
      ∫⁻ p, F (φ p.2, ψ p.1) ∂(ν.prod ν) = ∫⁻ p, F p ∂(ν.prod ν) :=
  ⟨(hφ.prod hψ).lintegral_comp hF,
    ((hφ.prod hψ).comp Measure.measurePreserving_swap).lintegral_comp hF⟩

/-- **The error is at most `C (1 + S + T)` in the mean.** -/
theorem error_mean (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M}
    (hg : IsFlow ξ g) (A B : R3) {z₁ z₂ : R3} (hz : z₁ ≠ z₂) :
    ∃ Λ : M × M → ℝ, Integrable Λ (ν.prod ν) ∧
      (∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ z₁) 1 p.1) (legLoop g (cone k ρ z₂) 1 p.2) n →
        Λ p = n) ∧
      ∃ C : ℝ, ∀ T : ℝ × ℝ, 0 < T.1 → 0 < T.2 → (⌊T.1⌋₊ : ℝ) ≠ T.1 → (⌊T.2⌋₊ : ℝ) ≠ T.2 →
        (∀ᵐ p ∂(ν.prod ν), ∀ i j, Apart (crv g k ρ A B z₁ T.1 ⌊T.1⌋₊ i p.1)
          (crv g k ρ A B z₂ T.2 ⌊T.2⌋₊ j p.2)) →
        ∀ N : M × M → ℝ, (∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ, Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1)
          (unitOrbit g (midPath k ρ A B) T.2 p.2) n → N p = n) →
        n1 (ν.prod ν) (fun p => N p - orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ T p) ≤
          ENNReal.ofReal (C * (1 + T.1 + T.2)) := by
  have hadd : ∀ s t x, g (s + t) x = g s (g t x) := flow_add_manifold h hg
  have hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1 := fun p x => by
    have h1 : ContDiff ℝ 1 fun t : ℝ => p * t := by fun_prop
    exact ⟨∅, fun s t _ _ _ _ => (((isCurve_flow hg x).contMDiff h.smooth h.interior).comp
      h1.contMDiff).contMDiffOn⟩
  have pr := flow_pres h hν hg
  have hinj : k.symm z₁ ≠ k.symm z₂ := fun e => hz (by
    rw [← k.right_inv (x := z₁) (by rw [hk.target]; trivial), e,
      k.right_inv (by rw [hk.target]; trivial)])
  have f₁ := fam_leg hI hμ hν hk hρ h hg z₁
  have f₂ := fam_leg hI hμ hν hk hρ h hg z₂
  have cl : ∀ z (p : Icc (0 : ℝ) 1) x, legLoop g (cone k ρ z) p x 1 = legLoop g (cone k ρ z) p x
      0 :=
    fun z p x => legLoop_closed hg.zero (fun x => (isPath_cone hk hρ z x).1) _ _
  have l₁ : ∀ (p : Icc (0 : ℝ) 1) x, IsLoop I (legLoop g (cone k ρ z₁) p x) := fun p x =>
    ⟨f₁.smooth p x, cl _ p x⟩
  have l₂ : ∀ (p : Icc (0 : ℝ) 1) x, IsLoop I (legLoop g (cone k ρ z₂) p x) := fun p x =>
    ⟨f₂.smooth p x, cl _ p x⟩
  obtain ⟨F, ⟨C₀, hC₀, hF⟩, hFb⟩ := link_families hI hμ hν f₁ (cl z₁) f₂ (cl z₂) hinj
  obtain ⟨F₁, ⟨C₁, hC₁, hF₁⟩, hFb₁⟩ := leg_quad hI hμ hν hk hρ h hg A B z₁ z₂
  obtain ⟨F₂, ⟨C₂, hC₂, hF₂⟩, hFb₂⟩ := leg_quad hI hμ hν hk hρ h hg A B z₂ z₁
  have hFp : ∀ p q : Icc (0 : ℝ) 1, ∀ᵐ w ∂(ν.prod ν), ∀ n : ℤ,
      Link μ (legLoop g (cone k ρ z₁) p w.1)
      (legLoop g (cone k ρ z₂) q w.2) n → ENNReal.ofReal |(n : ℝ)| ≤ F p q w := fun p q =>
    ae_prod_bound hI hμ (f₁.meas p) (f₂.meas q) (l₁ p) (l₂ q) (hF p q).1 (hFb p q)
  let e1 : Icc (0 : ℝ) 1 := ⟨1, right_mem_Icc.2 zero_le_one⟩
  obtain ⟨Λ, hΛm, hΛ, hΛ0⟩ := exists_linkFun hI hμ (Z := M × M)
    (X := fun p => legLoop g (cone k ρ z₁) e1 p.1) (Y := fun p => legLoop g (cone k ρ z₂) e1 p.2)
    (fun t ht => (f₁.meas e1 t ht).comp measurable_fst)
    (fun t ht => (f₂.meas e1 t ht).comp measurable_snd) (fun _ => l₁ _ _) (fun _ => l₂ _ _)
  have hΛi : Integrable Λ (ν.prod ν) := by
    refine ⟨hΛm.aestronglyMeasurable, ?_⟩
    refine lt_of_le_of_lt (lintegral_mono_ae ?_) ((hF e1 e1).2.trans_lt hC₀.lt_top)
    filter_upwards [hFp e1 e1] with p hp
    rw [Real.enorm_eq_ofReal_abs]
    by_cases h1 : ∃ n : ℤ, Link μ (legLoop g (cone k ρ z₁) e1 p.1) (legLoop g (cone k ρ z₂) e1 p.2)
        n
    · obtain ⟨n, hn⟩ := h1
      rw [hΛ p n hn]; exact hp n hn
    · rw [hΛ0 p fun n hn => h1 ⟨n, hn⟩]; simp
  let K : ℝ≥0∞ := C₀ + C₁ + C₂ + 64 * (ν.prod ν) univ
  have hK : K ≠ ⊤ := by
    have : (ν.prod ν) univ ≠ ⊤ := measure_ne_top _ _
    simp only [K]; finiteness
  refine ⟨Λ, hΛi, hΛ, K.toReal, ?_⟩
  rintro ⟨T₁, T₂⟩ hT₁ hT₂ hn₁ hn₂ hap N hN
  dsimp only at hT₁ hT₂ hn₁ hn₂ hap hN ⊢
  set N₁ := ⌊T₁⌋₊
  set N₂ := ⌊T₂⌋₊
  have a₁ : (N₁ : ℝ) < T₁ := lt_of_le_of_ne (Nat.floor_le hT₁.le) hn₁
  have a₂ : (N₂ : ℝ) < T₂ := lt_of_le_of_ne (Nat.floor_le hT₂.le) hn₂
  let t₁ : ℕ → Icc (0 : ℝ) 1 := fun i => ⟨tm T₁ N₁ i, tm_mem a₁ (Nat.lt_floor_add_one T₁).le i⟩
  let t₂ : ℕ → Icc (0 : ℝ) 1 := fun i => ⟨tm T₂ N₂ i, tm_mem a₂ (Nat.lt_floor_add_one T₂).le i⟩
  let a : M × M → ℕ → ℕ → ℝ≥0∞ := fun p i j => F (t₁ i) (t₂ j) (g (i : ℕ) p.1, g (j : ℕ) p.2)
  let b : M × M → ℕ → ℝ≥0∞ := fun p i => F₁ (t₁ i) T₂ (g (i : ℕ) p.1, p.2)
  let c : M × M → ℕ → ℝ≥0∞ := fun p j => F₂ (t₂ j) T₁ (g (j : ℕ) p.2, p.1)
  have ma : ∀ i j, Measurable fun p => a p i j := fun i j =>
    (hF _ _).1.comp ((pr _).prod (pr _)).measurable
  have mb : ∀ i, Measurable fun p => b p i := fun i =>
    (hF₁ _ _).1.comp ((pr _).prod (MeasurePreserving.id ν)).measurable
  have mc : ∀ i, Measurable fun p => c p i := fun i => (hF₂ _ _).1.comp
    (((pr _).prod (MeasurePreserving.id ν)).comp Measure.measurePreserving_swap).measurable
  have ia : ∀ i j, ∫⁻ p, a p i j ∂(ν.prod ν) ≤ C₀ := fun i j =>
    (lintegral_orbit_pair (pr _) (pr _) (hF _ _).1).1.trans_le (hF _ _).2
  have ib : ∀ i, ∫⁻ p, b p i ∂(ν.prod ν) ≤ C₁ := fun i =>
    (lintegral_orbit_pair (pr _) (MeasurePreserving.id ν) (hF₁ _ _).1).1.trans_le (hF₁ _ _).2
  have ic : ∀ i, ∫⁻ p, c p i ∂(ν.prod ν) ≤ C₂ := fun i =>
    (lintegral_orbit_pair (pr _) (MeasurePreserving.id ν) (hF₂ _ _).1).2.trans_le (hF₂ _ _).2
  have hae : ∀ᵐ p ∂(ν.prod ν), ∀ i j : ℕ, ∀ n : ℤ, Link μ (legLoop g (cone k ρ z₁) (t₁ i) (g i p.1))
      (legLoop g (cone k ρ z₂) (t₂ j) (g j p.2)) n → ENNReal.ofReal |(n : ℝ)| ≤ a p i j :=
    ae_all_iff.2 fun i => ae_all_iff.2 fun j =>
      ((pr i).prod (pr j)).quasiMeasurePreserving.ae (hFp (t₁ i) (t₂ j))
  have it : ∀ (n : ℕ) x, (g 1)^[n] x = g n x := fun n x => by
    rw [← flow_iterate h hg, mul_one]
  have hs : ∀ p, orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ (T₁, T₂) p =
      ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, Λ (g (i : ℕ) p.1, g (j : ℕ) p.2) := fun p => by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Prod.map_iterate, Prod.map_iterate, Function.iterate_id, Function.iterate_id]
    exact congrArg Λ (Prod.ext (it i p.1) (it j p.2))
  have hcm := isPath_midPath hk hρ A B
  let R : M × M → ℝ≥0∞ := fun p => ∑ i ∈ Finset.range (N₁ + 1), a p i N₂ +
    ∑ j ∈ Finset.range N₂, a p N₁ j + ∑ i ∈ Finset.range (N₁ + 1), b p i +
      ∑ j ∈ Finset.range (N₂ + 1), c p j + 64
  have hR : ∀ᵐ p ∂(ν.prod ν), ‖N p - orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ (T₁, T₂) p‖ₑ
      ≤
      R p := by
    filter_upwards [hap, hN, hae] with p h1 h2 h3
    have d₁ : IsLoop I (unitOrbit g (midPath k ρ A B) T₁ p.1) :=
      isLoop_unitOrbit hg.zero hcm hT₁ (hgs _ _)
    have d₂ : IsLoop I (unitOrbit g (midPath k ρ A B) T₂ p.2) :=
      isLoop_unitOrbit hg.zero hcm hT₂ (hgs _ _)
    have m₁ := unitOrbit_mem (S := trc g k ρ A B z₁ T₁ N₁ p.1) hT₁ (fun x y => (hcm x y).1)
      (mem_trc (Sum.inr 0) p.1) (mem_trc (Sum.inr 2) p.1)
    have m₂ := unitOrbit_mem (S := trc g k ρ A B z₂ T₂ N₂ p.2) hT₂ (fun x y => (hcm x y).1)
      (mem_trc (Sum.inr 0) p.2) (mem_trc (Sum.inr 2) p.2)
    obtain ⟨n, hn⟩ := exists_link hI hμ d₁ d₂ fun s hs t ht e => by
      obtain ⟨i, s', hs', e1⟩ := mem_iUnion.1 (m₁ s hs)
      obtain ⟨j, t', ht', e2⟩ := mem_iUnion.1 (m₂ t ht)
      exact h1 i j s' hs' t' ht' (e1.trans (e.trans e2.symm))
    rw [Real.enorm_eq_ofReal_abs, h2 n hn, hs]
    exact split_two hk hρ hI hμ hg.zero hadd hgs A B z₁ z₂ hT₁ hT₂ a₁ a₂ h1 hn
      (Λ := fun u v => Λ (u, v)) (fun u v m hm => hΛ (u, v) m hm) (fun i _ j _ => h3 i j)
      (fun i _ => hFb₁ (t₁ i) T₂ _ _) (fun j _ => hFb₂ (t₂ j) T₁ _ _)
  refine (lintegral_mono_ae hR).trans ?_
  have sm : ∀ (n : ℕ) (f : M × M → ℕ → ℝ≥0∞) (C : ℝ≥0∞), (∀ i, Measurable fun p => f p i) →
      (∀ i, ∫⁻ p, f p i ∂(ν.prod ν) ≤ C) →
        ∫⁻ p, ∑ i ∈ Finset.range n, f p i ∂(ν.prod ν) ≤ n * C := fun n f C hm hi => by
    rw [lintegral_finset_sum _ fun i _ => hm i]
    exact (Finset.sum_le_sum fun i _ => hi i).trans (by simp)
  have ms : ∀ (n : ℕ) (f : M × M → ℕ → ℝ≥0∞), (∀ i, Measurable fun p => f p i) →
      Measurable fun p => ∑ i ∈ Finset.range n, f p i := fun n f hm =>
    Finset.measurable_sum _ fun i _ => hm i
  have tot : ∫⁻ p, R p ∂(ν.prod ν) ≤ ((N₁ + 1 : ℕ) * C₀ + N₂ * C₀ + (N₁ + 1 : ℕ) * C₁ +
      (N₂ + 1 : ℕ) * C₂) + 64 * (ν.prod ν) univ := by
    simp only [R]
    rw [lintegral_add_right _ measurable_const, lintegral_add_right _ (ms _ c mc),
      lintegral_add_right _ (ms _ b mb), lintegral_add_right _ (ms _ (fun p => a p N₁) (ma N₁)),
      lintegral_const]
    exact add_le_add (add_le_add (add_le_add (add_le_add (sm _ (fun p i => a p i N₂) _
      (fun i => ma i N₂) fun i => ia i N₂) (sm _ (fun p => a p N₁) _ (ma N₁) (ia N₁)))
        (sm _ b _ mb ib)) (sm _ c _ mc ic)) le_rfl
  refine tot.trans ?_
  rw [ENNReal.ofReal_mul ENNReal.toReal_nonneg, ENNReal.ofReal_toReal hK]
  set S := ENNReal.ofReal (1 + T₁ + T₂)
  have cast : ∀ n : ℕ, (n : ℝ) ≤ 1 + T₁ + T₂ → (n : ℝ≥0∞) ≤ S := fun n hn => by
    rw [← ENNReal.ofReal_natCast]; exact ENNReal.ofReal_le_ofReal hn
  have s0 : ((N₁ + 1 + N₂ : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s1 : ((N₁ + 1 : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s2 : ((N₂ + 1 : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s3 : (1 : ℝ≥0∞) ≤ S := by simpa using cast 1 (by push_cast; linarith)
  calc _ = ((N₁ + 1 + N₂ : ℕ) : ℝ≥0∞) * C₀ + (N₁ + 1 : ℕ) * C₁ + (N₂ + 1 : ℕ) * C₂ +
        1 * (64 * (ν.prod ν) univ) := by push_cast; ring
    _ ≤ S * C₀ + S * C₁ + S * C₂ + S * (64 * (ν.prod ν) univ) := by gcongr
    _ = K * S := by simp only [K]; ring

end

end MathlibExt.KhesinClosed
