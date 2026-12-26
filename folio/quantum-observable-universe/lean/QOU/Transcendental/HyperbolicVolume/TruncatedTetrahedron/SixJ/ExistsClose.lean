import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.AbsTermPosAndLog
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.EventuallyRanges
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsFactorialGrowth
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SqSumSubTriSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoHalfSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoQuadSum

/-!
# The terms follow the phase function

Archimedean step: T3 exists_close

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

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
    refine key _ _ hz2 (by linarith [x1 0, show 1 < triSum θ 0 from (hθ.2 0).1]) x3 ?_
    push_cast
    rw [add_div, hηπ, abs_lt]
    have : (0 : ℝ) < 1 / n := by positivity
    constructor <;> linarith
  have k1 : ∀ i, |π / n * log (regFact n (z - halfSum (c n ∘ triple i))) +
      Lob (π * (x - triSum θ i))| ≤ δ / 8 := by
    intro i
    refine key _ _ (by omega) (by linarith [x1 i]) (by
      linarith [show 1 < triSum θ i from (hθ.2 i).1]) ?_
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

end QOU.HyperbolicVolume.TruncatedTetrahedron
