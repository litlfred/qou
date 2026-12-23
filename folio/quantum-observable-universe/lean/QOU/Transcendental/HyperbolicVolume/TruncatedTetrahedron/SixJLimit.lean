import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.RacahLimit

/-!
# The growth of the 6j-symbols, and what remains of Costantino's theorem

For `θ` of hyperbolic type and `bⁿ/n → θ`, the growth of the `6j`-symbols of `bⁿ` at `exp(2πi/n)`
converges to an explicit sum of Lobachevsky functions, `sixJRate θ x`, where `x` is the point at which
the phase function is largest. So Theorem 1.2 of the source is
equivalent to a statement of hyperbolic geometry alone: the truncated tetrahedron with the angles
`|2π(θᵢ - 1/2)|` exists and has volume `sixJRate θ x / 2`. This is the volume formula of Murakami and
Yano and of Ushijima, which the source cites and which is not proved here.

Archimedean step: T3 tendsto_growth

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Theorems 1.2, 2.5 and 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky QOU.FluidDynamics

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- **The growth rate of the `6j`-symbols**: the contribution of the four triangle coefficients and
twice the phase function at the point `x`, which is where that function is largest. -/
noncomputable def sixJRate (θ : Fin 6 → ℝ) (x : ℝ) : ℝ :=
  ∑ i, (Lob (π * triSum θ i) - ∑ j, Lob (π * (triSum θ i - 2 * θ (triple i j)))) +
    2 * phase θ x

