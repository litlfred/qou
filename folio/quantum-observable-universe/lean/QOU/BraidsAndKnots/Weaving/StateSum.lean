

/-!
# The Kashaev state sum of the weaving knots `W(3, m)`, computed in `Int[C_M]`

prototype
-/

namespace QOU.BraidsAndKnots.Weaving

/-- An element of the group ring `Int[C_M]`, as its list of `M` coefficients. -/
abbrev GR := List Int

def gZero (M : Nat) : GR := List.replicate M 0
def gUnit (M k : Nat) : GR := (List.range M).map fun i => if i = k % M then 1 else 0
def gAdd (a b : GR) : GR := List.zipWith (· + ·) a b
def gNeg (a : GR) : GR := a.map (- ·)
def gSmul (c : Int) (a : GR) : GR := a.map (c * ·)
/-- Cyclic convolution. -/
def gMul (M : Nat) (a b : GR) : GR :=
  (List.range M).foldl (fun acc i => gAdd acc (gSmul (a.getD i 0) (b.rotateRight i))) (gZero M)
/-- `w ^ k` for an integer `k`, read modulo `M`. -/
def gW (M : Nat) (k : Int) : GR := gUnit M (k % (M : Int)).toNat

section
variable (M : Nat)
/-- `{a} = v^a − v^{−a}` with `v = w²`. -/
def br (a : Int) : GR := gAdd (gW M (2 * a)) (gNeg (gW M (-2 * a)))
/-- `{a}{a−1}⋯{a−b+1}`. -/
def poch (a : Int) (b : Nat) : GR :=
  (List.range b).foldl (fun acc (k : Nat) => gMul M acc (br M (a - (k : Int)))) (gUnit M 0)
/-- One row of the balanced binomials: `C(a, b)` for `b ≤ L`, from row `a − 1`. -/
def pascalStep (L : Nat) (a : Nat) (row : List GR) : List GR :=
  (List.range (L + 1)).map fun (b : Nat) =>
    if b = 0 then gUnit M 0 else
      gAdd (gMul M (gW M (2 * (b : Int))) (row.getD b (gZero M)))
        (gMul M (gW M (-2 * ((a : Int) - (b : Int)))) (row.getD (b - 1) (gZero M)))
/-- The table `C(a, b)`, `a ≤ A`, `b ≤ L`. -/
def binomTable (A L : Nat) : List (List GR) :=
  (List.range A).foldl (fun t a => t ++ [pascalStep M L (a + 1) (t.getLast?.getD [])])
    [(List.range (L + 1)).map fun b => if b = 0 then gUnit M 0 else gZero M]
def binom (T : List (List GR)) (a b : Nat) : GR := (T.getD a []).getD b (gZero M)
end

section
variable (M n : Nat) (T : List (List GR))
/-- The crossing weight `F(ε, i, j, r)`. -/
def fw (pos : Bool) (i j r : Nat) : GR :=
  let ni : Int := (n : Int) - 2 * i
  let nj : Int := (n : Int) - 2 * j
  let rr : Int := (r : Int) * ((r : Int) - 1)
  if pos then
    gSmul ((-1) ^ r) (gMul M (gMul M (gW M (-(ni * nj + rr))) (binom M T (j + r) r))
      (poch M ((n : Int) + r - i) r))
  else
    gMul M (gMul M (gW M ((ni - 2 * r) * (nj + 2 * r) + rr)) (binom M T (i + r) r))
      (poch M ((n : Int) + r - j) r)

/-- A weighted set of colourings of the three strands. -/
abbrev States := List ((Nat × Nat × Nat) × GR)

def addState (s : States) (c : Nat × Nat × Nat) (x : GR) : States :=
  match s.find? (·.1 = c) with
  | some _ => s.map fun e => if e.1 = c then (e.1, gAdd e.2 x) else e
  | none => s ++ [(c, x)]

def getPair (p : Nat) (c : Nat × Nat × Nat) : Nat × Nat := if p = 0 then (c.1, c.2.1) else (c.2.1, c.2.2)
def setPair (p : Nat) (c : Nat × Nat × Nat) (x y : Nat) : Nat × Nat × Nat :=
  if p = 0 then (x, y, c.2.2) else (c.1, x, y)

def lookup (s : States) (c : Nat × Nat × Nat) : GR := ((s.find? (·.1 = c)).map (·.2)).getD (gZero M)
end

