import QOU.Transcendental.MathlibExt.KhesinClosed.ApartPaths
import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops

/-!
# The mean error for orbits that are closed by shortest geodesics

The linking number of two orbits, closed by shortest geodesics, differs from the double sum of the
linking numbers of the unit loops through two random points by a function whose mean, over the
orbits and the random points, is at most `C (1 + S + T)` (`geodesic_error`).

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

/-- Two pairs, sorted in another way. -/
lemma lintegral_four {X W : Type*} [MeasurableSpace X] [MeasurableSpace W] {ν : Measure X}
    {π : Measure W} [SFinite ν] [SFinite π] {R : (X × W) × (X × W) → ℝ≥0∞} (hR : Measurable R) :
    (Measurable fun w : W × W => ∫⁻ p, R ((p.1, w.1), (p.2, w.2)) ∂(ν.prod ν)) ∧
      ∫⁻ w, ∫⁻ p, R ((p.1, w.1), (p.2, w.2)) ∂(ν.prod ν) ∂(π.prod π) =
        ∫⁻ z, R z ∂((ν.prod π).prod (ν.prod π)) := by
  have m0 : Measurable fun v : (W × W) × (X × X) => R ((v.2.1, v.1.1), (v.2.2, v.1.2)) :=
    hR.comp ((measurable_snd.fst.prodMk measurable_fst.fst).prodMk
      (measurable_snd.snd.prodMk measurable_fst.snd))
  have m1 := m0.lintegral_prod_right' (ν := ν.prod ν)
  refine ⟨m1, ?_⟩
  have e1 : ∀ w : W × W, ∫⁻ p, R ((p.1, w.1), (p.2, w.2)) ∂(ν.prod ν) =
      ∫⁻ x, ∫⁻ y, R ((x, w.1), (y, w.2)) ∂ν ∂ν := fun w =>
    lintegral_prod _ (m0.comp (measurable_const.prodMk measurable_id)).aemeasurable
  have e2 : ∀ z : X × W, ∫⁻ z', R (z, z') ∂(ν.prod π) = ∫⁻ y, ∫⁻ w, R (z, (y, w)) ∂π ∂ν :=
    fun z => lintegral_prod _ (hR.comp (measurable_const.prodMk measurable_id)).aemeasurable
  have m2 : Measurable fun z : X × W => ∫⁻ z', R (z, z') ∂(ν.prod π) := hR.lintegral_prod_right'
  have e3 : ∫⁻ w, ∫⁻ p, R ((p.1, w.1), (p.2, w.2)) ∂(ν.prod ν) ∂(π.prod π) =
      ∫⁻ w₁, ∫⁻ w₂, ∫⁻ x, ∫⁻ y, R ((x, w₁), (y, w₂)) ∂ν ∂ν ∂π ∂π := by
    rw [lintegral_prod _ m1.aemeasurable]
    exact lintegral_congr fun w₁ => lintegral_congr fun w₂ => e1 (w₁, w₂)
  have e4 : ∫⁻ z, R z ∂((ν.prod π).prod (ν.prod π)) =
      ∫⁻ x, ∫⁻ w₁, ∫⁻ y, ∫⁻ w₂, R ((x, w₁), (y, w₂)) ∂π ∂ν ∂π ∂ν := by
    rw [lintegral_prod _ hR.aemeasurable, lintegral_prod _ m2.aemeasurable]
    exact lintegral_congr fun x => lintegral_congr fun w => e2 (x, w)
  rw [e3, e4]
  have m3 : ∀ w₁ : W, Measurable fun v : (W × X) × X => R ((v.1.2, w₁), (v.2, v.1.1)) := fun w₁ =>
    hR.comp ((measurable_fst.snd.prodMk measurable_const).prodMk
      (measurable_snd.prodMk measurable_fst.fst))
  have s1 : ∀ w₁ : W, ∫⁻ w₂, ∫⁻ x, ∫⁻ y, R ((x, w₁), (y, w₂)) ∂ν ∂ν ∂π =
      ∫⁻ x, ∫⁻ y, ∫⁻ w₂, R ((x, w₁), (y, w₂)) ∂π ∂ν ∂ν := fun w₁ => by
    rw [lintegral_lintegral_swap (f := fun w₂ x => ∫⁻ y, R ((x, w₁), (y, w₂)) ∂ν)
      (m3 w₁).lintegral_prod_right'.aemeasurable]
    refine lintegral_congr fun x => ?_
    exact lintegral_lintegral_swap (f := fun w₂ y => R ((x, w₁), (y, w₂)))
      (hR.comp ((measurable_const (a := (x, w₁))).prodMk
        (measurable_snd.prodMk measurable_fst))).aemeasurable
  simp_rw [s1]
  have m4 : Measurable fun v : (W × X) × X => ∫⁻ w₂, R ((v.1.2, v.1.1), (v.2, w₂)) ∂π :=
    Measurable.lintegral_prod_right' (f := fun q : ((W × X) × X) × W =>
      R ((q.1.1.2, q.1.1.1), (q.1.2, q.2))) (hR.comp
        ((measurable_fst.fst.snd.prodMk measurable_fst.fst.fst).prodMk
          (measurable_fst.snd.prodMk measurable_snd)))
  exact lintegral_lintegral_swap (f := fun w₁ x => ∫⁻ y, ∫⁻ w₂, R ((x, w₁), (y, w₂)) ∂π ∂ν)
    m4.lintegral_prod_right'.aemeasurable

