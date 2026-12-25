import Mathlib.Tactic

/-!
# The Hecke character table on cycle-type words is invertible at `n = 4, 5`

The Jones–Markov system of `conj:alpha-k-derivation-procedure` is
`Σ_λ χ_λ(w_μ) y_λ = z^{n − len μ}`, where `w_μ` is the cycle-type word
(`σ₁ ⋯ σ_{μ₁−1}`, then the same on the next block of strands, …) and `χ_λ` is the
character of the Hecke algebra `H_n(q)` with `(T − q)(T + q⁻¹) = 0`.
Multiplying equation `μ` by `q^{ℓ(w_μ)}` (`ℓ(w_μ) = n − len μ`) turns every coefficient into
a polynomial in `Q = q²` with integer coefficients. These are the tables `tabH4` and `tabH5`
(rows `μ`, columns `λ`). They are data: they were computed from Hoefsmit's seminormal form in
exact arithmetic over `ℚ(q)` and recomputed independently; that they are the characters is not
formalised here. At `Q = 1` they are the character tables of `S₄` and `S₅`.

The file states the system as a system of linear equations over any commutative ring — a plain
ring statement, with no coordinate matrix and no determinant. It gives an explicit integer
polynomial table `N` with

* `adjH4_left`, `adjH4_right`: `N · B = B · N = [2]_Q [3]_Q [4]_Q · id` (`n = 4`),
* `adjH5_left`, `adjH5_right`: `N · B = B · N = −[2]_Q [3]_Q [4]_Q [5]_Q · id` (`n = 5`),

where `[k]_Q = 1 + Q + ⋯ + Q^{k−1}`. Hence (`jones_markov_unique_h4`, `jones_markov_unique_h5`)
when `[2]_Q ⋯ [n]_Q` is a unit — over a field, when `H_n(q)` is semisimple — the Jones–Markov
system has exactly one solution for every right-hand side. `N` is the adjugate divided by the
greatest common divisor of its entries. Ring-first: no fraction and no inverse of `q`.

No measured value enters.
-/

namespace QOU.BraidsAndKnots.HeckeCharacterTableDet

variable {R : Type*} [CommRing R]

/-- `[k]_Q = 1 + Q + ⋯ + Q^{k−1}` for `k = 2, …, 5`. -/
def qint (Q : R) : ℕ → R
  | 2 => 1 + Q
  | 3 => 1 + Q + Q ^ 2
  | 4 => 1 + Q + Q ^ 2 + Q ^ 3
  | 5 => 1 + Q + Q ^ 2 + Q ^ 3 + Q ^ 4
  | _ => 1

/-- Rows `μ = (1⁴), (2,1,1), (2,2), (3,1), (4)`; columns `λ = (4), (3,1), (2,2), (2,1,1), (1⁴)`;
entry `q^{ℓ(w_μ)} χ_λ(w_μ)` written in `Q = q²`. -/
def tabH4 (Q : R) : Fin 5 → Fin 5 → R :=
  ![![1, 3, 2, 3, 1],
    ![Q, 2*Q - 1, Q - 1, Q - 2, -1],
    ![Q^2, Q^2 - 2*Q, Q^2 + 1, 1 - 2*Q, 1],
    ![Q^2, Q^2 - Q, -Q, 1 - Q, 1],
    ![Q^3, -Q^2, 0, Q, -1]]

/-- The reduced adjugate for `n = 4`. -/
def adjH4 (Q : R) : Fin 5 → Fin 5 → R :=
  ![![1, Q^2 + 2*Q + 3, Q^2 + Q + 1, Q^3 + 2*Q^2 + 3*Q + 2, Q^3 + 2*Q^2 + 2*Q + 1],
    ![Q^3 + Q^2 + Q, Q^4 + 3*Q^3 + 2*Q^2 + Q - 1, -Q^2 - Q - 1, Q^4 + Q^3 - Q - 1, -Q^3 - 2*Q^2 - 2*Q - 1],
    ![Q^4 + Q^2, Q^4 - Q^3 + Q^2 - Q, Q^4 + Q^3 + 2*Q^2 + Q + 1, -Q^4 - 2*Q^3 - 2*Q^2 - 2*Q - 1, 0],
    ![Q^5 + Q^4 + Q^3, Q^5 - Q^4 - 2*Q^3 - 3*Q^2 - Q, -Q^4 - Q^3 - Q^2, -Q^4 - Q^3 + Q + 1, Q^3 + 2*Q^2 + 2*Q + 1],
    ![Q^6, -3*Q^5 - 2*Q^4 - Q^3, Q^4 + Q^3 + Q^2, 2*Q^4 + 3*Q^3 + 2*Q^2 + Q, -Q^3 - 2*Q^2 - 2*Q - 1]]

