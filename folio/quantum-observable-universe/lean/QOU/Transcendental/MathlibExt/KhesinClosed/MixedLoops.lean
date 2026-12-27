import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLegs

/-!
# The loops of an orbit that is closed by a shortest geodesic

The unit loops and the end loops of the orbits, for a system of shortest geodesics and a random
point of a chart, consist of shortest geodesics of bounded length and of curves that are spread out
over the manifold (`mix_leg`, `mix_err`).

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal Matrix
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

/-! ### The swing of joined curves -/

lemma turnJ_homog (E v : R3) (c : ℝ) : turnJ E (c • v) = ENNReal.ofReal |c| * turnJ E v := by
  rcases le_total 0 c with h | h
  · rw [turnJ_smul h, abs_of_nonneg h]
  · have h1 : turnJ E (c • v) = turnJ E ((-c) • v) := by
      unfold turnJ
      rw [neg_smul, norm_neg, map_neg, norm_neg]
    rw [h1, turnJ_smul (by linarith), abs_of_nonpos h]

lemma swing_jn {M : Type*} [TopologicalSpace M] (k : OpenPartialHomeomorph M R3) (r : ℝ)
    (a b : ℝ → M) (q : R3) : swing k r (jn a b) q = swing k r a q + swing k r b q := by
  have hF : Homog fun (x : M) (v : R3) => (chartCBall k (r + 1)).indicator (fun x =>
      turnJ (k x - q) v) x := fun x c v => by
    by_cases h : x ∈ chartCBall k (r + 1)
    · simp only [indicator_of_mem h]; exact turnJ_homog _ _ _
    · simp only [indicator_of_notMem h, mul_zero]
  exact lineL_jn hF a b

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

/-- A constant path is shortest. -/
lemma shortest_const {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (G : Metric2 I M) (x : M) :
    Shortest G (fun _ => x) x x ∧ curveLength G (fun _ => x) = 0 := by
  have h1 : ∀ t : ℝ, len G x (vel (I := I) (fun _ : ℝ => x) t) = 0 := fun t => by
    have h2 : vel (I := I) (fun _ : ℝ => x) t = 0 := by
      unfold vel; rw [mfderiv_const]; rfl
    rw [h2, len, map_zero, Real.sqrt_zero]
  have h3 : curveLength G (fun _ => x) = 0 := by
    unfold curveLength; simp [h1]
  refine ⟨⟨⟨rfl, rfl, ∅, fun _ _ _ _ _ _ => contMDiffOn_const⟩, fun a _ => ?_, ?_⟩, h3⟩
  · rw [h3]; exact bot_le
  · exact Eventually.of_forall fun t _ => by rw [h3, h1, ENNReal.ofReal_zero]

variable {M : Type u} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z : Type*} [MeasurableSpace Z] {P : Measure Z} {ν : Measure M} {S : Type*} {G : Metric2 I M}
  {D : ℝ} {a c : S → Z → ℝ → M}

/-- Loops that are spread out. -/
lemma Mix.of_scatter (ha : Scatter I P ν a) (hl : ∀ p z, a p z 1 = a p z 0) (hD : 0 ≤ D) :
    Mix G D P ν a a fun p z _ => a p z 0 where
  loops := by
    refine ⟨?_, fun ℓ hℓ => ?_, fun ε hε => ?_⟩
    · rintro _ ⟨p, z, rfl⟩; exact ⟨ha.smooth p z, hl p z⟩
    · obtain ⟨C, hC, h⟩ := ha.speed ℓ hℓ
      refine ⟨C, hC, ?_⟩
      rintro _ ⟨p, z, rfl⟩; exact h p z
    · obtain ⟨δ, hδ, h⟩ := ha.equi ε hε
      refine ⟨δ, hδ, ?_⟩
      rintro _ ⟨p, z, rfl⟩; exact h p z
  meas := ha.meas
  scat := ha
  geo := fun p z => ⟨_, _, (shortest_const G _).1⟩
  short := fun p z => by rw [(shortest_const G _).2]; exact hD
  geo_meas := fun p _ _ => ha.meas p 0 ⟨le_rfl, zero_le_one⟩
  sub := fun p z s _ => ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩
  dG_le := fun k R p z e => le_add_self
  swing_le := fun k r p z q => le_add_self

