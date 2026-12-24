import QOU.Core.HyperbolicVolume.HoroForm
import QOU.Core.HyperbolicVolume.SixJSymbol
import QOU.Core.HyperbolicVolume.TruncatedGram
import QOU.Core.HyperbolicVolume.TruncatedRegions

/-!
# Inequalities for a truncated tetrahedron

The four corners in the order of their vertices, two inequalities for the cofactors and for the angles,
and the Gram matrix read off from its six edges.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

variable {x : Fin 6 → ℝ}

theorem corner_iff {a : Fin 4 → Fin 4 → ℝ} (ha : ∀ i j, 0 < a i j) (x : Fin 4 → ℝ) :
    (((0 ≤ x 1 ∧ 0 ≤ x 2 ∧ 0 ≤ x 3) ∧ a 0 1 * x 1 + a 0 2 * x 2 + a 0 3 * x 3 ≤ x 0) ↔
      (∀ j, 0 ≤ x j) ∧ off a x 0 ≤ x 0) ∧
    (((0 ≤ x 0 ∧ 0 ≤ x 3 ∧ 0 ≤ x 2) ∧ a 1 0 * x 0 + a 1 3 * x 3 + a 1 2 * x 2 ≤ x 1) ↔
      (∀ j, 0 ≤ x j) ∧ off a x 1 ≤ x 1) ∧
    (((0 ≤ x 3 ∧ 0 ≤ x 0 ∧ 0 ≤ x 1) ∧ a 2 3 * x 3 + a 2 0 * x 0 + a 2 1 * x 1 ≤ x 2) ↔
      (∀ j, 0 ≤ x j) ∧ off a x 2 ≤ x 2) ∧
    (((0 ≤ x 2 ∧ 0 ≤ x 1 ∧ 0 ≤ x 0) ∧ a 3 2 * x 2 + a 3 1 * x 1 + a 3 0 * x 0 ≤ x 3) ↔
      (∀ j, 0 ≤ x j) ∧ off a x 3 ≤ x 3) := by
  have e0 : off a x 0 = a 0 1 * x 1 + a 0 2 * x 2 + a 0 3 * x 3 := by
    simp [off, Fin.sum_univ_four]
  have e1 : off a x 1 = a 1 0 * x 0 + a 1 3 * x 3 + a 1 2 * x 2 := by
    simp [off, Fin.sum_univ_four]; ring
  have e2 : off a x 2 = a 2 3 * x 3 + a 2 0 * x 0 + a 2 1 * x 1 := by
    simp [off, Fin.sum_univ_four]; ring
  have e3 : off a x 3 = a 3 2 * x 2 + a 3 1 * x 1 + a 3 0 * x 0 := by
    simp [off, Fin.sum_univ_four]; ring
  have key : ∀ i j k l : Fin 4, (0 ≤ x j ∧ 0 ≤ x k ∧ 0 ≤ x l) →
      a i j * x j + a i k * x k + a i l * x l ≤ x i → 0 ≤ x i := by
    rintro i j k l ⟨hj, hk, hl⟩ h
    have := mul_nonneg (ha i j).le hj
    have := mul_nonneg (ha i k).le hk
    have := mul_nonneg (ha i l).le hl
    linarith
  rw [e0, e1, e2, e3, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_succ,
    Fin.forall_fin_succ]
  simp only [IsEmpty.forall_iff, and_true]
  refine ⟨⟨fun h => ⟨⟨key 0 1 2 3 h.1 h.2, h.1⟩, h.2⟩, fun h => ⟨h.1.2, h.2⟩⟩,
    ⟨fun h => ⟨⟨h.1.1, key 1 0 3 2 h.1 h.2, h.1.2.2, h.1.2.1⟩, h.2⟩,
      fun h => ⟨⟨h.1.1, h.1.2.2.2, h.1.2.2.1⟩, h.2⟩⟩,
    ⟨fun h => ⟨⟨h.1.2.1, h.1.2.2, key 2 3 0 1 h.1 h.2, h.1.1⟩, h.2⟩,
      fun h => ⟨⟨h.1.2.2.2, h.1.1, h.1.2.1⟩, h.2⟩⟩,
    ⟨fun h => ⟨⟨h.1.2.2, h.1.2.1, h.1.1, key 3 2 1 0 h.1 h.2⟩, h.2⟩,
      fun h => ⟨⟨h.1.2.2.1, h.1.2.1, h.1.1⟩, h.2⟩⟩⟩

theorem minor_lt {A B σ τ c : ℝ} (hσ : 0 ≤ σ) (hτ : 0 ≤ τ) (hA : σ < A) (hB : τ < B) :
    (-(σ * τ) ≤ c → 0 < A * B + c) ∧
      (-(σ * τ) < c → (σ ^ 2 - A ^ 2) * (τ ^ 2 - B ^ 2) < (A * B + c) ^ 2) := by
  have h : 0 < A * B - σ * τ := by
    linear_combination mul_pos (sub_pos.2 hA) (hτ.trans_lt hB) + mul_nonneg hσ (sub_pos.2 hB).le
  refine ⟨fun hc => by linarith, fun hc => ?_⟩
  calc (σ ^ 2 - A ^ 2) * (τ ^ 2 - B ^ 2) ≤ (A * B - σ * τ) ^ 2 := by
        linear_combination sq_nonneg (A * τ - B * σ)
    _ < _ := pow_lt_pow_left₀ (by linarith) h.le two_ne_zero

theorem abs_add_three_lt {a b c r : ℝ} (h1 : a + b + c < r) (h2 : -r < a + b + c)
    (h3 : b + c - a < r) (h4 : -r < b + c - a) (h5 : a + c - b < r) (h6 : -r < a + c - b)
    (h7 : a + b - c < r) (h8 : -r < a + b - c) : |a| + |b| + |c| < r := by
  rcases abs_cases a with ⟨h, -⟩ | ⟨h, -⟩ <;> rcases abs_cases b with ⟨h', -⟩ | ⟨h', -⟩ <;>
    rcases abs_cases c with ⟨h'', -⟩ | ⟨h'', -⟩ <;> rw [h, h', h''] <;> linarith

/-- The two faces that meet in an edge. -/
local notation "E" =>
  (![(2, 3), (1, 3), (1, 2), (0, 1), (0, 2), (0, 3)] : Fin 6 → Fin 4 × Fin 4)

theorem mat_of_edges {Y : Fin 4 → ℝ × ℂ × ℝ} (h1 : ∀ i, Bf (Y i) (Y i) = -1)
    (h2 : ∀ e, Bf (Y (E e).1) (Y (E e).2) = x e) (i j : Fin 4) :
    Bf (Y i) (Y j) = mat x (-1) i j := by
  have h3 : ∀ e, Bf (Y (E e).2) (Y (E e).1) = x e := fun e => by
    rw [Bf_comm, h2]
  fin_cases i <;> fin_cases j
  · exact h1 0
  · exact h2 3
  · exact h2 4
  · exact h2 5
  · exact h3 3
  · exact h1 1
  · exact h2 2
  · exact h2 1
  · exact h3 4
  · exact h3 2
  · exact h1 2
  · exact h2 0
  · exact h3 5
  · exact h3 1
  · exact h3 0
  · exact h1 3

end QOU.HyperbolicVolume.TruncatedTetrahedron