/-- The table of crossing weights, indexed `[sign][i][j][r]` (`sign = 0` for a positive crossing). -/
def fRow (M n : Nat) (T : List (List GR)) (pos : Bool) (i : Nat) : List (List GR) :=
  (List.range (n + 1)).map fun j => (List.range (n + 1)).map fun r => fw M n T pos i j r

def fTable (M n : Nat) (T : List (List GR)) : List (List (List (List GR))) :=
  [true, false].map fun pos => (List.range (n + 1)).map fun i => fRow M n T pos i

/-- Look up `F(ε, i, j, r)` in a table. -/
def fLook (M : Nat) (F : List (List (List (List GR)))) (pos : Bool) (i j r : Nat) : GR :=
  (((F.getD (if pos then 0 else 1) []).getD i []).getD j []).getD r (gZero M)

/-- One crossing with tabulated weights. -/
def crossF (M n : Nat) (F : List (List (List (List GR)))) (pos : Bool) (p : Nat) (s : States) : States :=
  s.foldl (fun acc e =>
    let (a, b) := getPair p e.1
    (List.range (n + 1)).foldl (fun acc r =>
      if pos then
        if r ≤ a ∧ b + r ≤ n then
          addState acc (setPair p e.1 (b + r) (a - r)) (gMul M e.2 (fLook M F true a b r))
        else acc
      else
        if r ≤ b ∧ a + r ≤ n then
          addState acc (setPair p e.1 (b - r) (a + r)) (gMul M e.2 (fLook M F false a b r))
        else acc) acc) []

/-- The word of `(σ₁⁻¹ σ₂)^m`, as (sign, position) pairs. -/
def word (m : Nat) : List (Bool × Nat) := (List.replicate m [(false, 0), (true, 1)]).flatten

/-- Run a word on a weighted set of colourings. -/
def run (M n : Nat) (F : List (List (List (List GR)))) (w : List (Bool × Nat)) (s : States) : States :=
  w.foldl (fun s g => crossF M n F g.1 g.2 s) s

/-- The closing weight of the strands in colours `r₁, r₂`. -/
def closW (M n : Nat) (c : Nat × Nat × Nat) : GR :=
  gMul M (gW M (2 * (-(n : Int) + 2 * c.2.1))) (gW M (2 * (-(n : Int) + 2 * c.2.2)))

/-- The open colourings `(0, r₁, r₂)`. -/
def starts (n : Nat) : List (Nat × Nat × Nat) :=
  (List.range (n + 1)).flatMap fun r₁ => (List.range (n + 1)).map fun r₂ => (0, r₁, r₂)

/-- The state sum with tabulated weights, accumulated over the open colourings `cs`. -/
def ssAcc (M n : Nat) (F : List (List (List (List GR)))) (m : Nat) : GR → List (Nat × Nat × Nat) → GR
  | acc, [] => acc
  | acc, c :: cs => ssAcc M n F m (gAdd acc (gMul M (lookup M (run M n F (word m) [(c, gUnit M 0)]) c)
      (closW M n c))) cs

/-- The state sum with tabulated weights. -/
def stateSumF (M n : Nat) (F : List (List (List (List GR)))) (m : Nat) (cs : List (Nat × Nat × Nat)) : GR :=
  ssAcc M n F m (gZero M) cs

theorem run_cons (M n : Nat) (F : List (List (List (List GR)))) (b : Bool) (p : Nat)
    (gs : List (Bool × Nat)) (s : States) :
    run M n F ((b, p) :: gs) s = run M n F gs (crossF M n F b p s) := rfl

theorem run_nil (M n : Nat) (F : List (List (List (List GR)))) (s : States) : run M n F [] s = s := rfl

theorem ssAcc_cons (M n : Nat) (F : List (List (List (List GR)))) (m : Nat) (acc : GR)
    (c : Nat × Nat × Nat) (cs : List (Nat × Nat × Nat)) :
    ssAcc M n F m acc (c :: cs) = ssAcc M n F m (gAdd acc (gMul M (lookup M (run M n F (word m)
      [(c, gUnit M 0)]) c) (closW M n c))) cs := rfl

/-- **The state sum of `W(3, m)` at colour `N = n + 1`**, in `Int[C_{4N}]`: the closure of
`(σ₁⁻¹ σ₂)^m` with the first strand cut open in colour `0`. -/
def stateSum (n m : Nat) : GR :=
  stateSumF (4 * (n + 1)) n (fTable (4 * (n + 1)) n (binomTable (4 * (n + 1)) (2 * n + 2) n)) m
    (starts n)

end QOU.BraidsAndKnots.Weaving
