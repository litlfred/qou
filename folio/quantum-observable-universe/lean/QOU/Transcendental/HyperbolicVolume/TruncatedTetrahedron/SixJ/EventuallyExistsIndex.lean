import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.EventuallyRanges
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoHalfSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoQuadSum

/-!
# Points of the interval are close to indices

Archimedean step: T3 eventually_exists_index

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- Every point of the interval is close to an index of the sum. -/
theorem eventually_exists_index (hθ : IsHyperbolicType θ)
    (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {ε x : ℝ} (hε : 0 < ε)
    (hx : x ∈ racahInterval θ) :
    ∀ᶠ n : ℕ in atTop, ∃ z ∈ racahRange (c n), z + 1 < 2 * n ∧ |(z : ℝ) / n - x| < ε := by
  obtain ⟨x1, x2, x3⟩ := hx
  have hx0 : 0 ≤ x := by linarith [x1 0, show 1 < triSum θ 0 from (hθ.2 0).1]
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

end QOU.HyperbolicVolume.TruncatedTetrahedron
