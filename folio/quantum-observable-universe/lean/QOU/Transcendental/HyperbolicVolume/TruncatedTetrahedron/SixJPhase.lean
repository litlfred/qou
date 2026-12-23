import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.FactorialLimit
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJEvaluation

/-!
# The phase function of the 6j-symbol

The terms of the sum in the `6j`-symbol grow like `exp((n/π) phase θ (z/n))`, where `phase` is a sum
of eight Lobachevsky functions, and the largest one lies near a maximum of `phase θ` on the interval
`racahInterval θ`.

Archimedean step: T3 isGreatest_phase

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

/-- The sum of a triple of entries. -/
def triSum (θ : Fin 6 → ℝ) (i : Fin 4) : ℝ := ∑ j, θ (triple i j)

/-- The sum of a quadruple of entries. -/
def sqSum (θ : Fin 6 → ℝ) (i : Fin 3) : ℝ := ∑ j, θ (square i j)

/-- **The phase function**: the exponential growth rate of the term `z ≈ nx`. -/
noncomputable def phase (θ : Fin 6 → ℝ) (x : ℝ) : ℝ :=
  -Lob (π * x) + ∑ i, Lob (π * (x - triSum θ i)) + ∑ i, Lob (π * (sqSum θ i - x))

/-- The interval over which the sum runs. -/
def racahInterval (θ : Fin 6 → ℝ) : Set ℝ :=
  {x | (∀ i, triSum θ i ≤ x) ∧ (∀ i, x ≤ sqSum θ i) ∧ x ≤ 2}

theorem continuous_phase (θ : Fin 6 → ℝ) : Continuous (phase θ) := by
  have h := IdealTetrahedronConcavity.continuous_Lob
  unfold phase
  fun_prop

theorem sqSum_sub_triSum {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) (i : Fin 4) (j : Fin 3) :
    0 < sqSum θ j - triSum θ i ∧ sqSum θ j - triSum θ i < 1 := by
  have h0 := (h.2 0).2.2
  have h1 := (h.2 1).2.2
  have h2 := (h.2 2).2.2
  have h3 := (h.2 3).2.2
  simp only [Fin.forall_fin_succ, Fin.sum_univ_succ, triple] at h0 h1 h2 h3
  simp at h0 h1 h2 h3
  fin_cases i <;> fin_cases j <;>
    simp [sqSum, triSum, Fin.sum_univ_succ, triple, square] <;> constructor <;> linarith

/-- The interval is `[a, b]` with `a ≤ b`. -/
theorem exists_racahInterval_eq {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) :
    ∃ i j, racahInterval θ = Set.Icc (triSum θ i) (min (sqSum θ j) 2) ∧
      triSum θ i < min (sqSum θ j) 2 := by
  obtain ⟨i, hi⟩ := Finite.exists_max (triSum θ)
  obtain ⟨j, hj⟩ := Finite.exists_min (sqSum θ)
  refine ⟨i, j, ?_, lt_min (by linarith [(sqSum_sub_triSum h i j).1]) (h.2 i).2.1⟩
  ext x
  simp only [racahInterval, Set.mem_setOf_eq, Set.mem_Icc, le_min_iff]
  exact ⟨fun ⟨a, b, c⟩ => ⟨a i, b j, c⟩, fun ⟨a, b, c⟩ =>
    ⟨fun k => (hi k).trans a, fun k => b.trans (hj k), c⟩⟩

/-- The phase function attains its supremum on the interval. -/
theorem isGreatest_phase {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) :
    IsGreatest (phase θ '' racahInterval θ) (sSup (phase θ '' racahInterval θ)) := by
  obtain ⟨i, j, e, hij⟩ := exists_racahInterval_eq h
  rw [e]
  exact (isCompact_Icc.image (continuous_phase θ)).isGreatest_sSup
    ((Set.nonempty_Icc.2 hij.le).image _)

section Sequence

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

theorem two_mul_halfSum {x : Fin 3 → ℕ} (hx : Admissible x) : 2 * halfSum x = ∑ i, x i := by
  obtain ⟨⟨m, hm⟩, -⟩ := hx
  rw [halfSum]
  omega

theorem two_mul_excess {x : Fin 3 → ℕ} (hx : Admissible x) (i : Fin 3) :
    2 * excess x i + 2 * x i = ∑ i, x i := by
  obtain ⟨⟨m, hm⟩, h⟩ := hx
  have := h i
  rw [excess]
  omega

theorem two_mul_quadSum {c : Fin 6 → ℕ} (hc : ∀ i, Admissible (c ∘ triple i)) (j : Fin 3) :
    2 * quadSum c j = ∑ i, c (square j i) := by
  have h0 := (hc 0).1
  have h1 := (hc 1).1
  have h2 := (hc 2).1
  have h3 := (hc 3).1
  simp only [Fin.sum_univ_succ, triple, Function.comp] at h0 h1 h2 h3
  simp at h0 h1 h2 h3
  fin_cases j <;> simp [quadSum, Fin.sum_univ_succ, square] <;> omega

