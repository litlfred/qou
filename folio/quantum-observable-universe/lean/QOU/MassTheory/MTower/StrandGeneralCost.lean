import QOU.MassTheory.MTower.StrandBindingCostGeneral
import QOU.MassTheory.MTower.StrandBindingCostDegreeThree
import Mathlib.Order.Interval.Finset.Fin

/-!
# The binding cost of a word on coloured strands of any degrees

**Human statement.** A family of coloured strand types is given, each with a degree `k` and a
crossing parameter `q`. A colour of one strand type is a list of `k − 1` whole numbers, one for each
bound state `Λ¹Y, …, Λ^{k−1}Y`. Its dimension is the quantum Weyl formula, and its weight is the
dimension divided by the dimensions of the bound states it contains. Weights of different strand
types multiply. The cost is `Σ_l w_l (f(x_l) − f(1))`, with `x_l` the chart of the word in colour `l`.

* `weylDim_two`, `weylDim_three`: the dimension at degrees two and three.
* `strandWeight_two`: at degree two the weight is the colour weight `[j+1]/[2]^j`.
* `generalCost_single_two`: for one coloured strand of degree two the cost is the present one.
* `generalCost_held`: if the word also acts on a strand held in a sector where it is a scalar, the
  cost is that of the coloured strand alone. This is the quark strand with colour in the singlet.

**Chosen, not derived:** one number for each bound state, and the plus sign. **Left open:** the slot
function `f` from degree three on, which is an argument here. For several coloured strands with
different `q`, the choice of `q` in `f` is open too. The chart data of a word are inputs.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QStep QOU.MTower.ColourFidelity

variable {R : Type*} [CommRing R]

/-- A colour of a strand of degree `k`: how often each of the `k − 1` bound states occurs. -/
abbrev StrandColour (k : ℕ) : Type := Fin (k - 1) → ℕ

/-- The positive roots, as intervals `i ≤ j` of bound states. -/
def rootIntervals (k : ℕ) : Finset (Fin (k - 1) × Fin (k - 1)) := univ.filter fun p => p.1 ≤ p.2

/-- The numerator of the quantum Weyl formula. At `l = 0` it is the denominator. -/
def weylNum (q qi : R) (k : ℕ) (l : StrandColour k) : R :=
  ∏ p ∈ rootIntervals k, qIntSym q qi (∑ m ∈ Icc p.1 p.2, (l m + 1))

/-- The quantum dimension of the colour `l`. -/
noncomputable def weylDim (q qi : R) (k : ℕ) (l : StrandColour k) : R :=
  weylNum q qi k l * Ring.inverse (weylNum q qi k 0)

/-- The weight of a colour: its dimension over the dimensions of its bound states. -/
noncomputable def strandWeight (q qi : R) (k : ℕ) (l : StrandColour k) : R :=
  weylDim q qi k l * Ring.inverse (∏ i, weylDim q qi k (Pi.single i 1) ^ l i)

section Family

variable {A : Type*} [Fintype A] (q qi : A → R) (k : A → ℕ)

/-- The weight of a colour of several independent strand types. -/
noncomputable def familyWeight (l : ∀ a, StrandColour (k a)) : R :=
  ∏ a, strandWeight (q a) (qi a) (k a) (l a)

/-- **The general binding cost,** on a finite set `J` of colours, with slot function `f` and
charts `x`. -/
noncomputable def generalCost (J : Finset (∀ a, StrandColour (k a))) (f : R → R)
    (x : (∀ a, StrandColour (k a)) → R) : R :=
  ∑ l ∈ J, familyWeight q qi k l * (f (x l) - f 1)

/-- A word whose charts are all one costs nothing. -/
theorem generalCost_eq_zero (J : Finset (∀ a, StrandColour (k a))) (f : R → R)
    {x : (∀ a, StrandColour (k a)) → R} (hx : ∀ l ∈ J, x l = 1) :
    generalCost q qi k J f x = 0 :=
  sum_eq_zero fun l hl => by rw [hx l hl, sub_self, mul_zero]

