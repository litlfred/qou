import QOU.Transcendental.HyperbolicVolume.Turning.Adjacent
import QOU.Transcendental.HyperbolicVolume.Turning.AngleAdd
import QOU.Transcendental.HyperbolicVolume.Turning.Separating

/-!
# The total turning of a simple periodic polygon is zero

Let `P 0, P 1, …` be the vertices of a polygon in the plane with `P (j + N) = P j + τ` that does not meet itself. The
exterior angles at `N` consecutive vertices have sum zero (`sum_turning_eq_zero`). On the quotient of the plane by a lattice
this is the theorem on turning tangents for a simple closed polygon that lifts to a path which is not closed.

## Why

Let `R m` be the total change of the direction of the secant `P (j + m) - P j` when `j` goes through a period. So `R 1` is the
total turning. The secant from `j` to `j + m + 1` lies between two secants of length `m`, and disjoint segments have a line
that separates them, so no direction jumps: `R (m + 1) = R m`. The secants of length `N` all are `τ`. Hence `R N = 0`.

This is the discrete form of Hopf's proof.


Archimedean step: T3 sum_turning_eq_zero

-- Ref: H. Hopf, Über die Drehung der Tangenten und Sehnen ebener Kurven, Compositio Math. 2 (1935).
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.Turning

/-- **Turning tangents for a simple periodic polygon.** The exterior angles along one period have sum zero. -/
theorem sum_turning_eq_zero {P : ℕ → ℂ} {N : ℕ} (hN : 0 < N) {τ : ℂ} (hP : ∀ j, P (j + N) = P j + τ)
    (h0 : ∀ j, P j ≠ P (j + 1))
    (h1 : ∀ j, segment ℝ (P j) (P (j + 1)) ∩ segment ℝ (P (j + 1)) (P (j + 2)) ⊆ {P (j + 1)})
    (h2 : ∀ j k, j + 2 ≤ k → Disjoint (segment ℝ (P j) (P (j + 1))) (segment ℝ (P k) (P (k + 1)))) :
    ∑ j ∈ Finset.range N, Complex.arg ((P (j + 2) - P (j + 1)) / (P (j + 1) - P j)) = 0 := by
  let D : ℕ → ℕ → ℂ := fun m j => P (j + m) - P j
  let u : ℕ → ℕ → ℝ := fun m j => arg (D (m + 1) j / D m j)
  let v : ℕ → ℕ → ℝ := fun m j => arg (D m (j + 1) / D (m + 1) j)
  let R : ℕ → ℝ := fun m => ∑ j ∈ Finset.range N, arg (D m (j + 1) / D m j)
  have e1 : ∀ m j, 1 ≤ m → u m j + v m j = arg (D m (j + 1) / D m j) := fun m j hm => by
    have i1 : j + 1 + m = j + (m + 1) := by ring
    simp only [u, v, D, i1]
    obtain rfl | hm := eq_or_lt_of_le hm
    · obtain ⟨f, p, q, r⟩ := exists_pos_of_adjacent (h0 j) (h0 (j + 1)) (h1 j)
      exact arg_add p q r
    · obtain ⟨f, p, q, -, r⟩ := exists_separating (h2 j (j + m) (by omega))
      exact arg_add p q r
  have e2 : ∀ m j, 1 ≤ m → v m j + u m (j + 1) = arg (D (m + 1) (j + 1) / D (m + 1) j) := fun m j hm => by
    have i1 : j + 1 + m = j + (m + 1) := by ring
    have i2 : j + 1 + (m + 1) = j + (m + 1) + 1 := by ring
    simp only [u, v, D, i1, i2]
    obtain ⟨f, p, -, q, r⟩ := exists_separating (h2 j (j + (m + 1)) (by omega))
    exact arg_add p q r
  have per : ∀ m, D m N = D m 0 := fun m => by
    simp only [D]
    rw [show N + m = m + N by ring, hP, show P N = P 0 + τ by rw [← hP, Nat.zero_add], Nat.zero_add]
    ring
  have hstep : ∀ m, 1 ≤ m → R (m + 1) = R m := fun m hm => by
    have a1 : R m = ∑ j ∈ Finset.range N, u m j + ∑ j ∈ Finset.range N, v m j := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => (e1 m j hm).symm
    have a2 : R (m + 1) = ∑ j ∈ Finset.range N, v m j + ∑ j ∈ Finset.range N, u m (j + 1) := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => (e2 m j hm).symm
    have a3 : ∑ j ∈ Finset.range N, u m (j + 1) = ∑ j ∈ Finset.range N, u m j := by
      have b1 := Finset.sum_range_succ (u m) N
      have b2 := Finset.sum_range_succ' (u m) N
      have b3 : u m N = u m 0 := by simp only [u, per]
      linarith
    rw [a1, a2, a3, add_comm]
  have hR : ∀ m, 1 ≤ m → R m = R 1 := fun m hm => by
    induction m, hm using Nat.le_induction with
    | base => rfl
    | succ m hm ih => rw [hstep m hm, ih]
  have hRN : R N = 0 := Finset.sum_eq_zero fun j _ => by
    have hD : ∀ j, D N j = τ := fun j => by simp only [D, hP]; ring
    rw [hD, hD]
    obtain h | h := eq_or_ne τ 0
    · simp [h]
    · rw [div_self h, arg_one]
  exact (hR N hN).symm.trans hRN

end QOU.HyperbolicVolume.Turning
