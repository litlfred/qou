/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic

/-!
# QOU.StandardModel.CrossingDressing — one crossing on the three-strand magnetic operator

The isovector magnetic operator of three strands is `∑ᵢ σᵢ ⊗ τᵢ` (up to the factor of
`AxialVectorCoincidence.axial_eq_two_isovector`), and a crossing acts on spin and isospin together
by conjugation with `X = Ř ⊗ Ř`. This file answers three questions about that dressing, over an
arbitrary commutative ring.

* `second_commutator`: let `f` be a linear functional on a ring `A` for which `X + X⁻¹` acts as a
  scalar `c` from both sides. Then
  `f [X, [X, M]] = (f (X M X⁻¹) − f M) + (f (X⁻¹ M X) − f M)`.
  So the second-order term is, exactly, the sum of the shifts by the two opposite crossings; no
  higher order is dropped. On the proton state the hypothesis holds with `c = q² + q⁻²`
  (`fst_scalar`, `snd_scalar`).
* `shift_proportional`: if two operators satisfy `M' = r • M`, every linear dressing moves them in
  the same proportion. The axial and the isovector magnetic operators of the three strands are
  proportional, so no linear dressing whatever can move one and leave the other in place. A rule
  that dresses only the vector current is therefore extra data, attached to the current and not to
  the operator (`no_selective_dressing`).
* `over_first`, `under_first`, `over_second`, `under_second`: the shift of the proton expectation
  by one crossing. The state is the sum over an orthonormal basis of the spin-½ multiplicity
  space, so the expectation of `∑ᵢ aᵢ ⊗ aᵢ` is `½ ∑ᵢ tr(P aᵢ P aᵢᵀ)` with `P` the projector. In
  the weight space spanned by the three positions of the flipped strand, `[3] P = [3] − d dᵀ` with
  `d = (q⁻¹, 1, q)`, and `ev` is `2 [3]²` times the expectation. The results say that the
  expectation is `3 − 4/[3]` before dressing, and that the first and the second crossing add
  `4 h² q⁻² / [3]` and `4 h² q² / [3]`, for either sign of the crossing.

Nothing here derives the choice "dress once" for the magnetic current. No measured value is used.
-/

namespace QOU.StandardModel.CrossingDressing

section general

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The second commutator is the sum of the two one-crossing shifts.** -/
theorem second_commutator (f : A →ₗ[R] R) (c : R) (X Xi M : A) (h1 : X * Xi = 1) (h2 : Xi * X = 1)
    (hl : ∀ a, f ((X + Xi) * a) = c * f a) (hr : ∀ a, f (a * (X + Xi)) = c * f a) :
    f (X * (X * M - M * X) - (X * M - M * X) * X) =
      (f (X * M * Xi) - f M) + (f (Xi * M * X) - f M) := by
  have e1 : f (X * (X * M)) = c * f (X * M) - f M := by
    have := hl (X * M)
    rw [add_mul, ← mul_assoc Xi X M, h2, one_mul, map_add] at this
    linear_combination this
  have e2 : f (M * X * X) = c * f (M * X) - f M := by
    have := hr (M * X)
    rw [mul_add, mul_assoc M X Xi, h1, mul_one, map_add] at this
    linear_combination this
  have e3 : f (X * M * X) = c * f (X * M) - f (X * M * Xi) := by
    have := hr (X * M)
    rw [mul_add, map_add] at this
    linear_combination this
  have e4 : f (X * M * X) = c * f (M * X) - f (Xi * M * X) := by
    have := hl (M * X)
    rw [add_mul, map_add, ← mul_assoc, ← mul_assoc] at this
    linear_combination this
  have e : X * (X * M - M * X) - (X * M - M * X) * X =
      X * (X * M) - X * M * X - X * M * X + M * X * X := by noncomm_ring
  rw [e]
  simp only [map_add, map_sub]
  linear_combination e1 + e2 - e3 - e4

variable {V : Type*} [AddCommGroup V] [Module R V]

