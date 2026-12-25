import L6.Asm
open QOU.BraidsAndKnots.RationalAssociator.U4NF
namespace L6

/-- `5760 · Φ₄` from `B₂ = 24 Φ₂`-part and `B₄`. -/
def C4of (b2 b4 : Poly) : Poly := normS (b4 ++ scaleP 5 (mulS 7 b2 b2))
/-- `5806080 · Φ₆`. -/
def C6of (b2 b4 b6 : Poly) : Poly := normS (b6 ++ scaleP 21 (mulS 7 b2 b4) ++
  scaleP 21 (mulS 7 b4 b2) ++ scaleP 70 (mulS 7 (mulS 7 b2 b2) b2))
/-- `5806080 · (Φ₂ + Φ₄ + Φ₆)`. -/
def Sof (b2 b4 b6 : Poly) : Poly :=
  scaleP 241920 b2 ++ scaleP 1008 (C4of b2 b4) ++ C6of b2 b4 b6

/-- `5806080 ·` (pentagon LHS − RHS) in `U4 7`, expanded by degree. -/
def defectOf (b2 b4 b6 : Fin 5 → Poly) : Poly :=
  let c4 := fun i => C4of (b2 i) (b4 i)
  normS (Sof (b2 0) (b4 0) (b6 0) ++ Sof (b2 1) (b4 1) (b6 1) ++ negP (Sof (b2 2) (b4 2) (b6 2)) ++
    negP (Sof (b2 3) (b4 3) (b6 3)) ++ negP (Sof (b2 4) (b4 4) (b6 4)) ++
    scaleP 10080 (mulS 7 (b2 0) (b2 1)) ++ scaleP 42 (mulS 7 (b2 0) (c4 1)) ++
    scaleP 42 (mulS 7 (c4 0) (b2 1)) ++
    negP (scaleP 10080 (mulS 7 (b2 2) (b2 3) ++ mulS 7 (b2 2) (b2 4) ++ mulS 7 (b2 3) (b2 4))) ++
    negP (scaleP 42 (mulS 7 (b2 2) (c4 3) ++ mulS 7 (c4 2) (b2 3) ++ mulS 7 (b2 2) (c4 4) ++
      mulS 7 (c4 2) (b2 4) ++ mulS 7 (b2 3) (c4 4) ++ mulS 7 (c4 3) (b2 4))) ++
    negP (scaleP 420 (mulS 7 (mulS 7 (b2 2) (b2 3)) (b2 4))))

section
variable {R : Type*} [Ring R]
/-- An integer combination of Lie words evaluated in a ring. -/
def evL (x y : R) : List (ℤ × BT) → R
  | [] => 0
  | (k, u) :: l => (k : R) * evBT x y u + evL x y l
end
end L6
