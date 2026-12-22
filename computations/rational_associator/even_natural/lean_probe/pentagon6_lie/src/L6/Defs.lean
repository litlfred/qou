import QOU.BraidsAndKnots.RationalAssociator.U4NormalFormSort
open QOU.BraidsAndKnots.RationalAssociator.U4NF
namespace L6

/-- Lie words in two letters. -/
inductive BT
  | X | Y
  | br (u v : BT)
open BT

/-- The commutator of two normal-form polynomials (truncated at degree 7). -/
def brP (p q : Poly) : Poly := normS (mulS 7 p q ++ negP (mulS 7 q p))

/-- A Lie word evaluated at two normal-form polynomials. -/
def polyBT (px py : Poly) : BT → Poly
  | X => px
  | Y => py
  | br u v => brP (polyBT px py u) (polyBT px py v)

/-- An integer combination of Lie words. -/
def polyL (px py : Poly) : List (ℤ × BT) → Poly
  | [] => []
  | (k, u) :: l => scaleP k (polyBT px py u) ++ polyL px py l

def B2T : List (ℤ × BT) := [(1, (.br X Y))]
def B4T : List (ℤ × BT) := [(-4, (.br X (.br X (.br X Y)))), (1, (.br X (.br (.br X Y) Y))), (-4, (.br (.br (.br X Y) Y) Y))]
def B6T : List (ℤ × BT) := [(96, (.br X (.br X (.br X (.br X (.br X Y)))))), (-72, (.br X (.br X (.br X (.br (.br X Y) Y))))), (68, (.br X (.br (.br X (.br X Y)) (.br X Y)))), (138, (.br X (.br X (.br (.br (.br X Y) Y) Y)))), (8, (.br X (.br (.br X Y) (.br (.br X Y) Y)))), (-199, (.br (.br X (.br (.br X Y) Y)) (.br X Y))), (-72, (.br X (.br (.br (.br (.br X Y) Y) Y) Y))), (-76, (.br (.br X Y) (.br (.br (.br X Y) Y) Y))), (96, (.br (.br (.br (.br (.br X Y) Y) Y) Y) Y))]

def P12 : Poly := [(([], [2]), 1), (([], [0]), -1), (([], [1]), -1)]
def P13 : Poly := [(([], [0]), 1)]
def P23 : Poly := [(([], [1]), 1)]
def P24 : Poly := [(([1], []), 1)]
def P34 : Poly := [(([2], []), 1)]
/-- The five pentagon substitutions `(x, y)`. -/
def subs : Fin 5 → Poly × Poly := ![(P12, P23 ++ P24), (P13 ++ P23, P34), (P23, P34),
  (P12 ++ P13, P24 ++ P34), (P12, P23)]

def B2 (i : Fin 5) : Poly := normS (polyL (subs i).1 (subs i).2 B2T)
def B4 (i : Fin 5) : Poly := normS (polyL (subs i).1 (subs i).2 B4T)
def B6 (i : Fin 5) : Poly := normS (polyL (subs i).1 (subs i).2 B6T)
/-- `5760 · Φ₄` and `5806080 · Φ₆` at substitution `i`. -/
def C4 (i : Fin 5) : Poly := normS (B4 i ++ scaleP 5 (mulS 7 (B2 i) (B2 i)))
def C6 (i : Fin 5) : Poly := normS (B6 i ++ scaleP 21 (mulS 7 (B2 i) (B4 i)) ++
  scaleP 21 (mulS 7 (B4 i) (B2 i)) ++ scaleP 70 (mulS 7 (mulS 7 (B2 i) (B2 i)) (B2 i)))
/-- `5806080 · (Φ₂ + Φ₄ + Φ₆)` at substitution `i`. -/
def S (i : Fin 5) : Poly := scaleP 241920 (B2 i) ++ scaleP 1008 (C4 i) ++ C6 i

/-- `5806080 ·` (pentagon LHS − RHS) in `U4 7`, graded expansion. -/
def defect : Poly := normS (
  S 0 ++ S 1 ++ negP (S 2) ++ negP (S 3) ++ negP (S 4) ++
  scaleP 10080 (mulS 7 (B2 0) (B2 1)) ++ scaleP 42 (mulS 7 (B2 0) (C4 1)) ++ scaleP 42 (mulS 7 (C4 0) (B2 1)) ++
  negP (scaleP 10080 (mulS 7 (B2 2) (B2 3) ++ mulS 7 (B2 2) (B2 4) ++ mulS 7 (B2 3) (B2 4))) ++
  negP (scaleP 42 (mulS 7 (B2 2) (C4 3) ++ mulS 7 (C4 2) (B2 3) ++ mulS 7 (B2 2) (C4 4) ++ mulS 7 (C4 2) (B2 4) ++
    mulS 7 (B2 3) (C4 4) ++ mulS 7 (C4 3) (B2 4))) ++
  negP (scaleP 420 (mulS 7 (mulS 7 (B2 2) (B2 3)) (B2 4))))
end L6
