/-
Reproducible evaluation script (not part of the Lean library): one-generation Standard Model
operator count without derivatives, by the Weyl functional on weight lists.
Run:  source scripts/lean-direct-env.sh && lean computations/standard_model/sm_operator_count_eval.lean
Prints, in order: d=2 (H†H), d=4 (Yukawa + quartic), d=5, then the six dimension-6 classes
[ψ⁴, ψ²φ³, φ⁶, ψ²Xφ, X²φ², X³, Xφ⁴].  Evaluation only; the kernel-checked sub-sector
statements are in QOU/MathlibExt/FermionWeights.lean.  See
docs/audits/2026-12-13-sm-operator-count-one-generation.md.
-/
import Mathlib.Data.List.Basic
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Data.Int.Interval
set_option autoImplicit false
namespace SMWeights
/-- `(2j_l, 2j_r, 2t_3, 6Y, a, b)`, `(a,b)` SU(3) exponents with `e₃ = (-1,-1)`. -/
abbrev Wt := ℤ × ℤ × ℤ × ℤ × ℤ × ℤ
def add (a b : Wt) : Wt :=
  (a.1 + b.1, a.2.1 + b.2.1, a.2.2.1 + b.2.2.1, a.2.2.2.1 + b.2.2.2.1,
    a.2.2.2.2.1 + b.2.2.2.2.1, a.2.2.2.2.2 + b.2.2.2.2.2)
def zero : Wt := (0, 0, 0, 0, 0, 0)
def neg (a : Wt) : Wt := (-a.1, -a.2.1, -a.2.2.1, -a.2.2.2.1, -a.2.2.2.2.1, -a.2.2.2.2.2)
def tens (l m : List Wt) : List Wt := l.flatMap fun a => m.map (add a)
def smul (k : ℕ) (v : Wt) : Wt := (k * v.1, k * v.2.1, k * v.2.2.1, k * v.2.2.2.1, k * v.2.2.2.2.1, k * v.2.2.2.2.2)
def symW : List Wt → ℕ → List Wt
  | [], n => if n = 0 then [zero] else []
  | v :: vs, n => (List.range (n + 1)).flatMap fun k => (symW vs (n - k)).map fun b => add b (smul k v)
def altW : List Wt → ℕ → List Wt
  | [], n => if n = 0 then [zero] else []
  | _ :: vs, 0 => altW vs 0
  | v :: vs, n + 1 => altW vs (n + 1) ++ (altW vs n).map (add v)
def mult (l : List Wt) (w : Wt) : ℤ := (l.count w : ℕ)
/-- SU(3) shifts with signs. -/
def su3 : List (ℤ × (ℤ × ℤ)) := [(1, (0,0)), (-1, (1,-1)), (-1, (1,2)), (1, (3,0)), (1, (3,3)), (-1, (4,2))]
def su2c : List (ℤ × (ℤ × ℤ × ℤ)) :=
  [(1,(0,0,0)), (-1,(2,0,0)), (-1,(0,2,0)), (-1,(0,0,2)), (1,(2,2,0)), (1,(2,0,2)), (1,(0,2,2)), (-1,(2,2,2))]
def haar (l : List Wt) : ℤ :=
  (su3.flatMap fun s => su2c.map fun t =>
    s.1 * t.1 * mult l (t.2.1, t.2.2.1, t.2.2.2, 0, s.2.1, s.2.2)).sum
def tri : List (ℤ × ℤ) := [(1, 0), (0, 1), (-1, -1)]
def tribar : List (ℤ × ℤ) := tri.map fun c => (-c.1, -c.2)
def dbl : List ℤ := [1, -1]
/-- left-handed Weyl spinor field with colour list, isospin list, 6Y. -/
def lh (col : List (ℤ × ℤ)) (iso : List ℤ) (y : ℤ) : List Wt :=
  [1, -1].flatMap fun s => col.flatMap fun c => iso.map fun t => (s, 0, t, y, c.1, c.2)
def Q := lh tri dbl 1
def U := lh tribar [0] (-4)
def D := lh tribar [0] 2
def L := lh [(0,0)] dbl (-3)
def E := lh [(0,0)] [0] 6
def F : List Wt := Q ++ U ++ D ++ L ++ E
def swapLR (a : Wt) : Wt := (a.2.1, a.1, a.2.2)
def Fbar : List Wt := (F.map neg).map swapLR
def H : List Wt := [(0,0,1,3,0,0), (0,0,-1,3,0,0)]
def Hbar : List Wt := H.map neg
def scal (n : ℕ) : List Wt := (List.range (n+1)).flatMap fun c => tens (symW H c) (symW Hbar (n - c))
def ferm (n : ℕ) : List Wt := (List.range (n+1)).flatMap fun a => tens (altW F a) (altW Fbar (n - a))
def dim5 : ℤ := haar (tens (ferm 2) (scal 2)) + haar (scal 5)
def adj3 : List (ℤ × ℤ) := [(1,-1),(-1,1),(1,2),(-1,-2),(2,1),(-2,-1),(0,0),(0,0)]
def XL : List Wt :=
  [2, 0, -2].flatMap fun s =>
    (adj3.map fun c => (s, 0, 0, 0, c.1, c.2)) ++ ([2, 0, -2].map fun t => (s, 0, t, 0, 0, 0)) ++ [(s, 0, 0, 0, 0, 0)]
def X : List Wt := XL ++ XL.map swapLR
def count (nf nx ns : ℕ) : ℤ := haar (tens (ferm nf) (tens (symW X nx) (scal ns)))
#eval [haar (scal 2), haar (tens (ferm 2) (scal 1)) + haar (scal 4), haar (tens (ferm 2) (scal 2)) + haar (scal 5)]
#eval [count 4 0 0, count 2 0 3, count 0 0 6, count 2 1 1, count 0 2 2, count 0 3 0, count 0 1 4]
end SMWeights
