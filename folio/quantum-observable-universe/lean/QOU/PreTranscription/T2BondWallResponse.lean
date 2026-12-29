import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.PreTranscription.T2BondFallOff

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The bond amplitude and the kernel of the shell term as one response (row F37)

* `layer_sum`: if an operator has constant layer sums, then its response, summed over the sites
  of a layer, is the response of the operator on the layers.
* `fcc_triangular`, `fcc_square`: on the close-packed (FCC) lattice the response to a whole source
  layer is `t ^ |n|`, exactly, for the triangular and for the square layers.
* `fcc_ranges`: the two rates belong to one operator exactly when `3 (δ - 2) = 4 (δ' - 2)`.

* `bond_layer_response`: all of these together.

No division and no infinite sums. Which of the two readings a bond takes is not proved here.
-/

namespace QOU.PreTranscription.T2BondWallResponse

open Finset T2BondFallOff

variable {R : Type*} [CommRing R] {V L : Type*} [Fintype V] [DecidableEq V] [Fintype L]
  [DecidableEq L]

/-- Summing a response over the sites of a layer gives the response of the layers. -/
theorem layer_sum {A G H : V → V → R} {a γ : L → L → R} {g h : R} (p : V → L)
    (hG : ∀ u v, ∑ w, A u w * G w v = if u = v then g else 0)
    (hH : ∀ u v, ∑ w, H u w * A w v = if u = v then h else 0)
    (ha : ∀ u m, ∑ w with p w = m, A u w = a (p u) m)
    (hγ : ∀ l n, ∑ m, a l m * γ m n = if l = n then g else 0) (u : V) (n : L) :
    h * ∑ v with p v = n, G u v = h * γ (p u) n := by
  have e1 : ∀ w, ∑ x, A w x * (∑ v with p v = n, G x v) = if p w = n then g else 0 := by
    intro w
    simp only [mul_sum]
    rw [sum_comm, sum_congr rfl fun v _ => hG w v, sum_ite_eq]
    simp
  have e2 : ∀ w, ∑ x, A w x * γ (p x) n = if p w = n then g else 0 := by
    intro w
    rw [← hγ (p w) n, ← sum_fiberwise univ p]
    refine sum_congr rfl fun m _ => ?_
    rw [← ha w m, sum_mul]
    exact sum_congr rfl fun x hx => by rw [(mem_filter.1 hx).2]
  have key : ∀ f : V → R, ∑ w, H u w * ∑ x, A w x * f x = h * f u := by
    intro f
    simp only [mul_sum]
    rw [sum_comm]
    simp only [← mul_assoc, ← sum_mul, hH]
    simp
  refine (key fun x => ∑ v with p v = n, G x v).symm.trans (Eq.trans ?_ (key fun x => γ (p x) n))
  simp only [e1, e2]

/-- The twelve nearest neighbours of a site of the FCC lattice, in the basis
`(0,1,1), (1,0,1), (1,1,0)`. -/
def nbrs : List (ℤ × ℤ × ℤ) :=
  [(1, 0, 0), (0, 1, 0), (0, 0, 1), (-1, 0, 0), (0, -1, 0), (0, 0, -1),
   (1, -1, 0), (-1, 1, 0), (0, 1, -1), (0, -1, 1), (1, 0, -1), (-1, 0, 1)]

/-- `c` times the value at a site minus the sum over its twelve neighbours. -/
def fccOp (c : R) (f : ℤ × ℤ × ℤ → R) (v : ℤ × ℤ × ℤ) : R :=
  c * f v - (nbrs.map fun e => f (v + e)).sum

/-- Number of the triangular layer of a site. -/
def tri (v : ℤ × ℤ × ℤ) : ℤ := v.1 + v.2.1 + v.2.2

/-- Number of the square layer of a site. -/
def sq (v : ℤ × ℤ × ℤ) : ℤ := v.2.1 + v.2.2

