import MathlibExt.PermFourSum
import Mathlib.Algebra.CharP.Two
import Mathlib.Data.ZMod.Basic

/-!
# Sums modulo two over the permutations of four letters

Two identities modulo two for the tetrahedron `0, 1, 2, 3`: sums over its flags, that is, over the permutations of the vertices, are written as sums
over its edges and its faces.
-/

set_option autoImplicit false

namespace MathlibExt.PermFourWeight

open Equiv Finset

/-- A sum over the permutations with their signs, written out. -/
theorem sum_perm_sign {M : Type*} [AddCommMonoid M] (F : ℤ → Fin 4 → Fin 4 → Fin 4 → Fin 4 → M) :
    ∑ σ : Perm (Fin 4), F (Perm.sign σ : ℤ) (σ 0) (σ 1) (σ 2) (σ 3) =
      F 1 0 1 2 3 + (F (-1) 0 1 3 2 + (F (-1) 0 2 1 3 + (F 1 0 2 3 1 + (F 1 0 3 1 2 + (F (-1) 0 3 2 1 +
      (F (-1) 1 0 2 3 + (F 1 1 0 3 2 + (F 1 1 2 0 3 + (F (-1) 1 2 3 0 + (F (-1) 1 3 0 2 + (F 1 1 3 2 0 +
      (F 1 2 0 1 3 + (F (-1) 2 0 3 1 + (F (-1) 2 1 0 3 + (F 1 2 1 3 0 + (F 1 2 3 0 1 + (F (-1) 2 3 1 0 +
      (F (-1) 3 0 1 2 + (F 1 3 0 2 1 + (F 1 3 1 0 2 + (F (-1) 3 1 2 0 + (F (-1) 3 2 0 1 + F 1 3 2 1 0)))))))))))))))))))))) := by
  have h := congrArg (fun s => (s.map fun t : ℤ × Fin 4 × Fin 4 × Fin 4 × Fin 4 => F t.1 t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2).sum) PermFourSum.perms
  simp only [Multiset.map_map, Function.comp_def] at h
  refine Eq.trans h ?_
  simp only [Multiset.insert_eq_cons, Multiset.map_cons, Multiset.sum_cons, Multiset.map_singleton, Multiset.sum_singleton]

/-- `1` for an even flag and `0` for an odd one. -/
def ev (e : ℤ) : ZMod 2 := if e = 1 then 1 else 0

theorem ev_neg {e : ℤ} (h : e = 1 ∨ e = -1) : ev (-e) = ev e + 1 := by
  rcases h with rfl | rfl <;> decide

/-- The term of a face, on its oriented edges. -/
def cyc (t : Fin 4 → Fin 4 → ZMod 2) (a b c : Fin 4) : ZMod 2 := t a b + t b c + t c a

/-- **The first identity.** The numbers `u` choose a direction on every edge, and `r` is a weight on the faces. -/
theorem sum_weights (σ u : Fin 4 → Fin 4 → ZMod 2) (r : Fin 4 → ZMod 2) (μ : Fin 4 → Fin 4 → ZMod 2) (hσ : ∀ a b, a ≠ b → σ b a = σ a b)
    (hu : ∀ a b, a ≠ b → u b a = u a b + 1) :
    ∑ p : Perm (Fin 4), (ev (Perm.sign p : ℤ) * u (p 0) (p 1) * σ (p 0) (p 1) + u (p 0) (p 1) * r (p 3) * σ (p 0) (p 1) +
        ev (Perm.sign p : ℤ) * r (p 3) * μ (p 3) (p 0)) =
      (σ 0 1 + σ 0 2 + σ 0 3 + σ 1 2 + σ 1 3 + σ 2 3) + ∑ p : Perm (Fin 4), ev (Perm.sign p : ℤ) * (r (p 3) * cyc σ (p 0) (p 1) (p 2)) +
        ∑ k, r k * ∑ a ∈ univ.erase k, μ k a := by
  rw [sum_perm_sign fun e a b c d => ev e * u a b * σ a b + u a b * r d * σ a b + ev e * r d * μ d a,
    sum_perm_sign fun e a b c d => ev e * (r d * cyc σ a b c)]
  have e0 : (univ.erase (0 : Fin 4)) = {1, 2, 3} := by decide
  have e1 : (univ.erase (1 : Fin 4)) = {0, 2, 3} := by decide
  have e2 : (univ.erase (2 : Fin 4)) = {0, 1, 3} := by decide
  have e3 : (univ.erase (3 : Fin 4)) = {0, 1, 2} := by decide
  rw [Fin.sum_univ_four, e0, e1, e2, e3]
  simp only [show ev 1 = 1 from rfl, show ev (-1) = 0 from rfl, cyc]
  rw [hσ 0 1 (by decide), hσ 0 2 (by decide), hσ 0 3 (by decide), hσ 1 2 (by decide), hσ 1 3 (by decide), hσ 2 3 (by decide),
    hu 0 1 (by decide), hu 0 2 (by decide), hu 0 3 (by decide), hu 1 2 (by decide), hu 1 3 (by decide), hu 2 3 (by decide)]
  simp [Finset.sum_insert]
  ring_nf
  have h2 : (2 : ZMod 2) = 0 := rfl
  have h3 : (3 : ZMod 2) = 1 := rfl
  simp only [h2, h3, mul_zero, mul_one, add_zero, zero_add]

