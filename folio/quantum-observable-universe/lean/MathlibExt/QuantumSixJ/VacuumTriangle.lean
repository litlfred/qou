/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.RacahPentagon
import MathlibExt.QuantumSixJ.ZeroColour

set_option autoImplicit false

/-!
# The 2-3 move with a vacuum triangle

In the pentagon identity the triangle `0 2 4` gets the colour `0`. Then the edges from `1` to it have one colour `a`, and the
edges from `3` one colour `b`.

* `racah_face`: a tetrahedron with one edge of colour `0` cancels the weight of its face.
* `vacuum_triangle`: the three tetrahedra around the edge `1 3` cancel against the three faces, and the sum over the colour of
  this edge is `loopVal a * loopVal b`.
* `sum_even`: `[2] + [4] + ⋯ + [2 n] = [n] [n + 1]` in every commutative ring.
* `neighbours`: for `a = n`, `b = n + 1` the colours of the new edge are `1, 3, …, 2 n + 1`.
-/

namespace MathlibExt.QuantumSixJ

open Finset

variable {R : Type*} [CommRing R]

/-- **The even numbers add up**: `[2] + [4] + ⋯ + [2 n] = [n] [n + 1]`. -/
theorem sum_even (δ : R) (n : ℕ) : ∑ k ∈ range n, qInt δ (2 * k + 2) = qInt δ n * qInt δ (n + 1) := by
  induction n with
  | zero => simp [qInt]
  | succ n ih =>
    have h := qInt_add_succ δ n (n + 1)
    rw [sum_range_succ, ih, show 2 * n + 2 = n + (n + 1) + 1 by ring, h]; ring

theorem neighbours (n x : ℕ) : Face n (n + 1) x ↔ ∃ k ≤ n, x = 2 * k + 1 := by
  unfold Face
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨x / 2, by omega, by omega⟩
  · rintro ⟨k, hk, rfl⟩; refine ⟨by omega, by omega, by omega, by omega⟩

/-- One edge of colour `0` and a good face `a b x`. -/
theorem racah_face (δ : R) {a b x s : ℕ} (hs : a + b + x = 2 * s) (h : Face a b x) (hu : IsUnit (qFact δ (s + 1))) :
    faceInv δ a b x * racahSum δ ![a, b, s, s] ![s, s, a + b] = 1 := by
  unfold Face at h
  have z := racahSum_zero_edge δ (x := a) (y := b) (T := s) (by omega) (by omega) (by omega)
  have e1 : (a + b + x) / 2 = s := by omega
  have e2 : (a + b - x) / 2 = a + b - s := by omega
  have e3 : (b + x - a) / 2 = s - a := by omega
  have e4 : (a + x - b) / 2 = s - b := by omega
  unfold faceInv
  rw [e1, e2, e3, e4]
  have sg : ((-1 : R) ^ s) * (-1) ^ s = 1 := by rw [← mul_pow]; simp
  have iv := Ring.mul_inverse_cancel _ hu
  calc _ = (-1) ^ s * Ring.inverse (qFact δ (s + 1)) * (racahSum δ ![a, b, s, s] ![s, s, a + b] *
        (qFact δ (s - a) * qFact δ (s - b) * qFact δ (a + b - s))) := by ring
    _ = ((-1) ^ s * (-1) ^ s) * (qFact δ (s + 1) * Ring.inverse (qFact δ (s + 1))) := by rw [z]; ring
    _ = 1 := by rw [sg, iv, one_mul]

theorem perm_racah (δ : R) {a a' : Fin 4 → ℕ} {b b' : Fin 3 → ℕ} (σ : Equiv.Perm (Fin 4)) (τ : Equiv.Perm (Fin 3))
    (ha : a' = a ∘ σ) (hb : b' = b ∘ τ) : racahSum δ a' b' = racahSum δ a b := by
  rw [ha, hb, racahSum_comp_perm]