theorem fcc_triangular (t : Rˣ) (v : ℤ × ℤ × ℤ) :
    fccOp (6 + 3 * ((t : R) + (t⁻¹ : Rˣ))) (fun w => line t (tri w)) v
      = if tri v = 0 then 3 * (((t⁻¹ : Rˣ) : R) - t) else 0 := by
  obtain ⟨x, y, z⟩ := v
  have h := line_solves t (x + y + z)
  simp only [fccOp, nbrs, tri, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    Prod.mk_add_mk]
  rw [show x + 1 + (y + 0) + (z + 0) = x + y + z + 1 by ring,
    show x + 0 + (y + 1) + (z + 0) = x + y + z + 1 by ring,
    show x + 0 + (y + 0) + (z + 1) = x + y + z + 1 by ring,
    show x + -1 + (y + 0) + (z + 0) = x + y + z - 1 by ring,
    show x + 0 + (y + -1) + (z + 0) = x + y + z - 1 by ring,
    show x + 0 + (y + 0) + (z + -1) = x + y + z - 1 by ring,
    show x + 1 + (y + -1) + (z + 0) = x + y + z by ring,
    show x + -1 + (y + 1) + (z + 0) = x + y + z by ring,
    show x + 0 + (y + 1) + (z + -1) = x + y + z by ring,
    show x + 0 + (y + -1) + (z + 1) = x + y + z by ring,
    show x + 1 + (y + 0) + (z + -1) = x + y + z by ring,
    show x + -1 + (y + 0) + (z + 1) = x + y + z by ring]
  split_ifs at h ⊢ <;> linear_combination 3 * h

theorem fcc_square (t : Rˣ) (v : ℤ × ℤ × ℤ) :
    fccOp (4 + 4 * ((t : R) + (t⁻¹ : Rˣ))) (fun w => line t (sq w)) v
      = if sq v = 0 then 4 * (((t⁻¹ : Rˣ) : R) - t) else 0 := by
  obtain ⟨x, y, z⟩ := v
  have h := line_solves t (y + z)
  simp only [fccOp, nbrs, sq, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    Prod.mk_add_mk]
  rw [show y + 1 + (z + 0) = y + z + 1 by ring, show y + 0 + (z + 1) = y + z + 1 by ring,
    show y + -1 + (z + 0) = y + z - 1 by ring, show y + 0 + (z + -1) = y + z - 1 by ring,
    show y + 0 + (z + 0) = y + z by ring, show y + 1 + (z + -1) = y + z by ring,
    show y + -1 + (z + 1) = y + z by ring]
  split_ifs at h ⊢ <;> linear_combination 4 * h

/-- One operator has loop value `δ` across triangular and `δ'` across square layers exactly when
`3 (δ - 2) = 4 (δ' - 2)`. -/
theorem fcc_ranges (δ δ' : R) : 6 + 3 * δ = 4 + 4 * δ' ↔ 3 * (δ - 2) = 4 * (δ' - 2) :=
  ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩

/-- Row F37: the response summed over a layer is the response on the layers, and on the FCC lattice
a source spread over one layer has an exactly exponential response, for both kinds of layer. -/
theorem bond_layer_response :
    (∀ (A G H : V → V → R) (a γ : L → L → R) (g h : R) (p : V → L),
      (∀ u v, ∑ w, A u w * G w v = if u = v then g else 0) →
      (∀ u v, ∑ w, H u w * A w v = if u = v then h else 0) →
      (∀ u m, ∑ w with p w = m, A u w = a (p u) m) →
      (∀ l n, ∑ m, a l m * γ m n = if l = n then g else 0) →
      ∀ u n, h * ∑ v with p v = n, G u v = h * γ (p u) n) ∧
    (∀ (t : Rˣ) (v : ℤ × ℤ × ℤ),
      fccOp (6 + 3 * ((t : R) + (t⁻¹ : Rˣ))) (fun w => line t (tri w)) v
        = if tri v = 0 then 3 * (((t⁻¹ : Rˣ) : R) - t) else 0) ∧
    (∀ (t : Rˣ) (v : ℤ × ℤ × ℤ),
      fccOp (4 + 4 * ((t : R) + (t⁻¹ : Rˣ))) (fun w => line t (sq w)) v
        = if sq v = 0 then 4 * (((t⁻¹ : Rˣ) : R) - t) else 0) ∧
    ∀ δ δ' : R, 6 + 3 * δ = 4 + 4 * δ' ↔ 3 * (δ - 2) = 4 * (δ' - 2) :=
  ⟨fun _ _ _ _ _ _ _ p hG hH ha hγ => layer_sum p hG hH ha hγ, fcc_triangular, fcc_square,
    fcc_ranges⟩

end QOU.PreTranscription.T2BondWallResponse