/-- **A held strand drops out.** In each colour `l` the word has channels `s l` on the coloured
strands. On the held sector it is the scalar `c l`, and the sector has dimension `δ l`. -/
theorem generalCost_held {κ : Type*} (J : Finset (∀ a, StrandColour (k a))) (f : R → R)
    {s : (∀ a, StrandColour (k a)) → Finset κ} {D dinv t : (∀ a, StrandColour (k a)) → κ → R}
    {N c δ x y : (∀ a, StrandColour (k a)) → R} (hc : ∀ l ∈ J, IsUnit (c l))
    (hδ : ∀ l ∈ J, IsUnit (δ l))
    (hu : ∀ l ∈ J, IsUnit (N l * ∑ i ∈ s l, D l i * t l i ^ 2 * dinv l i))
    (hx : ∀ l ∈ J, IsChart (s l) (D l) (dinv l) (t l) (N l) (x l))
    (hy : ∀ l ∈ J, IsChart (s l) (fun i => δ l * D l i) (dinv l) (fun i => c l * t l i)
      (δ l * N l) (y l)) :
    generalCost q qi k J f y = generalCost q qi k J f x := by
  refine sum_congr rfl fun l hl => ?_
  have h := (isChart_scalar_sector (hc l hl) (hδ l hl)).1 (hy l hl)
  have e : y l = x l := (hu l hl).mul_right_cancel (by
    have hx' := hx l hl
    unfold IsChart at h hx'
    rw [h, hx'])
  rw [e]

end Family

/-! ### Degree two -/

variable {q qi : R}

theorem weylNum_two (l : StrandColour 2) : weylNum q qi 2 l = qIntSym q qi (l 0 + 1) := by
  have h : rootIntervals 2 = {(0, 0)} := by decide
  rw [weylNum, h, prod_singleton, Icc_self, sum_singleton]

theorem weylDim_two (l : StrandColour 2) : weylDim q qi 2 l = qIntSym q qi (l 0 + 1) := by
  rw [weylDim, weylNum_two, weylNum_two]
  simp [qIntSym]

/-- At degree two the weight is the colour weight of the present binding cost. -/
theorem strandWeight_two (hh : IsUnit (q - qi)) (l : StrandColour 2) :
    strandWeight q qi 2 l = colourWeight q qi (l 0) := by
  have h2 : weylDim q qi 2 (Pi.single 0 1) = q + qi := by
    rw [weylDim_two, Pi.single_eq_same]; exact qIntSym_two'
  have hp : ∏ i, weylDim q qi 2 (Pi.single i 1) ^ l i = (q + qi) ^ l 0 := by
    rw [← h2]; exact Fin.prod_univ_one _
  have e := Ring.mul_inverse_cancel _ hh
  rw [strandWeight, hp, weylDim_two, colourWeight, ← sub_mul_qIntSym]
  linear_combination (-(qIntSym q qi (l 0 + 1) * Ring.inverse ((q + qi) ^ l 0))) * e

/-- The colour `j` of one strand of degree two. -/
def colourTwo (j : ℕ) : Unit → StrandColour 2 := fun _ _ => j

theorem colourTwo_injective : Function.Injective colourTwo := fun _ _ h =>
  congrFun (congrFun h ()) 0

/-- **The present formula.** For one coloured strand of degree two, the general cost on the first
`K` colours is `Σ_{j<K} [j+1]/[2]^j (f(x_j) − f(1))`. -/
theorem generalCost_single_two (hh : IsUnit (q - qi)) (K : ℕ) (f : R → R)
    (x : (Unit → StrandColour 2) → R) :
    generalCost (fun _ : Unit => q) (fun _ => qi) (fun _ => 2)
        ((range K).map ⟨colourTwo, colourTwo_injective⟩) f x =
      ∑ j ∈ range K, colourWeight q qi j * (f (x (colourTwo j)) - f 1) := by
  rw [generalCost, sum_map]
  refine sum_congr rfl fun j _ => ?_
  simp only [familyWeight, univ_unique, prod_singleton, Function.Embedding.coeFn_mk]
  rw [strandWeight_two hh]
  rfl

/-! ### Degree three -/

/-- At degree three, `[2] · dim = [a+1] [b+1] [a+b+2]`. -/
theorem weylDim_three (h2 : IsUnit (qIntSym q qi 2)) (l : StrandColour 3) :
    qIntSym q qi 2 * weylDim q qi 3 l =
      qIntSym q qi (l 0 + 1) * qIntSym q qi (l 1 + 1) * qIntSym q qi (l 0 + l 1 + 2) := by
  have h : rootIntervals 3 = {(0, 0), (1, 1), (0, 1)} := by decide
  have h01 : Icc (0 : Fin (3 - 1)) 1 = {0, 1} := by decide
  have e : ∀ m : StrandColour 3, weylNum q qi 3 m =
      qIntSym q qi (m 0 + 1) * qIntSym q qi (m 1 + 1) * qIntSym q qi (m 0 + m 1 + 2) := fun m => by
    rw [weylNum, h, prod_insert (by decide), prod_insert (by decide), prod_singleton, h01,
      sum_pair (by decide), Icc_self, Icc_self, sum_singleton, sum_singleton,
      show m 0 + 1 + (m 1 + 1) = m 0 + m 1 + 2 by omega]
    ring
  have e0 : weylNum q qi 3 0 = qIntSym q qi 2 := by rw [e]; simp [qIntSym]
  rw [weylDim, e0, e]
  linear_combination (qIntSym q qi (l 0 + 1) * qIntSym q qi (l 1 + 1) *
    qIntSym q qi (l 0 + l 1 + 2)) * Ring.mul_inverse_cancel _ h2

end QOU.MTower.StrandBindingCost
