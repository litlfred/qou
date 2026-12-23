import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJPhase

/-!
# The growth of the sum in the 6j-symbol

Archimedean step: T3 tendsto_log_racah

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

theorem one_lt_triSum (h : IsHyperbolicType θ) (i : Fin 4) : 1 < triSum θ i := (h.2 i).1

theorem absTerm_pos_and_log {n : ℕ} {c : Fin 6 → ℕ} {z : ℕ}
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n) (hz : z ∈ racahRange c)
    (hz2 : z + 1 < 2 * n) : 0 < absTerm n c z ∧
      π / n * log (absTerm n c z) = π / n * log (regFact n (z + 1)) -
        ∑ i, π / n * log (regFact n (z - halfSum (c ∘ triple i))) -
          ∑ i, π / n * log (regFact n (quadSum c i - z)) := by
  obtain ⟨-, a, b⟩ := Finset.mem_filter.1 hz
  have p0 := regFact_pos hz2
  have p1 : ∀ i, 0 < regFact n (z - halfSum (c ∘ triple i)) := fun i =>
    regFact_pos (by have := h2 i 0; have := b 0; omega)
  have p2 : ∀ i, 0 < regFact n (quadSum c i - z) := fun i =>
    regFact_pos (by have := h2 0 i; have := a 0; omega)
  have q1 := Finset.prod_pos fun i (_ : i ∈ Finset.univ) => p1 i
  have q2 := Finset.prod_pos fun i (_ : i ∈ Finset.univ) => p2 i
  refine ⟨div_pos p0 (mul_pos q1 q2), ?_⟩
  rw [absTerm, log_div p0.ne' (mul_pos q1 q2).ne', log_mul q1.ne' q2.ne',
    log_prod _ _ fun i _ => (p1 i).ne', log_prod _ _ fun i _ => (p2 i).ne', ← Finset.mul_sum,
    ← Finset.mul_sum]
  ring