/-- Loops with a geodesic part and a spread out part. -/
lemma Mix.of_jn [CompactSpace M] [IsManifold I ∞ M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hG : IsMetric G)
    (ha : Scatter I P ν a) (hc : ∀ p z, ∃ x y, Shortest G (c p z) x y)
    (hs : ∀ p z, (curveLength G (c p z)).toReal ≤ D)
    (hm : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => c p z t)
    (h1 : ∀ p z, c p z 1 = a p z 0) (h2 : ∀ p z, a p z 1 = c p z 0) :
    Mix G D P ν (fun p z => jn (c p z) (a p z)) a c where
  loops := by
    refine ⟨?_, fun ℓ hℓ => ?_, ?_⟩
    · rintro _ ⟨p, z, rfl⟩
      obtain ⟨x, y, h⟩ := hc p z
      refine ⟨piecewiseC1_jn h.path.2.2 (ha.smooth p z) (h1 p z), ?_⟩
      rw [jn_right (h1 p z) (by norm_num), jn_left _ _ (by norm_num), mul_zero, ← h2 p z]
      norm_num
    · obtain ⟨C, hC, h⟩ := ha.speed ℓ hℓ
      obtain ⟨C', hC', h'⟩ := Shortest.speed_le hI hG hℓ D
      refine ⟨2 * (C' + C), by positivity, ?_⟩
      rintro _ ⟨p, z, rfl⟩
      obtain ⟨x, y, h3⟩ := hc p z
      exact speed_jn hℓ h3.path.2.2 (ha.smooth p z) hC' hC (h' _ _ _ h3 (hs p z)) (h p z)
    · intro ε hε
      obtain ⟨δ, hδ, h⟩ := equi_jn (J := S × Z) (a := fun j => c j.1 j.2)
        (b := fun j => a j.1 j.2) (fun ε hε => by
          obtain ⟨η, hη, h⟩ := geodesic_equi hI hG D hε
          refine ⟨η, hη, fun j => ?_⟩
          obtain ⟨x, y, h3⟩ := hc j.1 j.2
          exact h _ _ _ h3 (hs j.1 j.2))
        (fun ε hε => (ha.equi ε hε).imp fun δ h => ⟨h.1, fun j => h.2 j.1 j.2⟩)
        (fun j => h1 j.1 j.2) ε hε
      refine ⟨δ, hδ, ?_⟩
      rintro _ ⟨p, z, rfl⟩; exact h (p, z)
  meas := fun p t ht => by
    rcases le_or_gt t (1 / 2) with h1 | h1
    · simp_rw [jn_left _ _ h1]
      exact hm p _ ⟨by linarith [ht.1], by linarith⟩
    · simp_rw [jn, if_neg (not_le.2 h1)]
      exact ha.meas p _ ⟨by linarith, by linarith [ht.2]⟩
  scat := ha
  geo := hc
  short := hs
  geo_meas := hm
  sub := fun p z s hs => ⟨s / 2, ⟨by linarith [hs.1], by linarith [hs.2]⟩, by
    rw [jn_left _ _ (by linarith [hs.2]), mul_div_cancel₀ _ two_ne_zero]⟩
  dG_le := fun k R p z e => (dG_jn_left _ _ _).le
  swing_le := fun k r p z q => (swing_jn _ _ _ _ _).le

/-! ### The loops of the orbits -/

variable [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {c' : M → M → ℝ → M}

omit [MeasurableSpace M] [CompactSpace M] [BorelSpace M] [IsManifold I ∞ M] in
lemma geodesic_shortest [MeasurableSpace M] (hc : IsGeodesicSystem G c') (x y : M) :
    Shortest G (c' x y) x y := ⟨hc.path x y, hc.shortest x y, hc.speed x y⟩

omit [IsManifold I ∞ M] [CompactSpace M] in
/-- The geodesics have bounded length. -/
lemma geodesic_bounded [IsManifold I ∞ M] [CompactSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hG : IsMetric G)
    (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hc : IsGeodesicSystem G c') :
    ∃ D : ℝ, 0 ≤ D ∧ ∀ x y, (curveLength G (c' x y)).toReal ≤ D := by
  have h1 := isPathSystem_midPath (ν := ν) hI hk hρ 0 0
  obtain ⟨C, hC, h2⟩ := h1.bounded G hG
  exact ⟨C.toReal, ENNReal.toReal_nonneg, fun x y => ENNReal.toReal_mono hC
    ((hc.shortest x y _ (h1.path x y)).trans (h2 x y))⟩

variable {π : Measure M} [IsProbabilityMeasure π] {C : ℝ≥0∞} [IsFiniteMeasure ν]
  (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
  (hC : C ≠ ⊤) (hπ : Rand ν k 1 C π)

include hk hρ hμ hν h hg hC hπ

/-- **The unit loops.** -/
theorem mix_leg (hD : 0 ≤ D) : Mix G D (ν.prod π) ν
    (fun (p : Icc (0 : ℝ) 1) (w : M × M) => legLoop g (cone k ρ (coo k 1 w.2)) p w.1)
    (fun (p : Icc (0 : ℝ) 1) (w : M × M) => legLoop g (cone k ρ (coo k 1 w.2)) p w.1)
    fun p w _ => legLoop g (cone k ρ (coo k 1 w.2)) p w.1 0 :=
  Mix.of_scatter (scatter_leg hk hρ h.interior hμ hν h hg hC hπ) (fun _ _ =>
    legLoop_closed hg.zero (fun x => (isPath_cone hk hρ _ x).1) _ _) hD

/-- **The end loops.** -/
theorem mix_err (hG : IsMetric G) (hc : IsGeodesicSystem G c')
    (hD : ∀ x y, (curveLength G (c' x y)).toReal ≤ D) : Mix G D (ν.prod π) ν
    (fun (T : ℝ) (w : M × M) => errLoop c' (cone k ρ (coo k 1 w.2)) (g T w.1) w.1)
    (fun (T : ℝ) (w : M × M) => jn (cone k ρ (coo k 1 w.2) w.1)
      (rev 1 (cone k ρ (coo k 1 w.2) (g T w.1))))
    fun T w => c' (g T w.1) w.1 := by
  have hcn := isPath_cone hk hρ
  have gm : ∀ T, Measurable (g T) := fun T => (flow_pres h hν hg T).measurable
  refine Mix.of_jn h.interior hG (scatter_end hk hρ h.interior hμ hν h hg hC hπ)
    (fun T w => ⟨_, _, geodesic_shortest hc _ _⟩) (fun T w => hD _ _) (fun T t _ => ?_)
      (fun T w => ?_) fun T w => ?_
  · exact hc.measurable.comp ((((gm T).comp measurable_fst).prodMk measurable_fst).prodMk
      measurable_const)
  · rw [(hc.path _ _).2.1, jn_left _ _ (by norm_num), mul_zero, (hcn _ _).1]
  · rw [(hc.path _ _).1, jn_right _ (by norm_num), rev]
    · norm_num [(hcn _ _).1]
    · rw [(hcn _ _).2.1, rev, sub_zero, (hcn _ _).2.1]

end

end MathlibExt.KhesinClosed
