/-!
# F9c: the Brunnian couplers are Brunnian (finite identities)

A braid word is a list of letters `(g, s)`, with `g` a generator index and `s = 1` for `σ_g` and `s = -1` for
`σ_g⁻¹`. For each coupler of the F9c register this file checks three things:

* it is a pure braid: its permutation is the identity;
* deleting any one strand leaves a word that freely reduces to the empty word, so the image under the
  strand-deletion map `P_m → P_{m-1}` is the identity;
* it is not the identity: under the Artin action on the free group `F_m`, which is a homomorphism on `B_m`,
  some generator does not return to itself.

All checks are closed computations proved by `decide`.
-/

set_option maxRecDepth 100000

namespace F9c

abbrev Letter := Nat × Int
abbrev Word := List Letter

/-- Positions carried by a word: `at[p]` is the strand at position `p`. -/
def swapAt (l : List Nat) (g : Nat) : List Nat :=
  (l.set g (l.getD (g + 1) 0)).set (g + 1) (l.getD g 0)

def permOf (m : Nat) (w : Word) : List Nat :=
  w.foldl (fun l x => swapAt l x.1) (List.range m)

/-- Delete strand `s`: letters crossing `s` vanish; others are re-indexed past `s`'s position. -/
def deleteStrand (m s : Nat) (w : Word) : Word :=
  (w.foldl (fun (acc : List Nat × Word) x =>
      let at_ := acc.1
      let a := at_.getD x.1 0
      let b := at_.getD (x.1 + 1) 0
      let posS := at_.idxOf s
      let at' := swapAt at_ x.1
      if a = s ∨ b = s then (at', acc.2)
      else (at', acc.2 ++ [(if posS < x.1 then x.1 - 1 else x.1, x.2)]))
    (List.range m, [])).2

/-- Free reduction of a word in the free group on letters `(i, ±1)`. -/
def freeReduce (w : Word) : Word :=
  (w.foldl (fun st x =>
      match st with
      | y :: ys => if y.1 = x.1 ∧ y.2 = -x.2 then ys else x :: st
      | [] => [x]) []).reverse

def finv (w : Word) : Word := (w.reverse).map (fun x => (x.1, -x.2))

/-- The Artin action of a braid word on the generators of `F_m` (right-to-left as letters are read). -/
def artin (m : Nat) (w : Word) : List Word :=
  w.foldl (fun img x =>
    let a := img.getD x.1 []
    let b := img.getD (x.1 + 1) []
    if x.2 = 1 then (img.set x.1 (freeReduce (a ++ b ++ finv a))).set (x.1 + 1) a
    else (img.set x.1 b).set (x.1 + 1) (freeReduce (finv b ++ a ++ b)))
    ((List.range m).map (fun i => [(i, 1)]))

def gens (m : Nat) : List Word := (List.range m).map (fun i => [(i, 1)])

def inv (w : Word) : Word := finv w
def A (a : Nat) : Word := [(a, 1), (a, 1)]
def comm (x y : Word) : Word := x ++ y ++ inv x ++ inv y

def bor3 : Word := [(0, 1), (1, -1), (0, 1), (1, -1), (0, 1), (1, -1)]
def com3 : Word := comm (A 0) (A 1)
def com4 : Word := comm (comm (A 0) (A 1)) (A 2)

theorem bor3_pure : permOf 3 bor3 = List.range 3 := by decide
theorem com3_pure : permOf 3 com3 = List.range 3 := by decide
theorem com4_pure : permOf 4 com4 = List.range 4 := by decide

theorem bor3_brunnian : ∀ s ∈ List.range 3, freeReduce (deleteStrand 3 s bor3) = [] := by decide
theorem com3_brunnian : ∀ s ∈ List.range 3, freeReduce (deleteStrand 3 s com3) = [] := by decide
theorem com4_brunnian : ∀ s ∈ List.range 4, freeReduce (deleteStrand 4 s com4) = [] := by decide

theorem bor3_nontrivial : artin 3 bor3 ≠ gens 3 := by decide
theorem com3_nontrivial : artin 3 com3 ≠ gens 3 := by decide
theorem com4_nontrivial : artin 4 com4 ≠ gens 4 := by decide

/-- The Borromean braid is the commutator of the pure generators: `(σ₁σ₂⁻¹)³ = [A₁₂, A₂₃]` in `B₃`
(the Artin action is faithful, Artin 1925), so B3-Bor and B3-Com are one coupler. -/
theorem bor3_eq_com3 : artin 3 (bor3 ++ inv com3) = gens 3 := by decide

/-- B4-sub (Borromean on cables 0,1,2 of four) is not Brunnian on four strands: deleting strand 3 keeps it. -/
theorem bor3_in4_strand3 : freeReduce (deleteStrand 4 3 bor3) = bor3 := by decide

end F9c

#print axioms F9c.com4_brunnian
#print axioms F9c.com4_nontrivial
#print axioms F9c.bor3_brunnian
#print axioms F9c.bor3_in4_strand3
#print axioms F9c.bor3_eq_com3