/-- **The terms follow the phase function**, uniformly. -/
theorem exists_close (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ε > 0, ∀ᶠ n : ℕ in atTop, ∀ z ∈ racahRange (c n), z + 1 < 2 * n →
      ∀ x ∈ racahInterval θ, |(z : ℝ) / n - x| < ε →
        |π / n * log (absTerm n (c n) z) - phase θ x| ≤ δ := by
  obtain ⟨e, he, H⟩ := exists_factorial_growth
  obtain ⟨η, hη, huc⟩ := Metric.uniformContinuousOn_iff.1
    ((isCompact_Icc (a := 0) (b := 2 * π)).uniformContinuousOn_of_continuous
      IdealTetrahedronConcavity.continuous_Lob.continuousOn) (δ / 16) (by positivity)
  have hε : 0 < η / (2 * π) := by positivity
  have t1 : ∀ i, ∀ᶠ n : ℕ in atTop,
      |(halfSum (c n ∘ triple i) : ℝ) / n - triSum θ i| < η / (2 * π) := fun i =>
    (Metric.tendsto_nhds.1 (tendsto_halfSum hc h i)) _ hε
  have t2 : ∀ i, ∀ᶠ n : ℕ in atTop,
      |(quadSum (c n) i : ℝ) / n - sqSum θ i| < η / (2 * π) := fun i =>
    (Metric.tendsto_nhds.1 (tendsto_quadSum hc h i)) _ hε
  refine ⟨η / (2 * π), hε, ?_⟩
  filter_upwards [H, eventually_ranges hθ hc h, eventually_all.2 t1, eventually_all.2 t2,
    tendsto_one_div_atTop_nhds_zero_nat.eventually_lt_const hε,
    he.eventually_lt_const (by positivity : (0 : ℝ) < δ / 16)]
    with n H ⟨hn, h1, h1', h2, h3⟩ t1 t2 t3 he z hz hz2 x hx hzx
  obtain ⟨-, a, b⟩ := Finset.mem_filter.1 hz
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  -- one factorial
  have key : ∀ (k : ℕ) (y : ℝ), k < 2 * n → 0 ≤ y → y ≤ 2 → |(k : ℝ) / n - y| < η / π →
      |π / n * log (regFact n k) + Lob (π * y)| ≤ δ / 8 := by
    intro k y hk hy0 hy2 hky
    have m1 : π * k / n ∈ Set.Icc 0 (2 * π) := by
      refine ⟨by positivity, ?_⟩
      rw [div_le_iff₀ hn0]
      have : (k : ℝ) ≤ 2 * n := by exact_mod_cast hk.le
      nlinarith [pi_pos]
    have m2 : π * y ∈ Set.Icc 0 (2 * π) := ⟨by positivity, by nlinarith [pi_pos]⟩
    have d := huc _ m1 _ m2 (by
      rw [Real.dist_eq, mul_div_assoc, ← mul_sub, abs_mul, abs_of_pos pi_pos, mul_comm]
      exact (lt_div_iff₀ pi_pos).1 hky)
    rw [Real.dist_eq] at d
    have := H k hk
    rw [abs_le] at this ⊢
    rw [abs_lt] at d
    constructor <;> linarith [d.1, d.2, this.1, this.2]
  have hηπ : η / π = η / (2 * π) + η / (2 * π) := by field_simp; ring
  obtain ⟨x1, x2, x3⟩ := hx
  have hxz := abs_lt.1 hzx
  have k0 : |π / n * log (regFact n (z + 1)) + Lob (π * x)| ≤ δ / 8 := by
    refine key _ _ hz2 (by linarith [x1 0, one_lt_triSum hθ 0]) x3 ?_
    push_cast
    rw [add_div, hηπ, abs_lt]
    have : (0 : ℝ) < 1 / n := by positivity
    constructor <;> linarith
  have k1 : ∀ i, |π / n * log (regFact n (z - halfSum (c n ∘ triple i))) +
      Lob (π * (x - triSum θ i))| ≤ δ / 8 := by
    intro i
    refine key _ _ (by omega) (by linarith [x1 i]) (by
      linarith [one_lt_triSum hθ i]) ?_
    rw [Nat.cast_sub (a i), sub_div, hηπ, abs_lt]
    have := abs_lt.1 (t1 i)
    constructor <;> linarith
  have k2 : ∀ i, |π / n * log (regFact n (quadSum (c n) i - z)) +
      Lob (π * (sqSum θ i - x))| ≤ δ / 8 := by
    intro i
    refine key _ _ (by have := h2 0 i; have := a 0; omega) (by linarith [x2 i]) (by
      linarith [(sqSum_sub_triSum hθ 0 i).2, x1 0]) ?_
    rw [Nat.cast_sub (b i), sub_div, hηπ, abs_lt]
    have := abs_lt.1 (t2 i)
    constructor <;> linarith
  rw [(absTerm_pos_and_log h2 hz hz2).2, phase]
  simp only [Fin.sum_univ_four, Fin.sum_univ_three]
  have u0 := abs_le.1 k0
  have u1 := abs_le.1 (k1 0)
  have u2 := abs_le.1 (k1 1)
  have u3 := abs_le.1 (k1 2)
  have u4 := abs_le.1 (k1 3)
  have u5 := abs_le.1 (k2 0)
  have u6 := abs_le.1 (k2 1)
  have u7 := abs_le.1 (k2 2)
  rw [abs_le]
  constructor <;> linarith [u0.1, u0.2, u1.1, u1.2, u2.1, u2.2, u3.1, u3.2, u4.1, u4.2, u5.1, u5.2,
    u6.1, u6.2, u7.1, u7.2]

/-- Every index of the sum is close to the interval. -/
theorem eventually_exists_mem (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ z ∈ racahRange (c n), z + 1 < 2 * n →
      ∃ x ∈ racahInterval θ, |(z : ℝ) / n - x| < ε := by
  obtain ⟨i, j, hI, hij⟩ := exists_racahInterval_eq hθ
  filter_upwards [(Metric.tendsto_nhds.1 (tendsto_halfSum hc h i)) _ hε,
    (Metric.tendsto_nhds.1 (tendsto_quadSum hc h j)) _ hε, eventually_gt_atTop 0]
    with n t1 t2 hn z hz hz2
  obtain ⟨-, a, b⟩ := Finset.mem_filter.1 hz
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Real.dist_eq, abs_lt] at t1 t2
  have a' : (halfSum (c n ∘ triple i) : ℝ) / n ≤ z / n := by
    gcongr
    exact a i
  have b' : (z : ℝ) / n ≤ quadSum (c n) j / n := by
    gcongr
    exact b j
  have d : (z : ℝ) / n < 2 := by
    rw [div_lt_iff₀ hn0]
    exact_mod_cast (by omega : z < 2 * n)
  rw [hI]
  refine ⟨max (triSum θ i) (min (z / n) (min (sqSum θ j) 2)),
    ⟨le_max_left _ _, max_le hij.le (min_le_right _ _)⟩, ?_⟩
  rw [abs_lt]
  rcases max_cases (triSum θ i) (min ((z : ℝ) / n) (min (sqSum θ j) 2)) with ⟨e, q⟩ | ⟨e, q⟩ <;>
  rcases min_cases ((z : ℝ) / n) (min (sqSum θ j) 2) with ⟨e', q'⟩ | ⟨e', q'⟩ <;>
  rcases min_cases (sqSum θ j) 2 with ⟨e'', q''⟩ | ⟨e'', q''⟩ <;>
  rw [e] <;> constructor <;> linarith

/-- Every point of the interval is close to an index of the sum. -/
theorem eventually_exists_index (hθ : IsHyperbolicType θ)
    (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {ε x : ℝ} (hε : 0 < ε)
    (hx : x ∈ racahInterval θ) :
    ∀ᶠ n : ℕ in atTop, ∃ z ∈ racahRange (c n), z + 1 < 2 * n ∧ |(z : ℝ) / n - x| < ε := by
  obtain ⟨x1, x2, x3⟩ := hx
  have hx0 : 0 ≤ x := by linarith [x1 0, one_lt_triSum hθ 0]
  filter_upwards [eventually_all.2 fun i => (Metric.tendsto_nhds.1 (tendsto_halfSum hc h i)) _ hε,
    eventually_all.2 fun i => (Metric.tendsto_nhds.1 (tendsto_quadSum hc h i)) _ hε,
    eventually_ranges hθ hc h,
    (tendsto_const_div_atTop_nhds_zero_nat (2 : ℝ)).eventually_lt_const hε]
    with n t1 t2 ⟨hn, _, h1', _, _⟩ t3
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  obtain ⟨i, hi⟩ := Finite.exists_max fun i => halfSum (c n ∘ triple i)
  obtain ⟨j, hj⟩ := Finite.exists_min fun j => quadSum (c n) j
  have hle := (sum_half (hc n)).2 i j
  have hi' := h1' i
  have T := t1 i
  have Q := t2 j
  rw [Real.dist_eq, abs_lt, sub_lt_iff_lt_add', div_lt_iff₀ hn0] at T
  rw [Real.dist_eq, abs_lt, lt_sub_iff_add_lt, lt_div_iff₀ hn0] at Q
  rw [div_lt_iff₀ hn0] at t3
  have f1 := Nat.floor_le (by positivity : 0 ≤ x * n)
  have f2 := Nat.lt_floor_add_one (x * n)
  have g1 : (halfSum (c n ∘ triple i) : ℝ) < (x + ε) * n := by nlinarith [x1 i, T.2]
  have g2 : (x - ε) * n < (quadSum (c n) j : ℝ) := by nlinarith [x2 j, Q.1]
  have g3 : (x - ε) * n < ((2 * n - 2 : ℕ) : ℝ) := by
    rw [Nat.cast_sub (by omega)]
    push_cast
    nlinarith
  have g4 : (x - ε) * n < (⌊x * n⌋₊ : ℝ) := by nlinarith
  have g5 : (⌊x * n⌋₊ : ℝ) < (x + ε) * n := by nlinarith
  obtain ⟨z, z1, z2, z3, z4, z5⟩ : ∃ z : ℕ, halfSum (c n ∘ triple i) ≤ z ∧ z ≤ quadSum (c n) j ∧
      z + 1 < 2 * n ∧ ((z : ℝ) < (x + ε) * n) ∧ (x - ε) * n < z := by
    rcases le_total ⌊x * n⌋₊ (halfSum (c n ∘ triple i)) with r | r
    · exact ⟨_, le_rfl, hle, hi', g1, g4.trans_le (by exact_mod_cast r)⟩
    rcases le_total ⌊x * n⌋₊ (quadSum (c n) j) with s | s
    · rcases le_total ⌊x * n⌋₊ (2 * n - 2) with u | u
      · exact ⟨_, r, s, by omega, g5, g4⟩
      · exact ⟨2 * n - 2, by omega, by omega, by omega,
          lt_of_le_of_lt (by exact_mod_cast u) g5, g3⟩
    · rcases le_total (quadSum (c n) j) (2 * n - 2) with u | u
      · exact ⟨_, hle, le_rfl, by omega, lt_of_le_of_lt (by exact_mod_cast s) g5, g2⟩
      · exact ⟨2 * n - 2, by omega, by omega, by omega,
          lt_of_le_of_lt (by exact_mod_cast u.trans s) g5, g3⟩
  refine ⟨z, Finset.mem_filter.2 ⟨Finset.mem_range.2 (Nat.lt_succ_of_le (z2.trans (hj 0))),
    fun k => (hi k).trans z1, fun k => z2.trans (hj k)⟩, z3, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add', div_lt_iff₀ hn0, lt_div_iff₀ hn0]
  constructor <;> linarith

/-- **The sum in the `6j`-symbol grows at the rate given by the maximum of the phase
function.** -/
theorem tendsto_log_racah (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {x₀ : ℝ}
    (hx₀ : x₀ ∈ racahInterval θ) (hmax : IsMaxOn (phase θ) (racahInterval θ) x₀) :
    Tendsto (fun n : ℕ => π / n * log (∑ z ∈ racahRange (c n), absTerm n (c n) z)) atTop
      (𝓝 (phase θ x₀)) := by
  have e1 : ∀ (n : ℕ) (x : ℝ), 0 < n → (n : ℝ) / π * (π / n * x) = x := fun n x hn => by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    field_simp
  refine tendsto_log_sum (fun n z => absTerm_nonneg n (c n) z) ?_ (fun δ hδ => ?_) fun δ hδ => ?_
  · filter_upwards [eventually_ranges hθ hc h] with n ⟨hn, _, h1', h2, _⟩
    refine (Finset.card_filter_le _ _).trans ?_
    rw [Finset.card_range]
    have := h1' 0
    have := h2 0 0
    omega
  · obtain ⟨ε, hε, H⟩ := exists_close hθ hc h hδ
    filter_upwards [H, eventually_exists_mem hθ hc h hε, eventually_ranges hθ hc h]
      with n H H' ⟨hn, _, _, h2, _⟩ z hz
    rcases lt_or_ge (z + 1) (2 * n) with hz2 | hz2
    · obtain ⟨x, hx, hzx⟩ := H' z hz hz2
      have b := abs_le.1 (H z hz hz2 x hx hzx)
      have m : phase θ x ≤ phase θ x₀ := hmax hx
      rw [← log_le_iff_le_exp (absTerm_pos_and_log h2 hz hz2).1, ← e1 n (log _) (by omega)]
      gcongr
      linarith [b.2]
    · rw [absTerm, regFact_eq_zero (by omega) hz2, zero_div]
      exact (exp_pos _).le
  · obtain ⟨ε, hε, H⟩ := exists_close hθ hc h hδ
    filter_upwards [H, eventually_exists_index hθ hc h hε hx₀, eventually_ranges hθ hc h]
      with n H ⟨z, hz, hz2, hzx⟩ ⟨hn, _, _, h2, _⟩
    refine ⟨z, hz, ?_⟩
    have b := abs_le.1 (H z hz hz2 x₀ hx₀ hzx)
    rw [← le_log_iff_exp_le (absTerm_pos_and_log h2 hz hz2).1, ← e1 n (log _) (by omega)]
    gcongr
    linarith [b.1]

end QOU.HyperbolicVolume.TruncatedTetrahedron