/-- The number of a flag, on the face of the flag. It does not depend on the order of the vertices of the face. -/
def orient (t : Fin 4 → Fin 4 → ZMod 2) (e : ℤ) (a b c : Fin 4) : ZMod 2 := cyc t a b c + ev e + 1

/-- The number at the first pair of edges. -/
def numA (s : Fin 4 → Fin 4 → ZMod 2) : ZMod 2 := s 1 3 + s 0 2 + s 1 2 + s 0 3

/-- The number at the second pair of edges. -/
def numB (s : Fin 4 → Fin 4 → ZMod 2) : ZMod 2 := s 1 2 + s 0 3 + s 2 3 + s 0 1 + 1

/-- **The second identity.** Here `s` and `t` change by `1` when the direction of an edge changes. -/
theorem sum_orient (s t : Fin 4 → Fin 4 → ZMod 2) (hs : ∀ a b, a ≠ b → s b a = s a b + 1) (ht : ∀ a b, a ≠ b → t b a = t a b + 1) :
    numB s * numA t + numA s * numB t + (s 1 2 + s 0 3) + (t 1 2 + t 0 3) =
      (∑ p : Perm (Fin 4), ev (Perm.sign p : ℤ) * (orient t (Perm.sign p : ℤ) (p 0) (p 1) (p 2) * cyc (fun a b => s a b + t a b) (p 0) (p 1) (p 2))) +
        ((s 0 1 + t 0 1) + (s 0 2 + t 0 2) + (s 0 3 + t 0 3) + (s 1 2 + t 1 2) + (s 1 3 + t 1 3) + (s 2 3 + t 2 3)) := by
  rw [sum_perm_sign fun e a b c d => ev e * (orient t e a b c * cyc (fun a b => s a b + t a b) a b c)]
  simp only [show ev 1 = 1 from rfl, show ev (-1) = 0 from rfl, cyc, orient, numA, numB]
  rw [hs 0 1 (by decide), hs 0 2 (by decide), hs 0 3 (by decide), hs 1 2 (by decide), hs 1 3 (by decide), hs 2 3 (by decide),
    ht 0 1 (by decide), ht 0 2 (by decide), ht 0 3 (by decide), ht 1 2 (by decide), ht 1 3 (by decide), ht 2 3 (by decide)]
  ring_nf
  simp only [show (2 : ZMod 2) = 0 from rfl, show (6 : ZMod 2) = 0 from rfl, show (22 : ZMod 2) = 0 from rfl,
    show (40 : ZMod 2) = 0 from rfl, show (19 : ZMod 2) = 1 from rfl,
    show (25 : ZMod 2) = 1 from rfl, show (31 : ZMod 2) = 1 from rfl,
    show (49 : ZMod 2) = 1 from rfl, show (3 : ZMod 2) = 1 from rfl, show (132 : ZMod 2) = 0 from rfl, zero_add, mul_zero, mul_one, add_zero]

/-- In characteristic `2` the signs of sums do not matter. -/
theorem parity_aux {ι R : Type*} [Fintype ι] [CommRing R] [CharP R 2] (A B C D : ι → R) (x y : R) (h : ∀ i, D i = A i + B i + C i) :
    ∑ i, A i - x - (∑ i, B i - y) - ∑ i, C i = ∑ i, D i + (x + y) := by
  simp only [h, sum_add_distrib, CharTwo.sub_eq_add]
  ring

end MathlibExt.PermFourWeight