theorem tendsto_halfSum (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) (i : Fin 4) :
    Tendsto (fun n : ℕ => (halfSum (c n ∘ triple i) : ℝ) / n) atTop (𝓝 (triSum θ i)) := by
  refine (tendsto_finset_sum _ fun j _ => h (triple i j)).congr fun n => ?_
  have e : (2 : ℝ) * halfSum (c n ∘ triple i) = ∑ j, (c n (triple i j) : ℝ) := by
    exact_mod_cast two_mul_halfSum (hc n i)
  rw [← Finset.sum_div, ← Finset.sum_div, ← e]
  ring

theorem tendsto_quadSum (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) (i : Fin 3) :
    Tendsto (fun n : ℕ => (quadSum (c n) i : ℝ) / n) atTop (𝓝 (sqSum θ i)) := by
  refine (tendsto_finset_sum _ fun j _ => h (square i j)).congr fun n => ?_
  have e : (2 : ℝ) * quadSum (c n) i = ∑ j, (c n (square i j) : ℝ) := by
    exact_mod_cast two_mul_quadSum (hc n) i
  rw [← Finset.sum_div, ← Finset.sum_div, ← e]
  ring

theorem tendsto_excess (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) (i : Fin 4)
    (j : Fin 3) : Tendsto (fun n : ℕ => (excess (c n ∘ triple i) j : ℝ) / n) atTop
      (𝓝 (triSum θ i - 2 * θ (triple i j))) := by
  refine ((tendsto_halfSum hc h i).sub ((h (triple i j)).const_mul 2)).congr fun n => ?_
  have e1 := two_mul_halfSum (hc n i)
  have e2 : (excess (c n ∘ triple i) j : ℝ) + c n (triple i j) = halfSum (c n ∘ triple i) := by
    have := two_mul_excess (hc n i) j
    exact_mod_cast (by simp only [Function.comp] at *; omega :
      excess (c n ∘ triple i) j + c n (triple i j) = halfSum (c n ∘ triple i))
  rw [← e2]
  ring

/-- For large `n` all factorials lie in the expected ranges. -/
theorem eventually_ranges (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) :
    ∀ᶠ n in atTop, 3 ≤ n ∧ (∀ i, n ≤ halfSum (c n ∘ triple i) + 1) ∧
      (∀ i, halfSum (c n ∘ triple i) + 1 < 2 * n) ∧
      (∀ i j, quadSum (c n) j < halfSum (c n ∘ triple i) + n) ∧
      ∀ i j, excess (c n ∘ triple i) j < n := by
  have hone : Tendsto (fun n : ℕ => (1 : ℝ) / n) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat
  have a1 : ∀ i, ∀ᶠ n : ℕ in atTop, (1 : ℝ) < (halfSum (c n ∘ triple i) : ℝ) / n := fun i =>
    (tendsto_halfSum hc h i).eventually_const_lt (hθ.2 i).1
  have a2 : ∀ i, ∀ᶠ n : ℕ in atTop, (halfSum (c n ∘ triple i) : ℝ) / n + 1 / n < 2 := fun i =>
    ((tendsto_halfSum hc h i).add hone).eventually_lt_const (by
      rw [add_zero]; exact (hθ.2 i).2.1)
  have a3 : ∀ i j, ∀ᶠ n : ℕ in atTop,
      (quadSum (c n) j : ℝ) / n - (halfSum (c n ∘ triple i) : ℝ) / n < 1 := fun i j =>
    ((tendsto_quadSum hc h j).sub (tendsto_halfSum hc h i)).eventually_lt_const
      (sqSum_sub_triSum hθ i j).2
  have a4 : ∀ i j, ∀ᶠ n : ℕ in atTop, (excess (c n ∘ triple i) j : ℝ) / n < 1 := fun i j =>
    (tendsto_excess hc h i j).eventually_lt_const ((hθ.2 i).2.2 j).2
  filter_upwards [eventually_ge_atTop 3, eventually_all.2 a1, eventually_all.2 a2,
    eventually_all.2 fun i => eventually_all.2 (a3 i),
    eventually_all.2 fun i => eventually_all.2 (a4 i)] with n hn b1 b2 b3 b4
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  refine ⟨hn, fun i => ?_, fun i => ?_, fun i j => ?_, fun i j => ?_⟩
  · have := b1 i
    rw [lt_div_iff₀ hn0, one_mul] at this
    have : n < halfSum (c n ∘ triple i) := by exact_mod_cast this
    omega
  · have := b2 i
    rw [← add_div, div_lt_iff₀ hn0] at this
    exact_mod_cast this
  · have := b3 i j
    rw [← sub_div, div_lt_iff₀ hn0, one_mul, sub_lt_iff_lt_add'] at this
    exact_mod_cast this
  · have := b4 i j
    rw [div_lt_iff₀ hn0, one_mul] at this
    exact_mod_cast this

end Sequence

end QOU.HyperbolicVolume.TruncatedTetrahedron
