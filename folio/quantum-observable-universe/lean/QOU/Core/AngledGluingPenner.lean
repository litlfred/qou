import QOU.Core.AngledGluingTangent
import QOU.Core.AngledGluingWalk

/-!
# Edge lengths make a function on the angles orthogonal to the tangent directions

Let `L` be a function on the edge pairs of an angled gluing, in the application `log sin` of the
angle. Suppose that every triangle of the vertex links can be scaled, by `m`, so that
`m d + L (sideKey d)` agrees on the two copies of every side. Then `L` is orthogonal to all tangent
directions.

The reason is Penner's: the sum of these numbers over the two ends of an edge, taken in a face that
contains the edge, does not depend on the face (`penner_symm`) and so is a function `penner` of the
edge of the glued space. Up to terms that are constant on a tetrahedron, `L` is the sum of this
function over the two edges of a pair.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, §5.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n} {R : Type*} [CommRing R]

theorem mem_cycleFlags_comm (h : G.WellFormed) {φ ψ : Flag n} (hψ : ψ ∈ cycleFlags G φ) :
    φ ∈ cycleFlags G ψ := by
  obtain ⟨m, rfl⟩ := (mem_cycleFlags h).1 hψ
  clear hψ
  induction m with
  | zero => exact (mem_cycleFlags h).2 ⟨0, rfl⟩
  | succ m ih =>
    rw [mem_cycleFlags h] at ih ⊢
    obtain ⟨k, hk⟩ := ih
    have hp := minimalPeriod_pos h (G.next^[m] φ)
    refine ⟨k + (Function.minimalPeriod G.next (G.next^[m] φ) - 1), ?_⟩
    rw [Function.iterate_add_apply, Function.iterate_succ_apply' G.next m,
      ← Function.iterate_succ_apply G.next, Nat.succ_eq_add_one, Nat.sub_add_cancel hp,
      Function.iterate_minimalPeriod, hk]

theorem cycleFlags_eq (h : G.WellFormed) {φ ψ : Flag n} (hψ : ψ ∈ cycleFlags G φ) :
    cycleFlags G ψ = cycleFlags G φ := by
  have key : ∀ {φ ψ : Flag n}, ψ ∈ cycleFlags G φ → cycleFlags G ψ ⊆ cycleFlags G φ := by
    intro φ ψ hψ χ hχ
    rw [mem_cycleFlags h] at *
    obtain ⟨a, rfl⟩ := hψ
    obtain ⟨b, rfl⟩ := hχ
    exact ⟨b + a, Function.iterate_add_apply _ _ _ _⟩
  exact Finset.Subset.antisymm (key hψ) (key (mem_cycleFlags_comm h hψ))

