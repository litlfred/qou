/-
Departure of the multiplicative Jucys–Murphy element from the classical identity
(bean qou-wlkl; follow-on to `QOU.StandardModel.ConnectedHOrder`, bean qou-ase8).

`J_m = T_{m-1} ⋯ T_1 T_1 ⋯ T_{m-1}` has classical image the identity permutation, so its
classical section is `1` and its departure is `J_m - 1`. Over a generic ring `A` with a
central element `h` and generators satisfying `T * T = 1 + h * T`, every such nested
conjugate departs from `1` by a multiple of `h`: its h-order is at least one, for every `m`.
No archimedean input, no measured value. Reading under test: `J_m` as the derivative word.
-/
import Mathlib.Tactic.NoncommRing

namespace QOU.StandardModel.JucysMurphyDeparture

variable {A : Type*} [Ring A] (h : A)

/-- One Jucys–Murphy step: if `J = 1 + h X` and `T * T = 1 + h T`, then
`T J T = 1 + h (T + T X T)`. -/
theorem jm_step (hc : ∀ a : A, h * a = a * h) (T J X : A)
    (hq : T * T = 1 + h * T) (hJ : J = 1 + h * X) :
    T * J * T = 1 + h * (T + T * X * T) := by
  rw [hJ]
  calc T * (1 + h * X) * T = T * T + T * h * X * T := by noncomm_ring
    _ = T * T + h * T * X * T := by rw [← hc T]
    _ = 1 + h * (T + T * X * T) := by rw [hq]; noncomm_ring

/-- Nested conjugation of `1` by any list of Hecke generators departs from `1` by a
multiple of `h`. With the list `[T_{m-1}, …, T_1]` the fold is `J_m`. -/
theorem jm_departure (hc : ∀ a : A, h * a = a * h) :
    ∀ l : List A, (∀ T ∈ l, T * T = 1 + h * T) →
      ∃ X : A, l.foldr (fun T J => T * J * T) 1 = 1 + h * X
  | [], _ => ⟨0, by simp⟩
  | T :: l, hl => by
      obtain ⟨X, hX⟩ := jm_departure hc l (fun S hS => hl S (List.mem_cons_of_mem T hS))
      exact ⟨T + T * X * T,
        jm_step h hc T _ X (hl T List.mem_cons_self) hX⟩

/-- `J_2 = T_1²` departs from `1` by exactly `h T_1`. -/
theorem j2_departure (T : A) (hq : T * T = 1 + h * T) : T * T - 1 = h * T := by
  rw [hq]; abel

/-- `J_3 = T_2 T_1 T_1 T_2` departs from `1` by `h (T_2 + T_2 T_1 T_2)`; the h¹ coefficient
specialises at `h = 0` to the transpositions `(2 3) + (1 3)`, the classical additive
Jucys–Murphy element. -/
theorem j3_departure (hc : ∀ a : A, h * a = a * h) (T1 T2 : A)
    (h1 : T1 * T1 = 1 + h * T1) (h2 : T2 * T2 = 1 + h * T2) :
    T2 * (T1 * T1) * T2 - 1 = h * (T2 + T2 * T1 * T2) := by
  rw [jm_step h hc T2 (T1 * T1) T1 h2 h1]; abel

end QOU.StandardModel.JucysMurphyDeparture