set_option maxHeartbeats 2000000 in
/-- Rows `μ = (1⁵), (2,1³), (2,2,1), (3,1,1), (3,2), (4,1), (5)`; columns
`λ = (5), (4,1), (3,2), (3,1,1), (2,2,1), (2,1³), (1⁵)`. -/
def tabH5 (Q : R) : Fin 7 → Fin 7 → R :=
  ![![1, 4, 5, 6, 5, 4, 1],
    ![Q, 3*Q - 1, 3*Q - 2, 3*Q - 3, 2*Q - 3, Q - 3, -1],
    ![Q^2, 2*Q^2 - 2*Q, 2*Q^2 - 2*Q + 1, Q^2 - 4*Q + 1, Q^2 - 2*Q + 2, 2 - 2*Q, 1],
    ![Q^2, 2*Q^2 - Q, Q^2 - 2*Q, Q^2 - 2*Q + 1, 1 - 2*Q, 2 - Q, 1],
    ![Q^3, Q^3 - 2*Q^2, Q^3 - Q^2 + Q, -2*Q^2 + 2*Q, -Q^2 + Q - 1, 2*Q - 1, -1],
    ![Q^3, Q^3 - Q^2, -Q^2, -Q^2 + Q, Q, Q - 1, -1],
    ![Q^4, -Q^3, 0, Q^2, 0, -Q, 1]]