/-- A function of the edges of the glued space is orthogonal to the tangent directions. -/
theorem sum_mul_edgeKey_eq_zero [CharZero R] [NoZeroDivisors R] (h : G.WellFormed)
    {w : Fin n × Fin 3 → R}
    (hw : IsTangent G w) {y : Flag n → R} (hy : ∀ φ, y (G.next φ) = y φ)
    (hd : ∀ i k, y (i, k, k) = 0) : ∑ φ, y φ * w (edgeKey φ) = 0 := by
  have hy' : ∀ {φ ψ}, ψ ∈ cycleFlags G φ → y ψ = y φ := by
    intro φ ψ hψ
    obtain ⟨m, rfl⟩ := (mem_cycleFlags h).1 hψ
    clear hψ
    induction m with
    | zero => rfl
    | succ m ih => rw [Function.iterate_succ_apply', hy, ih]
  have hs : ∀ φ, φ ∈ cycleFlags G φ := fun φ => (mem_cycleFlags h).2 ⟨0, rfl⟩
  -- the length of every cycle divides `J`
  let J := (Fintype.card (Flag n)).factorial
  have hJ : ∀ φ, (cycleFlags G φ).card * (J / (cycleFlags G φ).card) = J := fun φ =>
    Nat.mul_div_cancel' (Nat.dvd_factorial (Finset.card_pos.2 ⟨φ, hs φ⟩) (Finset.card_le_univ _))
  have e : ∀ φ, (J : R) * (y φ * w (edgeKey φ)) = ∑ ψ ∈ cycleFlags G φ,
      y ψ * ((J / (cycleFlags G ψ).card : ℕ) : R) * w (edgeKey φ) := by
    intro φ
    rw [Finset.sum_congr rfl fun ψ hψ => by rw [hy' hψ, cycleFlags_eq h hψ], Finset.sum_const,
      nsmul_eq_mul]
    have := congrArg (Nat.cast : ℕ → R) (hJ φ)
    rw [Nat.cast_mul] at this
    linear_combination (-(y φ * w (edgeKey φ))) * this
  have hJ0 : (J : R) ≠ 0 := Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
  refine (mul_eq_zero.1 ?_).resolve_left hJ0
  rw [Finset.mul_sum]
  simp only [e]
  rw [Finset.sum_comm' (t' := Finset.univ) (s' := fun ψ => cycleFlags G ψ) fun φ ψ => by
    simp only [Finset.mem_univ, true_and, and_true]
    exact ⟨mem_cycleFlags_comm h, mem_cycleFlags_comm h⟩]
  refine Finset.sum_eq_zero fun ψ _ => ?_
  rw [← Finset.mul_sum, ← edgeSum_eq_sum]
  by_cases hψ : ψ.2.1 = ψ.2.2
  · obtain ⟨i, k, l⟩ := ψ
    simp only at hψ
    rw [hψ, hd, zero_mul, zero_mul]
  · rw [hw.edge ψ hψ, mul_zero]

/-- The sum over the ends of the edge of a flag, in the face through which the flag leaves. -/
def penner (u : Side n → R) (φ : Flag n) : R :=
  if φ.2.1 = φ.2.2 then 0
  else ∑ v, if v = φ.2.1 ∨ v = φ.2.2 then 0 else u (φ.1, v, φ.2.1)

variable {m : Side n → R} {L : Fin n × Fin 3 → R}

omit [CommRing R] in
private theorem m_eq (hm : ∀ d, m (rot d) = m d) (i : Fin n) :
    (m (i, 0, 2) = m (i, 0, 1) ∧ m (i, 0, 3) = m (i, 0, 1)) ∧
    (m (i, 1, 2) = m (i, 1, 0) ∧ m (i, 1, 3) = m (i, 1, 0)) ∧
    (m (i, 2, 1) = m (i, 2, 0) ∧ m (i, 2, 3) = m (i, 2, 0)) ∧
    (m (i, 3, 1) = m (i, 3, 0) ∧ m (i, 3, 2) = m (i, 3, 0)) := by
  have a : ∀ v k, m (i, v, rotFace v k) = m (i, v, k) := fun v k => hm (i, v, k)
  have b : ∀ v k, m (i, v, rotFace v (rotFace v k)) = m (i, v, k) := fun v k => by rw [a, a]
  exact ⟨⟨b 0 1, a 0 1⟩, ⟨a 1 0, b 1 0⟩, ⟨b 2 0, a 2 0⟩, ⟨a 3 0, b 3 0⟩⟩

/-- The sum over the ends of an edge is the same in both faces that contain it. -/
theorem penner_symm (hm : ∀ d, m (rot d) = m d) (i : Fin n) (k l : Fin 4) :
    penner (fun d => m d + L (sideKey d)) (i, k, l) =
      penner (fun d => m d + L (sideKey d)) (i, l, k) := by
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, ⟨h5, h6⟩, ⟨h7, h8⟩⟩ := m_eq hm i
  fin_cases k <;> fin_cases l <;>
    simp [penner, Fin.sum_univ_four, sideKey, edgeLabel, h1, h2, h3, h4, h5, h6, h7, h8] <;> ring

theorem penner_next (h : G.WellFormed) (hm : ∀ d, m (rot d) = m d)
    (hc : ∀ d : Side n, d.2.1 ≠ d.2.2 →
      m (cross G d) + L (sideKey (cross G d)) = m d + L (sideKey d)) (φ : Flag n) :
    penner (fun d => m d + L (sideKey d)) (G.next φ) =
      penner (fun d => m d + L (sideKey d)) φ := by
  obtain ⟨i, k, l⟩ := φ
  have hi := perm_injective h i k
  have hb : Function.Bijective (G.perm i k) := Finite.injective_iff_bijective.1 hi
  rw [Gluing.next, penner_symm hm]
  simp only [penner, hi.eq_iff]
  split_ifs with e
  · rfl
  · rw [← hb.sum_comp]
    refine Finset.sum_congr rfl fun v _ => ?_
    simp only [hi.eq_iff]
    split_ifs with e'
    · rfl
    · exact hc (i, v, k) fun e => e' (.inl e)

/-- **`L` is orthogonal to the tangent directions.** -/
theorem sum_mul_eq_zero [CharZero R] [NoZeroDivisors R] (h : G.WellFormed)
    (hm : ∀ d, m (rot d) = m d)
    (hc : ∀ d : Side n, d.2.1 ≠ d.2.2 →
      m (cross G d) + L (sideKey (cross G d)) = m d + L (sideKey d))
    {w : Fin n × Fin 3 → R} (hw : IsTangent G w) : ∑ x, w x * L x = 0 := by
  have h0 := sum_mul_edgeKey_eq_zero h hw (penner_next h hm hc) fun i k => by simp [penner]
  have e : ∀ i, ∑ x : Fin 4 × Fin 4, penner (fun d => m d + L (sideKey d)) (i, x) *
      w (edgeKey (i, x)) = -4 * ∑ c, w (i, c) * L (i, c) := by
    intro i
    obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, ⟨h5, h6⟩, ⟨h7, h8⟩⟩ := m_eq hm i
    have t := hw.tet i
    rw [Fin.sum_univ_three] at t
    rw [Fintype.sum_prod_type]
    simp [penner, Fin.sum_univ_four, Fin.sum_univ_three, sideKey, edgeKey, edgeLabel, h1, h2, h3,
      h4, h5, h6, h7, h8]
    linear_combination (4 * (L (i, 0) + L (i, 1) + L (i, 2)) +
      2 * (m (i, 0, 1) + m (i, 1, 0) + m (i, 2, 0) + m (i, 3, 0))) * t
  rw [Fintype.sum_prod_type] at h0 ⊢
  simp only [e] at h0
  rw [← Finset.mul_sum] at h0
  exact (mul_eq_zero.1 h0).resolve_left (by norm_num)

end QOU.Core.AngledGluing
