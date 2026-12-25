/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# Klein's quotient map

`quot : [x : y] ↦ [face³ : 1728 vtx⁵]` is a map of degree 60 from the projective line to itself.

* `quot_eq_iff`: it takes the same value at two points exactly when `A₅` carries one to the other.
* `quot_surjective`: it is onto when every polynomial over `K` of degree other than zero has a root,
  that is, when `K` is an algebraically closed field.

So the projective line is its own quotient by the icosahedral action.

Source: F. Klein, *Lectures on the Icosahedron* (1884), [klein1888].
-/
import MathlibExt.KleinIcosahedral.Action
import MathlibExt.KleinIcosahedral.Separation
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.ComputeDegree

namespace KleinIcosahedral

variable {K : Type*} [CommRing K] [IsDomain K] {z : K}

/-- The face form and the vertex form have no common zero. -/
theorem forms_ne (h5 : (5 : K) ≠ 0) {x y : K} (hv : (x, y) ≠ (0 : K × K)) (hf : face x y = 0)
    (hn : vtx x y = 0) : False := by
  have hf' : dA x y ^ 2 - 228 * dA x y * dB x y + 496 * dB x y ^ 2 = 0 := by
    rw [← neg_eq_zero, ← hf]; unfold face dA dB; ring
  have hb : dB x y = 0 := by
    have h0 : dB x y * (dA x y + 11 * dB x y) = 0 := by
      calc _ = vtx x y * (x * y) ^ 4 := by unfold vtx dA dB; ring
        _ = 0 := by rw [hn, zero_mul]
    rcases mul_eq_zero.mp h0 with h | h
    · exact h
    · have : (5 : K) ^ 5 * dB x y ^ 2 = 0 := by
        linear_combination hf' - (dA x y - 239 * dB x y) * h
      simpa [h5] using this
  have ha : dA x y = 0 := by
    rw [hb] at hf'
    simpa using hf'
  unfold dA at ha
  unfold dB at hb
  apply hv
  rcases mul_eq_zero.mp hb with h | h
  · have hx : x = 0 := by simpa using h
    have hy : y = 0 := by simpa [hx] using ha
    rw [hx, hy]; rfl
  · have hy : y = 0 := by simpa using h
    have hx : x = 0 := by simpa [hy] using ha
    rw [hx, hy]; rfl

theorem c1728 (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) : (1728 : K) ≠ 0 := by
  have : (1728 : K) = 2 ^ 6 * 3 ^ 3 := by norm_num
  rw [this]
  exact mul_ne_zero (pow_ne_zero _ h2) (pow_ne_zero _ h3)

theorem quot_ne (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) (hz : IsPrimitiveRoot z 5) {x y : K}
    (hv : (x, y) ≠ (0 : K × K)) : (face x y ^ 3, 1728 * vtx x y ^ 5) ≠ (0 : K × K) := by
  intro e
  simp only [Prod.mk_eq_zero, mul_eq_zero, c1728 h2 h3, false_or] at e
  exact forms_ne (five_ne hz) hv (by simpa using e.1) (by simpa using e.2)

/-- Klein's quotient map `[x : y] ↦ [face³ : 1728 vtx⁵]`. -/
def quot (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) (hz : IsPrimitiveRoot z 5) : Line K → Line K :=
  Quotient.lift
    (fun v => pt (face v.1.1 v.1.2 ^ 3) (1728 * vtx v.1.1 v.1.2 ^ 5) (quot_ne h2 h3 hz v.2))
    fun v w (e : v.1.1 * w.1.2 = v.1.2 * w.1.1) => pt_congr <| by
      have h := separation (cyclo hz) v.1.1 v.1.2 w.1.1 w.1.2
      have e5 : v.1.1 ^ 5 * w.1.2 ^ 5 - v.1.2 ^ 5 * w.1.1 ^ 5 = 0 := by
        rw [← mul_pow, ← mul_pow, e, sub_self]
      rw [dihedral_factor, e5, mul_zero, zero_mul] at h
      linear_combination 1728 * h