lemma lintegral_range_le {X : Type*} [MeasurableSpace X] {P : Measure X} (n : ℕ)
    (f : ℕ → X → ℝ≥0∞) (C : ℝ≥0∞) (hm : ∀ i, Measurable (f i)) (hi : ∀ i, ∫⁻ x, f i x ∂P ≤ C) :
    (Measurable fun x => ∑ i ∈ Finset.range n, f i x) ∧
      ∫⁻ x, ∑ i ∈ Finset.range n, f i x ∂P ≤ n * C := by
  refine ⟨Finset.measurable_sum _ fun i _ => hm i, ?_⟩
  rw [lintegral_finset_sum _ fun i _ => hm i]
  exact (Finset.sum_le_sum fun i _ => hi i).trans (by simp)

/-- The bound for the error, as a sum over the unit loops and the end loops. -/
def errR {Z : Type*} (γ : ℕ → Z → Z) (F₀ : ℕ → ℕ → Z × Z → ℝ≥0∞) (F₁ F₂ : ℕ → Z × Z → ℝ≥0∞)
    (F₃ : Z × Z → ℝ≥0∞) (N₁ N₂ : ℕ) (v : Z × Z) : ℝ≥0∞ :=
  ∑ i ∈ Finset.range (N₁ + 1), F₀ i N₂ (γ i v.1, γ N₂ v.2) +
    ∑ j ∈ Finset.range N₂, F₀ N₁ j (γ N₁ v.1, γ j v.2) +
      ∑ i ∈ Finset.range (N₁ + 1), F₁ i (γ i v.1, v.2) +
        ∑ j ∈ Finset.range (N₂ + 1), F₂ j (v.1, γ j v.2) + F₃ v