/-- Proportional operators are moved in proportion by every linear dressing `D`. -/
theorem shift_proportional (D : V →ₗ[R] V) (f : V →ₗ[R] R) (r : R) {M M' : V} (h : M' = r • M) :
    f (D M') - f M' = r * (f (D M) - f M) := by
  subst h; simp only [map_smul, smul_eq_mul]; ring

/-- **No linear dressing is selective.** If the two operators are proportional by a unit, a dressing
that leaves the expectation of one in place leaves that of the other in place. -/
theorem no_selective_dressing (D : V →ₗ[R] V) (f : V →ₗ[R] R) {r : R} (hr : IsUnit r) {M M' : V}
    (h : M' = r • M) : f (D M') = f M' ↔ f (D M) = f M := by
  rw [← sub_eq_zero, shift_proportional D f r h, hr.mul_right_eq_zero, sub_eq_zero]

end general

section threeStrands

variable {R : Type*} [CommRing R]

/-- Operators on the weight space of one flipped strand; the index is the number of strands to the
right of it. -/
abbrev Op (R : Type*) := Fin 3 → Fin 3 → R

/-- `[3] = q² + 1 + q⁻²`, with `p = q⁻¹`. -/
def three (q p : R) : R := q ^ 2 + 1 + p ^ 2

/-- `[3]` times the projector on the spin-½ part: `[3] − d dᵀ`, `d = (q⁻¹, 1, q)`. -/
def proj (q p : R) : Op R :=
  ![![three q p - p * p, -(p * 1), -(p * q)],
    ![-(1 * p), three q p - 1 * 1, -(1 * q)],
    ![-(q * p), -(q * 1), three q p - q * q]]

/-- The first crossing `Ř ⊗ 1`. -/
def fst (q p : R) : Op R := ![![q, 0, 0], ![0, 0, 1], ![0, 1, q - p]]

/-- Its inverse, `Ř − (q − q⁻¹)`. -/
def fstInv (q p : R) : Op R := ![![p, 0, 0], ![0, -(q - p), 1], ![0, 1, 0]]

/-- The second crossing `1 ⊗ Ř`. -/
def snd (q p : R) : Op R := ![![0, 1, 0], ![1, q - p, 0], ![0, 0, q]]

/-- Its inverse. -/
def sndInv (q p : R) : Op R := ![![-(q - p), 1, 0], ![1, 0, 0], ![0, 0, p]]

/-- `σ_z` of strand `i`: `−1` where that strand is the flipped one. -/
def sz (i a : Fin 3) : R := if a = i then -1 else 1

/-- Conjugation of `σ_z` of strand `i`: the entries of `X σ_z Y`. -/
def conj (X Y : Op R) (i : Fin 3) : Op R := fun a b => ∑ c, X a c * sz i c * Y c b

/-- The composite of two operators. -/
def comp (X Y : Op R) : Op R := fun a b => ∑ c, X a c * Y c b

/-- The identity. -/
def one : Op R := fun a b => if a = b then 1 else 0

/-- `2 [3]²` times the proton expectation of `∑ᵢ aᵢ ⊗ aᵢ`. -/
def ev (q p : R) (a : Fin 3 → Op R) : R :=
  ∑ i, ∑ j, ∑ k, comp (comp (proj q p) (a i)) (proj q p) j k * a i j k

variable {q p : R}

theorem fst_mul_inv (h : q * p = 1) : comp (fst q p) (fstInv q p) = one := by
  funext a b; fin_cases a <;> fin_cases b <;> simp [comp, one, fst, fstInv, Fin.sum_univ_three, h]

theorem snd_mul_inv (h : q * p = 1) : comp (snd q p) (sndInv q p) = one := by
  funext a b; fin_cases a <;> fin_cases b <;> simp [comp, one, snd, sndInv, Fin.sum_univ_three, h]

/-- `[3] P` squares to `[3]` times itself. -/
theorem proj_sq : comp (proj q p) (proj q p) = fun a b => three q p * proj q p a b := by
  funext a b
  fin_cases a <;> fin_cases b <;> simp [comp, proj, three, Fin.sum_univ_three] <;> ring

/-- The crossings commute with the projector. -/
theorem fst_comm (h : q * p = 1) : comp (fst q p) (proj q p) = comp (proj q p) (fst q p) := by
  funext a b
  fin_cases a <;> fin_cases b <;> simp [comp, proj, fst, three, Fin.sum_univ_three] <;>
    first
    | ring1
    | linear_combination q * h
    | linear_combination -q * h
    | linear_combination p * h
    | linear_combination -p * h
    | linear_combination h
    | linear_combination -h

theorem snd_comm (h : q * p = 1) : comp (snd q p) (proj q p) = comp (proj q p) (snd q p) := by
  funext a b
  fin_cases a <;> fin_cases b <;> simp [comp, proj, snd, three, Fin.sum_univ_three] <;>
    first
    | ring1
    | linear_combination q * h
    | linear_combination -q * h
    | linear_combination p * h
    | linear_combination -p * h
    | linear_combination h
    | linear_combination -h

/-- The hypothesis of `second_commutator` for the first crossing: on the state `P`, on which `Ř ⊗ Ř`
acts as `P ↦ Ř P Řᵀ` with `Ř` symmetric, `X + X⁻¹` is the scalar `q² + q⁻²`. -/
theorem fst_scalar (h : q * p = 1) (a b : Fin 3) :
    comp (comp (fst q p) (proj q p)) (fst q p) a b +
      comp (comp (fstInv q p) (proj q p)) (fstInv q p) a b = (q ^ 2 + p ^ 2) * proj q p a b := by
  fin_cases a <;> fin_cases b <;>
    simp [comp, proj, fst, fstInv, three, Fin.sum_univ_three] <;> grind

/-- The same for the second crossing. -/
theorem snd_scalar (h : q * p = 1) (a b : Fin 3) :
    comp (comp (snd q p) (proj q p)) (snd q p) a b +
      comp (comp (sndInv q p) (proj q p)) (sndInv q p) a b = (q ^ 2 + p ^ 2) * proj q p a b := by
  fin_cases a <;> fin_cases b <;>
    simp [comp, proj, snd, sndInv, three, Fin.sum_univ_three] <;> grind

/-- The undressed expectation is `3 − 4/[3]`. -/
theorem ev_undressed (h : q * p = 1) :
    ev q p (conj one one) = 2 * three q p ^ 2 * 3 - 2 * three q p * 4 := by
  simp [ev, conj, comp, one, proj, sz, three, Fin.sum_univ_three]
  linear_combination (-8 * (p * q + 1)) * h

/-- **The first crossing adds `4 h² q⁻² / [3]`.** -/
theorem over_first (h : q * p = 1) :
    ev q p (conj (fst q p) (fstInv q p)) =
      ev q p (conj one one) + 2 * three q p * (4 * (q - p) ^ 2 * p ^ 2) := by
  rw [ev_undressed h]
  simp [ev, conj, comp, proj, fst, fstInv, sz, three, Fin.sum_univ_three]
  linear_combination (-(q^2 + 1)*(2*p^2 - 3*p*q^3 - 3*p*q - 3*q^2 + 5)) * h

/-- The opposite first crossing adds the same. -/
theorem under_first (h : q * p = 1) :
    ev q p (conj (fstInv q p) (fst q p)) =
      ev q p (conj one one) + 2 * three q p * (4 * (q - p) ^ 2 * p ^ 2) := by
  rw [ev_undressed h]
  simp [ev, conj, comp, proj, fst, fstInv, sz, three, Fin.sum_univ_three]
  linear_combination (-(q^2 + 1)*(2*p^2 - 3*p*q^3 - 3*p*q - 3*q^2 + 5)) * h

/-- **The second crossing adds `4 h² q² / [3]`.** -/
theorem over_second (h : q * p = 1) :
    ev q p (conj (snd q p) (sndInv q p)) =
      ev q p (conj one one) + 2 * three q p * (4 * (q - p) ^ 2 * q ^ 2) := by
  rw [ev_undressed h]
  simp [ev, conj, comp, proj, snd, sndInv, sz, three, Fin.sum_univ_three]
  linear_combination ((p^2 + 1)*(3*p^3*q + 3*p^2 + 3*p*q - 2*q^2 - 5)) * h

/-- The opposite second crossing adds the same. -/
theorem under_second (h : q * p = 1) :
    ev q p (conj (sndInv q p) (snd q p)) =
      ev q p (conj one one) + 2 * three q p * (4 * (q - p) ^ 2 * q ^ 2) := by
  rw [ev_undressed h]
  simp [ev, conj, comp, proj, snd, sndInv, sz, three, Fin.sum_univ_three]
  linear_combination ((p^2 + 1)*(3*p^3*q + 3*p^2 + 3*p*q - 2*q^2 - 5)) * h

/-- Dressing by both crossings: `[3]` times the expectation is `3[3] − 4 + 4 h² (q² + q⁻²)`, here
multiplied by `2 [3]`. -/
theorem both_crossings (h : q * p = 1) :
    ev q p (conj (fst q p) (fstInv q p)) + ev q p (conj (snd q p) (sndInv q p)) -
        ev q p (conj one one) =
      2 * three q p * (3 * three q p - 4 + 4 * (q - p) ^ 2 * (q ^ 2 + p ^ 2)) := by
  rw [over_first h, over_second h, ev_undressed h]; ring

end threeStrands

end QOU.StandardModel.CrossingDressing