set_option maxHeartbeats 2000000 in
/-- The reduced adjugate for `n = 5`. -/
def adjH5 (Q : R) : Fin 7 → Fin 7 → R :=
  ![![-1, -Q^3 - 2*Q^2 - 3*Q - 4, -Q^4 - 3*Q^3 - 4*Q^2 - 4*Q - 3, -Q^5 - 2*Q^4 - 4*Q^3 - 5*Q^2 - 5*Q - 3, -Q^5 - 3*Q^4 - 5*Q^3 - 5*Q^2 - 4*Q - 2, -Q^6 - 3*Q^5 - 5*Q^4 - 7*Q^3 - 7*Q^2 - 5*Q - 2, -Q^6 - 3*Q^5 - 5*Q^4 - 6*Q^3 - 5*Q^2 - 3*Q - 1],
    ![-Q^4 - Q^3 - Q^2 - Q, -Q^6 - 3*Q^5 - 6*Q^4 - 5*Q^3 - 4*Q^2 - 2*Q + 1, -Q^6 - 2*Q^5 - 2*Q^4 + Q^2 + 2*Q + 2, -Q^7 - 3*Q^6 - 5*Q^5 - 6*Q^4 - 4*Q^3 - 2*Q^2 + 1, Q^5 + 3*Q^4 + 5*Q^3 + 5*Q^2 + 4*Q + 2, -Q^7 - 2*Q^6 - 2*Q^5 - Q^4 + Q^3 + 2*Q^2 + 2*Q + 1, Q^6 + 3*Q^5 + 5*Q^4 + 6*Q^3 + 5*Q^2 + 3*Q + 1],
    ![-Q^6 - Q^5 - Q^4 - Q^3 - Q^2, -Q^7 - 3*Q^6 - 2*Q^5 - 2*Q^4 - 2*Q^3 - Q^2 + Q, -Q^7 - 2*Q^6 - 2*Q^5 - 3*Q^4 - 3*Q^3 - 2*Q^2 - Q - 1, Q^6 + 3*Q^5 + 4*Q^4 + 4*Q^3 + 4*Q^2 + 3*Q + 1, -Q^7 - 2*Q^6 - 3*Q^5 - 4*Q^4 - 4*Q^3 - 3*Q^2 - 2*Q - 1, Q^7 + 3*Q^6 + 5*Q^5 + 6*Q^4 + 6*Q^3 + 5*Q^2 + 3*Q + 1, 0],
    ![-Q^7 - Q^6 - 2*Q^5 - Q^4 - Q^3, -Q^8 - 3*Q^7 - 2*Q^6 - 2*Q^5 + 2*Q^4 + 2*Q^3 + 3*Q^2 + Q, Q^7 + 4*Q^6 + 6*Q^5 + 8*Q^4 + 6*Q^3 + 4*Q^2 + Q, -Q^8 - Q^7 + Q^5 + 2*Q^4 + Q^3 - Q - 1, Q^7 + 2*Q^6 + 2*Q^5 + Q^4 - Q^3 - 2*Q^2 - 2*Q - 1, Q^7 + 2*Q^6 + 2*Q^5 + Q^4 - Q^3 - 2*Q^2 - 2*Q - 1, -Q^6 - 3*Q^5 - 5*Q^4 - 6*Q^3 - 5*Q^2 - 3*Q - 1],
    ![-Q^8 - Q^7 - Q^6 - Q^5 - Q^4, -Q^8 + Q^7 + 2*Q^6 + 2*Q^5 + 2*Q^4 + 3*Q^3 + Q^2, -Q^8 - Q^7 - 2*Q^6 - 3*Q^5 - 3*Q^4 - 2*Q^3 - 2*Q^2 - Q, Q^8 + 3*Q^7 + 4*Q^6 + 4*Q^5 + 4*Q^4 + 3*Q^3 + Q^2, Q^7 + 2*Q^6 + 3*Q^5 + 4*Q^4 + 4*Q^3 + 3*Q^2 + 2*Q + 1, -Q^7 - 3*Q^6 - 5*Q^5 - 6*Q^4 - 6*Q^3 - 5*Q^2 - 3*Q - 1, 0],
    ![-Q^9 - Q^8 - Q^7 - Q^6, -Q^9 + 2*Q^8 + 4*Q^7 + 5*Q^6 + 6*Q^5 + 3*Q^4 + Q^3, 2*Q^8 + 2*Q^7 + Q^6 - 2*Q^4 - 2*Q^3 - Q^2, Q^8 - 2*Q^6 - 4*Q^5 - 6*Q^4 - 5*Q^3 - 3*Q^2 - Q, -2*Q^7 - 4*Q^6 - 5*Q^5 - 5*Q^4 - 3*Q^3 - Q^2, -Q^7 - 2*Q^6 - 2*Q^5 - Q^4 + Q^3 + 2*Q^2 + 2*Q + 1, Q^6 + 3*Q^5 + 5*Q^4 + 6*Q^3 + 5*Q^2 + 3*Q + 1],
    ![-Q^10, 4*Q^9 + 3*Q^8 + 2*Q^7 + Q^6, -3*Q^8 - 4*Q^7 - 4*Q^6 - 3*Q^5 - Q^4, -3*Q^8 - 5*Q^7 - 5*Q^6 - 4*Q^5 - 2*Q^4 - Q^3, 2*Q^7 + 4*Q^6 + 5*Q^5 + 5*Q^4 + 3*Q^3 + Q^2, 2*Q^7 + 5*Q^6 + 7*Q^5 + 7*Q^4 + 5*Q^3 + 3*Q^2 + Q, -Q^6 - 3*Q^5 - 5*Q^4 - 6*Q^3 - 5*Q^2 - 3*Q - 1]]

/-- The scalar for `n = 4`: `[2]_Q [3]_Q [4]_Q`. -/
def dH4 (Q : R) : R := qint Q 2 * qint Q 3 * qint Q 4

/-- The scalar for `n = 5`: `−[2]_Q [3]_Q [4]_Q [5]_Q`. -/
def dH5 (Q : R) : R := -(qint Q 2 * qint Q 3 * qint Q 4 * qint Q 5)