theorem log_absSixJ {n : ℕ} (hn : 3 ≤ n) {c : Fin 6 → ℕ}
    (h1' : ∀ i, halfSum (c ∘ triple i) + 1 < 2 * n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) (hS : 0 < ∑ z ∈ racahRange c, absTerm n c z) :
    π / n * log (absSixJ n c) = 2 * (π / n * log (regFact n 1)) +
      ∑ i, (∑ j, π / n * log (regFact n (excess (c ∘ triple i) j)) -
        π / n * log (regFact n (halfSum (c ∘ triple i) + 1))) +
      2 * (π / n * log (∑ z ∈ racahRange c, absTerm n c z)) - 2 * (π * (log n / n)) := by
  have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hsin : regFact n 1 = 2 * sin (π / n) := by
    rw [regFact, Finset.prod_range_one, if_neg (by omega), abs_of_pos]
    · simp
    refine sin_pos_of_pos_of_lt_pi (by positivity) ?_
    rw [div_lt_iff₀ (by linarith)]
    push_cast
    nlinarith [pi_pos]
  have p0 : 0 < regFact n 1 := regFact_pos (by omega)
  have p1 : ∀ i j, 0 < regFact n (excess (c ∘ triple i) j) := fun i j =>
    regFact_pos (by have := h3 i j; omega)
  have p2 : ∀ i, 0 < regFact n (halfSum (c ∘ triple i) + 1) := fun i => regFact_pos (h1' i)
  have p3 : ∀ i, 0 < ∏ j, regFact n (excess (c ∘ triple i) j) := fun i =>
    Finset.prod_pos fun j _ => p1 i j
  have p4 := Finset.prod_pos fun i (_ : i ∈ Finset.univ) => div_pos (p3 i) (p2 i)
  rw [absSixJ, ← hsin, log_div (by positivity) (by positivity), log_mul (by positivity)
    (by positivity), log_mul (by positivity) p4.ne', log_pow, log_pow, log_pow,
    log_prod _ _ fun i _ => (div_pos (p3 i) (p2 i)).ne',
    Finset.sum_congr rfl fun i _ => by
      rw [log_div (p3 i).ne' (p2 i).ne', log_prod _ _ fun j _ => (p1 i j).ne']]
  simp only [← Finset.mul_sum, ← mul_sub]
  push_cast
  ring

/-- **The growth of the `6j`-symbols** of hyperbolic type at `exp(2πi/n)` is `sixJRate θ x`, where
`x` is the point of `racahInterval θ` at which the phase function is largest.
Cited result: arxiv-math-0611399v4#theorem:1.2 (part; missing: the volume formula for truncated
tetrahedra) -/
theorem tendsto_growth (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {x : ℝ}
    (hx : x ∈ racahInterval θ) (hmax : IsMaxOn (phase θ) (racahInterval θ) x) :
    Tendsto (fun n => growth n (c n)) atTop (𝓝 (sixJRate θ x)) := by
  have hr := eventually_ranges hθ hc h
  have hone : Tendsto (fun n : ℕ => (1 : ℝ) / n) atTop (𝓝 0) :=
    tendsto_one_div_atTop_nhds_zero_nat
  have l0 : Tendsto (fun n : ℕ => π / n * log (regFact n 1)) atTop (𝓝 0) := by
    have := tendsto_log_regFact (k := fun _ => 1) (κ := 0)
      ((eventually_ge_atTop 1).mono fun n hn => by show 1 < 2 * n; omega) (by simpa using hone)
    simpa using this
  have l1 : ∀ i j, Tendsto (fun n : ℕ => π / n * log (regFact n (excess (c n ∘ triple i) j)))
      atTop (𝓝 (-Lob (π * (triSum θ i - 2 * θ (triple i j))))) := fun i j =>
    tendsto_log_regFact (hr.mono fun n hn => by have := hn.2.2.2.2 i j; omega)
      (tendsto_excess hc h i j)
  have l2 : ∀ i, Tendsto (fun n : ℕ => π / n * log (regFact n (halfSum (c n ∘ triple i) + 1)))
      atTop (𝓝 (-Lob (π * triSum θ i))) := fun i =>
    tendsto_log_regFact (hr.mono fun n hn => hn.2.2.1 i) (by
      simpa [add_div] using (tendsto_halfSum hc h i).add hone)
  have l3 : Tendsto (fun n : ℕ => π * (log (n : ℝ) / n)) atTop (𝓝 0) := by
    simpa using ((isLittleO_log_id_atTop.tendsto_div_nhds_zero).comp
      tendsto_natCast_atTop_atTop).const_mul π
  have hlim := (((l0.const_mul 2).add (tendsto_finset_sum Finset.univ fun i _ =>
    (tendsto_finset_sum Finset.univ fun j _ => l1 i j).sub (l2 i))).add
      ((tendsto_log_racah hθ hc h hx hmax).const_mul 2)).sub (l3.const_mul 2)
  have e : 2 * 0 + ∑ i, (∑ j, -Lob (π * (triSum θ i - 2 * θ (triple i j))) -
      -Lob (π * triSum θ i)) + 2 * phase θ x - 2 * 0 = sixJRate θ x := by
    rw [sixJRate, mul_zero, zero_add, sub_zero]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by rw [Finset.sum_neg_distrib]; ring
  rw [e] at hlim
  refine hlim.congr' ?_
  filter_upwards [hr, eventually_exists_index hθ hc h one_pos hx]
    with n ⟨hn, h1, h1', h2, h3⟩ ⟨z, hz, hz2, _⟩
  have hS : 0 < ∑ z ∈ racahRange (c n), absTerm n (c n) z :=
    (absTerm_pos_and_log h2 hz hz2).1.trans_le
      (Finset.single_le_sum (fun z _ => absTerm_nonneg n (c n) z) hz)
  rw [growth, norm_trailingCoeff hn (hc n) h1 h1' h2 h3 hS.ne', log_absSixJ hn h1' h3 hS]

/-- Every `θ` of hyperbolic type is the limit of admissible entries. -/
theorem exists_admissible (hθ : IsHyperbolicType θ) : ∃ c : ℕ → Fin 6 → ℕ,
    (∀ n i, Admissible (c n ∘ triple i)) ∧
      ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i)) := by
  have hf : ∀ i, Tendsto (fun n : ℕ => (⌊θ i * n⌋₊ : ℝ) / n) atTop (𝓝 (θ i)) := fun i =>
    (tendsto_nat_floor_mul_div_atTop (hθ.1 i).1).comp tendsto_natCast_atTop_atTop
  have hN : ∀ᶠ n : ℕ in atTop, ∀ i k,
      2 * (2 * ⌊θ (triple i k) * n⌋₊) ≤ ∑ j, 2 * ⌊θ (triple i j) * n⌋₊ := by
    refine eventually_all.2 fun i => eventually_all.2 fun k => ?_
    have := ((tendsto_finset_sum Finset.univ fun j _ => hf (triple i j)).sub
      ((hf (triple i k)).const_mul 2)).eventually_const_lt ((hθ.2 i).2.2 k).1
    filter_upwards [this, eventually_gt_atTop 0] with n h hn
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
    rw [← Finset.sum_div, mul_div_assoc', ← sub_div, lt_div_iff₀ hn0, zero_mul, sub_pos] at h
    have h' : 2 * ⌊θ (triple i k) * n⌋₊ < ∑ j, ⌊θ (triple i j) * n⌋₊ := by exact_mod_cast h
    rw [← Finset.mul_sum]
    omega
  obtain ⟨N, hN⟩ := eventually_atTop.1 hN
  refine ⟨fun n i => if N ≤ n then 2 * ⌊θ i * n⌋₊ else 0, fun n i => ?_, fun i => ?_⟩
  · by_cases h : N ≤ n
    · simp only [Admissible, Function.comp, if_pos h]
      exact ⟨Finset.dvd_sum fun j _ => dvd_mul_right _ _, hN n h i⟩
    · simp [Admissible, Function.comp, if_neg h]
  · refine (hf i).congr' ?_
    filter_upwards [eventually_ge_atTop N] with n hn
    rw [if_pos hn]
    push_cast
    ring

/-- **What remains of Costantino's Theorem 1.2** is a volume formula: the statement `SixJVolume`
holds if and only if, for every `θ` of hyperbolic type, truncated tetrahedra with the angles
`|2π(θᵢ - 1/2)|` exist and each has volume `sixJRate θ x / 2`. -/
theorem sixJVolume_iff : SixJVolume ↔ ∀ θ : Fin 6 → ℝ, IsHyperbolicType θ →
    ∀ x ∈ racahInterval θ, IsMaxOn (phase θ) (racahInterval θ) x →
    (∃ S, IsTruncated (fun i => |2 * π * (θ i - 1 / 2)|) S) ∧
      ∀ S, IsTruncated (fun i => |2 * π * (θ i - 1 / 2)|) S →
        2 * (H3.vol S).toReal = sixJRate θ x := by
  refine forall₂_congr fun θ hθ => ⟨fun ⟨hS, H⟩ x hx hmax => ⟨hS, fun S hT => ?_⟩, fun H => ?_⟩
  · obtain ⟨c, hc, h⟩ := exists_admissible hθ
    exact tendsto_nhds_unique (H S hT c hc h) (tendsto_growth hθ hc h hx hmax)
  · obtain ⟨x, hx, hmax⟩ := exists_isMaxOn_phase hθ
    refine ⟨(H x hx hmax).1, fun S hT c hc h => ?_⟩
    rw [(H x hx hmax).2 S hT]
    exact tendsto_growth hθ hc h hx hmax

end QOU.HyperbolicVolume.TruncatedTetrahedron