/-- **The mean of the bound for the error.** -/
theorem mean_errR {Z : Type*} [MeasurableSpace Z] {P : Measure Z} [SFinite P] {γ : ℕ → Z → Z}
    (hγ : ∀ i, MeasurePreserving (γ i) P P) {F₀ : ℕ → ℕ → Z × Z → ℝ≥0∞}
    {F₁ F₂ : ℕ → Z × Z → ℝ≥0∞} {F₃ : Z × Z → ℝ≥0∞} {C₀ C₁ C₂ C₃ : ℝ≥0∞}
    (m₀ : ∀ i j, Measurable (F₀ i j)) (m₁ : ∀ i, Measurable (F₁ i)) (m₂ : ∀ i, Measurable (F₂ i))
    (m₃ : Measurable F₃) (i₀ : ∀ i j, ∫⁻ v, F₀ i j v ∂(P.prod P) ≤ C₀)
    (i₁ : ∀ i, ∫⁻ v, F₁ i v ∂(P.prod P) ≤ C₁) (i₂ : ∀ i, ∫⁻ v, F₂ i v ∂(P.prod P) ≤ C₂)
    (i₃ : ∫⁻ v, F₃ v ∂(P.prod P) ≤ C₃) {T₁ T₂ : ℝ} {N₁ N₂ : ℕ} (a₁ : (N₁ : ℝ) ≤ T₁)
    (a₂ : (N₂ : ℝ) ≤ T₂) : Measurable (errR γ F₀ F₁ F₂ F₃ N₁ N₂) ∧
      ∫⁻ v, errR γ F₀ F₁ F₂ F₃ N₁ N₂ v ∂(P.prod P) ≤
        (C₀ + C₁ + C₂ + C₃) * ENNReal.ofReal (1 + T₁ + T₂) := by
  have qa : ∀ i j, MeasurePreserving (fun v : Z × Z => (γ i v.1, γ j v.2))
      (P.prod P) (P.prod P) := fun i j => (hγ i).prod (hγ j)
  have qb : ∀ i, MeasurePreserving (fun v : Z × Z => (γ i v.1, v.2))
      (P.prod P) (P.prod P) := fun i => (hγ i).prod (MeasurePreserving.id P)
  have qd : ∀ j, MeasurePreserving (fun v : Z × Z => (v.1, γ j v.2))
      (P.prod P) (P.prod P) := fun j => (MeasurePreserving.id P).prod (hγ j)
  obtain ⟨u1, v1⟩ := lintegral_range_le (P := P.prod P) (N₁ + 1)
    (fun i v => F₀ i N₂ (γ i v.1, γ N₂ v.2)) C₀ (fun i => (m₀ _ _).comp (qa i N₂).measurable)
      fun i => ((qa i N₂).lintegral_comp (m₀ _ _)).trans_le (i₀ _ _)
  obtain ⟨u2, v2⟩ := lintegral_range_le (P := P.prod P) N₂
    (fun j v => F₀ N₁ j (γ N₁ v.1, γ j v.2)) C₀ (fun j => (m₀ _ _).comp (qa N₁ j).measurable)
      fun j => ((qa N₁ j).lintegral_comp (m₀ _ _)).trans_le (i₀ _ _)
  obtain ⟨u3, v3⟩ := lintegral_range_le (P := P.prod P) (N₁ + 1)
    (fun i v => F₁ i (γ i v.1, v.2)) C₁ (fun i => (m₁ _).comp (qb i).measurable)
      fun i => ((qb i).lintegral_comp (m₁ _)).trans_le (i₁ _)
  obtain ⟨u4, v4⟩ := lintegral_range_le (P := P.prod P) (N₂ + 1)
    (fun j v => F₂ j (v.1, γ j v.2)) C₂ (fun j => (m₂ _).comp (qd j).measurable)
      fun j => ((qd j).lintegral_comp (m₂ _)).trans_le (i₂ _)
  refine ⟨(((u1.add u2).add u3).add u4).add m₃, ?_⟩
  have tot : ∫⁻ v, errR γ F₀ F₁ F₂ F₃ N₁ N₂ v ∂(P.prod P) ≤ (N₁ + 1 : ℕ) * C₀ + N₂ * C₀ +
      (N₁ + 1 : ℕ) * C₁ + (N₂ + 1 : ℕ) * C₂ + C₃ := by
    unfold errR
    rw [lintegral_add_right _ m₃, lintegral_add_right _ u4, lintegral_add_right _ u3,
      lintegral_add_right _ u2]
    exact add_le_add (add_le_add (add_le_add (add_le_add v1 v2) v3) v4) i₃
  refine tot.trans ?_
  set S := ENNReal.ofReal (1 + T₁ + T₂)
  have cast : ∀ n : ℕ, (n : ℝ) ≤ 1 + T₁ + T₂ → (n : ℝ≥0∞) ≤ S := fun n hn => by
    rw [← ENNReal.ofReal_natCast]; exact ENNReal.ofReal_le_ofReal hn
  have p₁ : (0 : ℝ) ≤ N₁ := Nat.cast_nonneg _
  have p₂ : (0 : ℝ) ≤ N₂ := Nat.cast_nonneg _
  have s0 : ((N₁ + 1 + N₂ : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s1 : ((N₁ + 1 : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s2 : ((N₂ + 1 : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s3 : (1 : ℝ≥0∞) ≤ S := by simpa using cast 1 (by push_cast; linarith)
  calc _ = ((N₁ + 1 + N₂ : ℕ) : ℝ≥0∞) * C₀ + (N₁ + 1 : ℕ) * C₁ + (N₂ + 1 : ℕ) * C₂ +
        1 * C₃ := by push_cast; ring
    _ ≤ S * C₀ + S * C₁ + S * C₂ + S * C₃ := by gcongr
    _ = _ := by ring

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {c : M → M → ℝ → M} {G : Metric2 I M}

omit [MeasurableSpace M] [BorelSpace M] in
/-- Closed orbits whose curves do not meet have a linking number. -/
lemma exists_link_orbits (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g)
    (hc : ∀ x y, IsPath I (c x y) x y) {C₁ C₂ : M → ℝ → M} {T₁ T₂ : ℝ} (hT₁ : 0 < T₁)
    (hT₂ : 0 < T₂) {N₁ N₂ : ℕ} {x y : M}
    (hd : ∀ i j, Apart (crvP g c C₁ T₁ N₁ i x) (crvP g c C₂ T₂ N₂ j y)) :
    ∃ n, Link μ (unitOrbit g c T₁ x) (unitOrbit g c T₂ y) n := by
  have hgs := piecewise_orb h hg
  refine exists_link h.interior h.volume (isLoop_unitOrbit hg.zero hc hT₁ (hgs T₁ x))
    (isLoop_unitOrbit hg.zero hc hT₂ (hgs T₂ y)) ?_
  have o1 := fun j => unitOrbit_mem (g := g) (c := c) (y := x)
    (S := {w' | ∀ t ∈ Icc (0 : ℝ) 1, w' ≠ crvP g c C₂ T₂ N₂ j y t}) hT₁
      (fun x y => (hc x y).1) (fun s hs t ht => hd (Sum.inr 0) j s hs t ht)
        fun s hs t ht => hd (Sum.inr 2) j s hs t ht
  intro s hs t ht e
  exact unitOrbit_mem (g := g) (c := c) (y := y)
    (S := {w' | unitOrbit g c T₁ x s ≠ w'}) hT₂ (fun x y => (hc x y).1)
      (fun t ht => o1 (Sum.inr 0) s hs t ht) (fun t ht => o1 (Sum.inr 2) s hs t ht) t ht e

/-- The functions `F p q` bound the linking numbers of the random loops `X p` and `Y q`. -/
structure Bounds {S S' Z : Type*} [MeasurableSpace Z] (μ : ThreeForm I M) (P : Measure Z)
    (X : S → Z → ℝ → M) (Y : S' → Z → ℝ → M) (C : ℝ≥0∞) (F : S → S' → Z × Z → ℝ≥0∞) : Prop where
  meas : ∀ p q, Measurable (F p q)
  mean : ∀ p q, ∫⁻ v, F p q v ∂(P.prod P) ≤ C
  link : ∀ p q v, ∀ n : ℤ, Link μ (X p v.1) (Y q v.2) n → ENNReal.ofReal |(n : ℝ)| ≤ F p q v

lemma exists_link_bounds {S S' Z : Type*} [MeasurableSpace Z] {P : Measure Z} [IsFiniteMeasure P]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) (hG : IsMetric G) {D : ℝ} {X a e : S → Z → ℝ → M}
    {Y b d : S' → Z → ℝ → M} (h : Mix G D P ν X a e) (h' : Mix G D P ν Y b d) :
    ∃ C F, C ≠ ⊤ ∧ Bounds μ P X Y C F := by
  obtain ⟨C, hC, f⟩ := mean_link hI hμ hν hG h h'
  choose F m i l using f
  exact ⟨C, F, hC, m, i, l⟩

/-- The unit loops through the random points. -/
def legs (g : ℝ → M → M) (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M)
    (p : Icc (0 : ℝ) 1) (w : M × M) : ℝ → M := legLoop g (cone k ρ (coo k 1 w.2)) p w.1

/-- The end loops through the random points. -/
def ends (g : ℝ → M → M) (c : M → M → ℝ → M) (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M)
    (T : ℝ) (w : M × M) : ℝ → M := errLoop c (cone k ρ (coo k 1 w.2)) (g T w.1) w.1

/-- The number of the unit loop, as a time in the unit interval. -/
def tmI {T : ℝ} (hT : 0 < T) (hn : (⌊T⌋₊ : ℝ) ≠ T) (i : ℕ) : Icc (0 : ℝ) 1 :=
  ⟨tm T ⌊T⌋₊ i, tm_mem (lt_of_le_of_ne (Nat.floor_le hT.le) hn) (Nat.lt_floor_add_one T).le i⟩

omit [IsFiniteMeasure ν] [BorelSpace M] in
/-- **The error for one pair of orbits.** -/
theorem error_point {P : Measure (M × M)} (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
    (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) (hc : ∀ x y, IsPath I (c x y) x y)
    {C₀ C₁ C₂ C₃ : ℝ≥0∞} {F₀ F₁ F₂ F₃} (f₀ : Bounds μ P (legs g k ρ) (legs g k ρ) C₀ F₀)
    (f₁ : Bounds μ P (legs g k ρ) (ends g c k ρ) C₁ F₁)
    (f₂ : Bounds μ P (ends g c k ρ) (legs g k ρ) C₂ F₂)
    (f₃ : Bounds μ P (ends g c k ρ) (ends g c k ρ) C₃ F₃) {T₁ T₂ : ℝ} (hT₁ : 0 < T₁)
    (hT₂ : 0 < T₂) (hn₁ : (⌊T₁⌋₊ : ℝ) ≠ T₁) (hn₂ : (⌊T₂⌋₊ : ℝ) ≠ T₂) {w p : M × M}
    (h1 : ∀ i j, Apart (crvP g c (cone k ρ (coo k 1 w.1)) T₁ ⌊T₁⌋₊ i p.1)
      (crvP g c (cone k ρ (coo k 1 w.2)) T₂ ⌊T₂⌋₊ j p.2)) {Λ : M × M → ℝ}
    (hΛ : ∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ (coo k 1 w.1)) 1 p.1)
      (legLoop g (cone k ρ (coo k 1 w.2)) 1 p.2) n → Λ p = n) {n : ℤ}
    (hn : Link μ (unitOrbit g c T₁ p.1) (unitOrbit g c T₂ p.2) n) :
    ENNReal.ofReal |(n : ℝ) - ∑ i ∈ Finset.range ⌊T₁⌋₊, ∑ j ∈ Finset.range ⌊T₂⌋₊,
      Λ (g (i : ℕ) p.1, g (j : ℕ) p.2)| ≤ errR (fun i => Prod.map (g i) id)
        (fun i j => F₀ (tmI hT₁ hn₁ i) (tmI hT₂ hn₂ j)) (fun i => F₁ (tmI hT₁ hn₁ i) T₂)
          (fun j => F₂ T₁ (tmI hT₂ hn₂ j)) (F₃ T₁ T₂) ⌊T₁⌋₊ ⌊T₂⌋₊ ((p.1, w.1), (p.2, w.2)) := by
  have a₁ := lt_of_le_of_ne (Nat.floor_le hT₁.le) hn₁
  have a₂ := lt_of_le_of_ne (Nat.floor_le hT₂.le) hn₂
  have hcn := isPath_cone hk hρ
  have k₀ : ∀ i ≤ ⌊T₁⌋₊, ∀ j ≤ ⌊T₂⌋₊, ∀ m : ℤ,
      Link μ (legLoop g (cone k ρ (coo k 1 w.1)) (tm T₁ ⌊T₁⌋₊ i) (g i p.1))
        (legLoop g (cone k ρ (coo k 1 w.2)) (tm T₂ ⌊T₂⌋₊ j) (g j p.2)) m →
            ENNReal.ofReal |(m : ℝ)| ≤
          F₀ (tmI hT₁ hn₁ i) (tmI hT₂ hn₂ j) ((g i p.1, w.1), (g j p.2, w.2)) := fun i _ j _ m hm =>
    f₀.link (tmI hT₁ hn₁ i) (tmI hT₂ hn₂ j) ((g i p.1, w.1), (g j p.2, w.2)) m hm
  have k₁ : ∀ i ≤ ⌊T₁⌋₊, ∀ m : ℤ,
      Link μ (legLoop g (cone k ρ (coo k 1 w.1)) (tm T₁ ⌊T₁⌋₊ i) (g i p.1))
        (errLoop c (cone k ρ (coo k 1 w.2)) (g T₂ p.2) p.2) m → ENNReal.ofReal |(m : ℝ)| ≤
          F₁ (tmI hT₁ hn₁ i) T₂ ((g i p.1, w.1), (p.2, w.2)) := fun i _ m hm =>
    f₁.link (tmI hT₁ hn₁ i) T₂ ((g i p.1, w.1), (p.2, w.2)) m hm
  have k₂ : ∀ j ≤ ⌊T₂⌋₊, ∀ m : ℤ,
      Link μ (errLoop c (cone k ρ (coo k 1 w.1)) (g T₁ p.1) p.1)
        (legLoop g (cone k ρ (coo k 1 w.2)) (tm T₂ ⌊T₂⌋₊ j) (g j p.2)) m →
            ENNReal.ofReal |(m : ℝ)| ≤
          F₂ T₁ (tmI hT₂ hn₂ j) ((p.1, w.1), (g j p.2, w.2)) := fun j _ m hm =>
    f₂.link T₁ (tmI hT₂ hn₂ j) ((p.1, w.1), (g j p.2, w.2)) m hm
  have k₃ : ∀ m : ℤ, Link μ (errLoop c (cone k ρ (coo k 1 w.1)) (g T₁ p.1) p.1)
        (errLoop c (cone k ρ (coo k 1 w.2)) (g T₂ p.2) p.2) m → ENNReal.ofReal |(m : ℝ)| ≤
          F₃ T₁ T₂ ((p.1, w.1), (p.2, w.2)) := fun m hm =>
    f₃.link T₁ T₂ ((p.1, w.1), (p.2, w.2)) m hm
  have kΛ : ∀ u v, ∀ m : ℤ, Link μ (legLoop g (cone k ρ (coo k 1 w.1)) 1 u)
      (legLoop g (cone k ρ (coo k 1 w.2)) 1 v) m → (fun u v => Λ (u, v)) u v = m :=
    fun u v m hm => hΛ (u, v) m hm
  have key := split_paths h.interior h.volume hg.zero (flow_add_manifold h hg) (piecewise_orb h hg)
      hc
    (hcn _) (hcn _) hT₁ hT₂ a₁ a₂ h1 hn kΛ k₀ k₁ k₂ k₃
  unfold errR
  exact key

variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ)
  (hg : IsFlow ξ g) (hG : IsMetric G) (hc : IsGeodesicSystem G c)
  {π : Measure M} [IsProbabilityMeasure π] {C : ℝ≥0∞} (hC : C ≠ ⊤) (hπ : Rand ν k 1 C π)

include hk hρ hν h hg hG hc hC hπ

/-- **The error is at most `C (1 + S + T)` in the mean** over the orbits and the cone points. -/
theorem geodesic_error : ∃ K : ℝ≥0∞, K ≠ ⊤ ∧ ∀ T₁ T₂ : ℝ, 0 < T₁ → 0 < T₂ →
    (⌊T₁⌋₊ : ℝ) ≠ T₁ → (⌊T₂⌋₊ : ℝ) ≠ T₂ →
    (∀ᵐ p ∂(ν.prod ν), Apart (c (g T₁ p.1) p.1) (c (g T₂ p.2) p.2)) →
      ∃ Φ : M × M → ℝ≥0∞, Measurable Φ ∧
        ∫⁻ w, Φ w ∂(π.prod π) ≤ K * ENNReal.ofReal (1 + T₁ + T₂) ∧
        ∀ᵐ w ∂(π.prod π), coo k 1 w.1 ≠ coo k 1 w.2 ∧ ∀ Λ : M × M → ℝ,
          (∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ (coo k 1 w.1)) 1 p.1)
            (legLoop g (cone k ρ (coo k 1 w.2)) 1 p.2) n → Λ p = n) →
          ∀ N : M × M → ℝ, (∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ, Link μ (unitOrbit g c T₁ p.1)
            (unitOrbit g c T₂ p.2) n → N p = n) →
          n1 (ν.prod ν) (fun p => N p - orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ
            (T₁, T₂) p) ≤ Φ w := by
  have hI := h.interior
  have hμ := h.volume
  have pr := flow_pres h hν hg
  obtain ⟨D, hD0, hD⟩ := geodesic_bounded (ν := ν) hI hG hk hρ hc
  have X := mix_leg (G := G) hk hρ hμ hν h hg hC hπ hD0
  have Y := mix_err hk hρ hμ hν h hg hC hπ hG hc hD
  obtain ⟨C₀, F₀, hC₀, f₀⟩ := exists_link_bounds hI hμ hν hG X X
  obtain ⟨C₁, F₁, hC₁, f₁⟩ := exists_link_bounds hI hμ hν hG X Y
  obtain ⟨C₂, F₂, hC₂, f₂⟩ := exists_link_bounds hI hμ hν hG Y X
  obtain ⟨C₃, F₃, hC₃, f₃⟩ := exists_link_bounds hI hμ hν hG Y Y
  clear X Y
  refine ⟨C₀ + C₁ + C₂ + C₃, by finiteness, fun T₁ T₂ hT₁ hT₂ hn₁ hn₂ bb => ?_⟩
  have hγ : ∀ i : ℕ, MeasurePreserving (Prod.map (g i) id) (ν.prod π) (ν.prod π) := fun i =>
    (pr i).prod (MeasurePreserving.id π)
  obtain ⟨hR, iR⟩ := mean_errR hγ (fun i j => f₀.meas (tmI hT₁ hn₁ i) (tmI hT₂ hn₂ j))
    (fun i => f₁.meas (tmI hT₁ hn₁ i) T₂) (fun j => f₂.meas T₁ (tmI hT₂ hn₂ j)) (f₃.meas T₁ T₂)
      (fun i j => f₀.mean _ _) (fun i => f₁.mean _ _) (fun j => f₂.mean _ _) (f₃.mean _ _)
        (Nat.floor_le hT₁.le) (Nat.floor_le hT₂.le)
  obtain ⟨mΦ, iΦ⟩ := lintegral_four (ν := ν) (π := π) hR
  refine ⟨_, mΦ, iΦ.trans_le iR, ?_⟩
  filter_upwards [ae_apart_random hk hρ hν h hg hc.path hc.measurable hC hπ bb ⌊T₁⌋₊ ⌊T₂⌋₊]
    with w ⟨hne, hap⟩
  refine ⟨hne, fun Λ hΛ N hN => ?_⟩
  refine lintegral_mono_ae ?_
  have it : ∀ (n : ℕ) x, (g 1)^[n] x = g n x := fun n x => by
    rw [← flow_iterate h hg, mul_one]
  have hs : ∀ p, orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ (T₁, T₂) p =
      ∑ i ∈ Finset.range ⌊T₁⌋₊, ∑ j ∈ Finset.range ⌊T₂⌋₊,
        Λ (g (i : ℕ) p.1, g (j : ℕ) p.2) := fun p => by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Prod.map_iterate, Prod.map_iterate, Function.iterate_id, Function.iterate_id]
    exact congrArg Λ (Prod.ext (it i p.1) (it j p.2))
  filter_upwards [hap, hN] with p h1 h2
  obtain ⟨n, hn⟩ := exists_link_orbits h hg hc.path hT₁ hT₂ h1
  rw [Real.enorm_eq_ofReal_abs, h2 n hn, hs]
  exact error_point hk hρ h hg hc.path f₀ f₁ f₂ f₃ hT₁ hT₂ hn₁ hn₂ h1 hΛ hn

end

end MathlibExt.KhesinClosed