/-- **The flip with a vacuum triangle.** In the pentagon identity the colours of `02`, `04`, `24` are `0`. Every
tetrahedron around the new edge cancels one face, and the sum over the colour `x` of the new edge is left with the loop
weight alone. -/
theorem vacuum_triangle (δ : R) {M a b N : ℕ} (hu : ∀ n ≤ M, IsUnit (qInt δ (n + 1))) (hN : a + b < N) (hM : a + b ≤ M) :
    (∀ x, Face a b x →
      faceInv δ a b x * faceInv δ a x b * faceInv δ x a b *
        (tetra δ a 0 b a x b * tetra δ a b 0 x a b * tetra δ a x a b 0 b) = 1) ∧
    ∑ x ∈ range N, (if Face a b x then loopVal δ x else 0) = loopVal δ a * loopVal δ b := by
  have hq : ∀ m ≤ M + 1, IsUnit (qFact δ m) := fun m hm => isUnit_qFact δ m fun i hi hi' => by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hi
    exact hu j (by omega)
  have one : ∀ x, Face a b x →
      faceInv δ a b x * faceInv δ a x b * faceInv δ x a b *
        (tetra δ a 0 b a x b * tetra δ a b 0 x a b * tetra δ a x a b 0 b) = 1 := fun x h => by
    have h' := h
    unfold Face at h
    obtain ⟨s, hs⟩ := h.1
    have r := racah_face δ hs h' (hq _ (by omega))
    have f1 : faceInv δ a x b = faceInv δ a b x := by
      unfold faceInv
      rw [show a + x + b = a + b + x by ring, show x + b - a = b + x - a by omega]; ring
    have f2 : faceInv δ x a b = faceInv δ a b x := by
      unfold faceInv
      rw [show x + a + b = a + b + x by ring, show x + a - b = a + x - b by omega, show x + b - a = b + x - a by omega]; ring
    have t1 : tetra δ a 0 b a x b = racahSum δ ![a, b, s, s] ![s, s, a + b] := by
      unfold tetra
      rw [ite_eq_left (by unfold Faces Face; omega)]
      refine perm_racah δ (Equiv.swap 1 2) (Equiv.swap 1 2) ?_ ?_ <;> funext i <;> fin_cases i <;>
        simp [Equiv.swap_apply_def] <;> omega
    have t2 : tetra δ a b 0 x a b = racahSum δ ![a, b, s, s] ![s, s, a + b] := by
      unfold tetra
      rw [ite_eq_left (by unfold Faces Face; omega)]
      refine perm_racah δ ((Equiv.swap 0 2).trans (Equiv.swap 0 1)) 1 ?_ ?_ <;> funext i <;> fin_cases i <;>
        simp [Equiv.swap_apply_def] <;> omega
    have t3 : tetra δ a x a b 0 b = racahSum δ ![a, b, s, s] ![s, s, a + b] := by
      unfold tetra
      rw [ite_eq_left (by unfold Faces Face; omega)]
      refine perm_racah δ ((Equiv.swap 0 3).trans (Equiv.swap 0 1)) (Equiv.swap 1 2) ?_ ?_ <;> funext i <;> fin_cases i <;>
        simp [Equiv.swap_apply_def] <;> omega
    rw [f1, f2, t1, t2, t3]
    linear_combination ((faceInv δ a b x * racahSum δ ![a, b, s, s] ![s, s, a + b]) ^ 2
      + faceInv δ a b x * racahSum δ ![a, b, s, s] ![s, s, a + b] + 1) * r
  refine ⟨one, ?_⟩
  have p := racah_pentagon δ (c01 := a) (c02 := 0) (c03 := b) (c04 := 0) (c12 := a) (c14 := a) (c23 := b) (c24 := 0)
    (c34 := b) hu hN hM hM hM (by omega)
  have lp : ∀ c ≤ M, racahSum δ ![c, c, 0, c] ![c, c, c] = loopVal δ c := fun c hc => by
    have z := racahSum_zero_edge δ (x := 0) (y := c) (T := c) (by omega) le_rfl (by omega)
    have e : racahSum δ ![c, c, 0, c] ![c, c, c] = racahSum δ ![0, c, c, c] ![c, c, 0 + c] := by
      refine perm_racah δ (Equiv.swap 0 2) 1 ?_ ?_ <;> funext i <;> fin_cases i <;> simp [Equiv.swap_apply_def]
    rw [e]
    refine (hq c (by omega)).mul_right_cancel ?_
    simp only [Nat.sub_self, Nat.sub_zero, zero_add, qFact, prod_range_zero, prod_range_succ, mul_one] at z ⊢
    rw [z, loopVal]; ring
  have ta : tetra δ a 0 0 a a 0 = loopVal δ a := by
    rw [← lp a (by omega)]; unfold tetra
    rw [ite_eq_left (by unfold Faces Face; omega)]
    congr 1 <;> funext i <;> fin_cases i <;> simp <;> omega
  have tb : tetra δ 0 b 0 b 0 b = loopVal δ b := by
    rw [← lp b (by omega)]; unfold tetra
    rw [ite_eq_left (by unfold Faces Face; omega)]
    refine perm_racah δ (Equiv.swap 1 2) 1 ?_ ?_ <;> funext i <;> fin_cases i <;>
      simp [Equiv.swap_apply_def] <;> omega
  have f0 : faceInv δ 0 0 0 = 1 := by simp [faceInv, qFact, qInt]
  rw [ta, tb, f0, one_mul] at p
  rw [← p]
  refine sum_congr rfl fun x _ => ?_
  split_ifs with h
  · linear_combination (-loopVal δ x) * one x h
  · rw [show tetra δ a 0 b a x b = 0 from ite_eq_right fun k => h k.2.1]; ring

end MathlibExt.QuantumSixJ