variable (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)

theorem quot_pt (hz : IsPrimitiveRoot z 5) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    quot h2 h3 hz (pt x y hv)
      = pt (face x y ^ 3) (1728 * vtx x y ^ 5) (quot_ne h2 h3 hz hv) := rfl

theorem quot_pt_eq_iff (hz : IsPrimitiveRoot z 5) {x y X Y : K} (hv : (x, y) ≠ (0 : K × K))
    (hw : (X, Y) ≠ (0 : K × K)) : quot h2 h3 hz (pt x y hv) = quot h2 h3 hz (pt X Y hw)
      ↔ face x y ^ 3 * vtx X Y ^ 5 - face X Y ^ 3 * vtx x y ^ 5 = 0 := by
  rw [quot_pt, quot_pt, pt_eq_iff]
  constructor
  · intro e
    refine (mul_eq_zero.mp (?_ : (1728 : K) * _ = 0)).resolve_left (c1728 h2 h3)
    linear_combination e
  · intro e; linear_combination 1728 * e

/-- The permutations of the line that preserve the quotient map. -/
def quotSub (hz : IsPrimitiveRoot z 5) : Subgroup (Equiv.Perm (Line K)) where
  carrier := {f | ∀ p, quot h2 h3 hz (f p) = quot h2 h3 hz p}
  one_mem' := fun _ => rfl
  mul_mem' := fun {f g} hf hg p => (hf (g p)).trans (hg p)
  inv_mem' := fun {f} hf p => by
    have := hf (f⁻¹ p)
    rw [Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
    exact this.symm

theorem unit_ne (hz : IsPrimitiveRoot z 5) : 5 * (z + z ^ 4) - 3 ≠ 0 := by
  intro e
  have ht := golden hz
  generalize z + z ^ 4 = t at *
  exact one_ne_zero (α := K) (by linear_combination (5 * t + 8) * e - 25 * ht)

theorem quot_act (hz : IsPrimitiveRoot z 5) (g : A5) (p : Line K) :
    quot h2 h3 hz (act hz g p) = quot h2 h3 hz p := by
  refine homOfRel_mem (rel hz) (quotSub h2 h3 hz) ?_ ?_ ?_ g p
  · refine Line.ind fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rS_pow_pt hz 1 x y hv
    rw [pow_one] at e1
    rw [e1, quot_pt_eq_iff]
    simp only [face, vtx]
    have h := hz.pow_eq_one
    have e5 : (z ^ 1 * x) ^ 5 = x ^ 5 := by rw [pow_one, mul_pow, h, one_mul]
    have e10 : (z ^ 1 * x) ^ 10 = x ^ 10 := by
      calc _ = ((z ^ 1 * x) ^ 5) ^ 2 := by ring
        _ = _ := by rw [e5]; ring
    have e15 : (z ^ 1 * x) ^ 15 = x ^ 15 := by
      calc _ = ((z ^ 1 * x) ^ 5) ^ 3 := by ring
        _ = _ := by rw [e5]; ring
    have e20 : (z ^ 1 * x) ^ 20 = x ^ 20 := by
      calc _ = ((z ^ 1 * x) ^ 5) ^ 4 := by ring
        _ = _ := by rw [e5]; ring
    rw [mul_assoc (z ^ 1 * x), mul_pow (z ^ 1 * x), e5, e10, e15, e20]
    ring
  · refine Line.ind fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rT_pt hz x y hv
    rw [e1, eq_comm, quot_pt_eq_iff, separation (cyclo hz)]
    have h := dihedral_turn (golden hz) x y
      (dA ((z + z ^ 4) * x + y) (x - (z + z ^ 4) * y))
      (dB ((z + z ^ 4) * x + y) (x - (z + z ^ 4) * y))
    rw [mul_comm (dB _ _), sub_self] at h
    rw [(mul_eq_zero.mp h.symm).resolve_left (unit_ne hz)]
    ring
  · refine Line.ind fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rU_pt x y hv
    rw [e1, quot_pt_eq_iff]
    simp only [face, vtx]
    ring

theorem act_word (hz : IsPrimitiveRoot z 5) (n : ℕ) :
    act hz (aS ^ n) = rS hz ^ n ∧ act hz aT = rT hz ∧ act hz aU = rU K := by
  refine ⟨?_, homOfRel_t _, homOfRel_u _⟩
  rw [map_pow]
  exact congrArg (· ^ n) (homOfRel_s _)

theorem exists_pow (hz : IsPrimitiveRoot z 5) {P R : K} (h : P ^ 5 = R ^ 5) :
    ∃ k : ℕ, z ^ k * P = R := by
  have hp : (R - P) * (R - z * P) * (R - z ^ 2 * P) * (R - z ^ 3 * P) * (R - z ^ 4 * P) = 0 := by
    linear_combination (P^5 - P*R^4 + z^6*(-P^5 + P^4*R) + z^5*(P^5 - P^3*R^2) + z^3*(-P^3*R^2 + P^2*R^3) + z*(-P^5 + P^2*R^3)) * cyclo hz - h
  rcases mul_eq_zero.mp hp with hp | hp
  · rcases mul_eq_zero.mp hp with hp | hp
    · rcases mul_eq_zero.mp hp with hp | hp
      · rcases mul_eq_zero.mp hp with hp | hp
        · exact ⟨0, by linear_combination -hp⟩
        · exact ⟨1, by linear_combination -hp⟩
      · exact ⟨2, by linear_combination -hp⟩
    · exact ⟨3, by linear_combination -hp⟩
  · exact ⟨4, by linear_combination -hp⟩

/-- Two points with the same dihedral invariant lie in one orbit. -/
theorem dihedral_orbit (hz : IsPrimitiveRoot z 5) {x y X Y : K} (hv : (x, y) ≠ (0 : K × K))
    (hw : (X, Y) ≠ (0 : K × K)) (h : dA x y * dB X Y - dB x y * dA X Y = 0) :
    ∃ g : A5, act hz g (pt x y hv) = pt X Y hw := by
  rw [dihedral_factor] at h
  rcases mul_eq_zero.mp h with h | h
  · obtain ⟨k, hk⟩ := exists_pow hz (P := -y * Y) (R := x * X)
      (by linear_combination -h)
    refine ⟨aS ^ k * aU, ?_⟩
    obtain ⟨h1, e1⟩ := rU_pt x y hv
    obtain ⟨h2, e2⟩ := rS_pow_pt hz k _ _ h1
    rw [map_mul, (act_word hz k).1, (act_word hz k).2.2, Equiv.Perm.mul_apply, e1, e2]
    exact pt_congr (by linear_combination hk)
  · obtain ⟨k, hk⟩ := exists_pow hz (P := x * Y) (R := y * X) (by linear_combination h)
    refine ⟨aS ^ k, ?_⟩
    obtain ⟨h2, e2⟩ := rS_pow_pt hz k x y hv
    rw [(act_word hz k).1, e2]
    exact pt_congr (by linear_combination hk)

/-- **Klein's separation theorem.** The quotient map takes the same value at two points exactly
when the icosahedral group carries one to the other. -/
theorem quot_eq_iff (hz : IsPrimitiveRoot z 5) (p q : Line K) :
    quot h2 h3 hz p = quot h2 h3 hz q ↔ ∃ g : A5, act hz g p = q := by
  constructor
  swap
  · rintro ⟨g, rfl⟩; exact (quot_act h2 h3 hz g p).symm
  revert q
  induction p using Line.ind with | h x y hv => ?_
  intro q
  induction q using Line.ind with | h X Y hw => ?_
  rw [quot_pt_eq_iff, separation (cyclo hz)]
  intro h
  rcases mul_eq_zero.mp h with h | h
  · exact dihedral_orbit hz hv hw h
  have turn : ∀ k : ℕ, turned (z ^ k * x) y (dA X Y) (dB X Y) = 0 →
      ∃ g : A5, act hz g (pt x y hv) = pt X Y hw := by
    intro k hk
    obtain ⟨h1, e1⟩ := rS_pow_pt hz k x y hv
    obtain ⟨h2, e2⟩ := rT_pt hz _ _ h1
    have hd := dihedral_turn (golden hz) (z ^ k * x) y (dA X Y) (dB X Y)
    rw [hk, mul_zero] at hd
    obtain ⟨g, hg⟩ := dihedral_orbit hz h2 hw hd
    refine ⟨g * (aT * aS ^ k), ?_⟩
    rw [map_mul, map_mul, (act_word hz k).1, (act_word hz k).2.1, Equiv.Perm.mul_apply,
      Equiv.Perm.mul_apply, e1, e2, hg]
  rcases mul_eq_zero.mp h with h | h
  · rcases mul_eq_zero.mp h with h | h
    · rcases mul_eq_zero.mp h with h | h
      · rcases mul_eq_zero.mp h with h | h
        · exact turn 0 (by rw [pow_zero, one_mul]; exact h)
        · exact turn 1 (by rw [pow_one]; exact h)
      · exact turn 2 h
    · exact turn 3 h
  · exact turn 4 h

open Polynomial in
/-- When every polynomial of degree other than zero has a root, the quotient map is onto. -/
theorem quot_surjective (hK : ∀ p : K[X], p.degree ≠ 0 → ∃ x, p.IsRoot x)
    (hz : IsPrimitiveRoot z 5) :
    Function.Surjective (quot h2 h3 hz) := by
  refine Line.ind fun a b hv => ?_
  by_cases hb : b = 0
  · refine ⟨pt 1 0 (by simp), ?_⟩
    rw [quot_pt]
    exact pt_congr (by simp [hb, vtx])
  · let F : K[X] := face X 1
    let V : K[X] := vtx X 1
    have hF : F.natDegree = 20 := by
      show (face (X : K[X]) 1).natDegree = 20
      have : face (X : K[X]) 1 = -X ^ 20 + 228 * X ^ 15 - 494 * X ^ 10 - 228 * X ^ 5 - 1 := by
        unfold face; ring
      rw [this]
      compute_degree!
    have hV : V.natDegree ≤ 11 := by
      show (vtx (X : K[X]) 1).natDegree ≤ 11
      unfold vtx
      compute_degree
    have d1 : (C b * F ^ 3).natDegree = 60 := by
      rw [natDegree_C_mul hb, natDegree_pow, hF]
    have d2 : (C (a * 1728) * V ^ 5).natDegree < (C b * F ^ 3).natDegree := by
      rw [d1]
      calc _ ≤ (V ^ 5).natDegree := natDegree_C_mul_le _ _
        _ ≤ 5 * V.natDegree := natDegree_pow_le
        _ < 60 := by omega
    have hd : (C b * F ^ 3 - C (a * 1728) * V ^ 5).degree ≠ 0 := by
      intro e
      have e' := natDegree_eq_of_degree_eq_some (n := 0) e
      rw [natDegree_sub_eq_left_of_natDegree_lt d2, d1] at e'
      exact absurd e' (by decide)
    obtain ⟨x, hx⟩ := hK _ hd
    refine ⟨pt x 1 (by simp), ?_⟩
    rw [quot_pt]
    refine pt_congr ?_
    have eF : F.eval x = face x 1 := by simp [F, face]
    have eV : V.eval x = vtx x 1 := by simp [V, vtx]
    simp only [IsRoot.def, eval_sub, eval_mul, eval_C, eval_pow, eF, eV] at hx
    linear_combination hx

end KleinIcosahedral