set_option maxHeartbeats 1000000 in
/-- `N · B = [2][3][4] · id`, applied to any vector. -/
theorem adjH4_left (Q : R) (y : Fin 5 → R) (l : Fin 5) :
    ∑ m, adjH4 Q l m * ∑ k, tabH4 Q m k * y k = dH4 Q * y l := by
  fin_cases l <;> simp [adjH4, tabH4, dH4, qint, Fin.sum_univ_succ] <;> ring

set_option maxHeartbeats 1000000 in
/-- `B · N = [2][3][4] · id`, applied to any vector. -/
theorem adjH4_right (Q : R) (b : Fin 5 → R) (m : Fin 5) :
    ∑ k, tabH4 Q m k * ∑ l, adjH4 Q k l * b l = dH4 Q * b m := by
  fin_cases m <;> simp [adjH4, tabH4, dH4, qint, Fin.sum_univ_succ] <;> ring

set_option maxHeartbeats 4000000 in
theorem adjH5_left (Q : R) (y : Fin 7 → R) (l : Fin 7) :
    ∑ m, adjH5 Q l m * ∑ k, tabH5 Q m k * y k = dH5 Q * y l := by
  fin_cases l <;> simp [adjH5, tabH5, dH5, qint, Fin.sum_univ_succ] <;> ring

set_option maxHeartbeats 4000000 in
theorem adjH5_right (Q : R) (b : Fin 7 → R) (m : Fin 7) :
    ∑ k, tabH5 Q m k * ∑ l, adjH5 Q k l * b l = dH5 Q * b m := by
  fin_cases m <;> simp [adjH5, tabH5, dH5, qint, Fin.sum_univ_succ] <;> ring

/-- A square linear system with a two-sided adjugate identity `N B = B N = d · id` has exactly
one solution when `d` is a unit. -/
theorem unique_of_adj {p : ℕ} (B N : Fin p → Fin p → R) (d : R) (hd : IsUnit d)
    (hl : ∀ (y : Fin p → R) l, ∑ m, N l m * ∑ k, B m k * y k = d * y l)
    (hr : ∀ (b : Fin p → R) m, ∑ k, B m k * ∑ l, N k l * b l = d * b m)
    (b : Fin p → R) : ∃! y : Fin p → R, ∀ m, ∑ k, B m k * y k = b m := by
  obtain ⟨u, rfl⟩ := hd
  refine ⟨fun l => ↑u⁻¹ * ∑ m, N l m * b m, ?_, ?_⟩
  · intro m
    have := hr b m
    simp_rw [mul_left_comm _ (↑u⁻¹ : R), ← Finset.mul_sum, this, ← mul_assoc,
      Units.inv_mul, one_mul]
  · intro y hy
    funext l
    have := hl y l
    simp_rw [hy] at this
    rw [this, ← mul_assoc, Units.inv_mul, one_mul]

/-- **`n = 4`.** If `[2]_Q [3]_Q [4]_Q` is a unit, the scaled Jones–Markov system has exactly
one solution for every right-hand side. -/
theorem jones_markov_unique_h4 (Q : R) (h : IsUnit (dH4 Q)) (b : Fin 5 → R) :
    ∃! y : Fin 5 → R, ∀ m, ∑ k, tabH4 Q m k * y k = b m :=
  unique_of_adj _ _ _ h (adjH4_left Q) (adjH4_right Q) b

/-- **`n = 5`.** -/
theorem jones_markov_unique_h5 (Q : R) (h : IsUnit (dH5 Q)) (b : Fin 7 → R) :
    ∃! y : Fin 7 → R, ∀ m, ∑ k, tabH5 Q m k * y k = b m :=
  unique_of_adj _ _ _ h (adjH5_left Q) (adjH5_right Q) b

/-- At `Q = 1` the scalars are `24` and `−120`, that is `±n!`. -/
theorem d_at_one : dH4 (1 : ℤ) = 24 ∧ dH5 (1 : ℤ) = -120 := by
  norm_num [dH4, dH5, qint]

end QOU.BraidsAndKnots.HeckeCharacterTableDet
