import MathlibExt.LinkHolonomy
import QOU.StandardModel.CubicalAreaLawVolumeUniform

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Plaquettes and rectangles of the cubic lattice as words of edges (S6, `qou-f2xg`)

A lattice gauge theory with a non-abelian group needs the edges of a plaquette, and of a Wilson
loop, in cyclic order. This file gives those words and checks that their chains are the boundaries
used in `CubicalAreaLawVolumeUniform`: `wch_pword` for a plaquette, `wch_rword` for the
`Rt × Rx` rectangle.
-/

namespace QOU.StandardModel.CubicalAreaLawVolumeUniform

open Finset
open QOU.StandardModel.CubicalMinimalSurface
open PeelingAreaBound

variable {T D : Type*} [AddCommGroup T] [DecidableEq T] [Fintype D] [LinearOrder D]

/-- The four edges of a plaquette in cyclic order. -/
def pword (ε : D → T) : Plaq T D → List (Edge T D × Bool)
  | .par x t => [(.pe x t false, true), (.pe (x + u false) t true, true),
      (.pe (x + u true) t false, false), (.pe x t true, false)]
  | .mix x t a k => [(.pe x t a, true), (.te (x + u a) t k, true),
      (.pe x (t + ε k) a, false), (.te x t k, false)]
  | .trans x t k l => [(.te x t k, true), (.te x (t + ε k) l, true),
      (.te x (t + ε l) k, false), (.te x t l, false)]

theorem wch_pword (p : ℕ) [Fact p.Prime] (ε : D → T) (q : Plaq T D) :
    wch p (pword ε q) = bd (R := ZMod p) ε q := by
  cases q <;> simp [pword, wch, bd, sub_eq_add_neg, add_assoc]

/-- `n` steps in the direction `a` from `x`. -/
def side (T D : Type*) [AddCommGroup T] (x : ℤ × ℤ) (a : Bool) (b : Bool) :
    ℕ → List (Edge T D × Bool)
  | 0 => []
  | n + 1 => side T D x a b n ++ [(.pe (x + n • u a) 0 a, b)]

/-- The rectangle: along the bottom, up, back along the top, down. The two sides traversed
backwards list their edges from the far end. -/
def rword (T D : Type*) [AddCommGroup T] (Rt Rx : ℕ) : List (Edge T D × Bool) :=
  side T D 0 false true Rt ++ side T D ((Rt : ℤ), 0) true true Rx ++
    (side T D (0, (Rx : ℤ)) false false Rt).reverse ++ (side T D 0 true false Rx).reverse

theorem wch_reverse (p : ℕ) [Fact p.Prime] (w : List (Edge T D × Bool)) : wch p w.reverse = wch p w := by
  simp only [wch, List.map_reverse, List.sum_reverse]

theorem wch_side (p : ℕ) [Fact p.Prime] (x : ℤ × ℤ) (a b : Bool) (n : ℕ) : wch p (side T D x a b n) =
    ∑ i ∈ range n, (if b then (1 : ZMod p) else -1) • Finsupp.single (.pe (x + i • u a) 0 a) 1 := by
  induction n with
  | zero => simp [side, wch]
  | succ n ih =>
    rw [side, wch_append, ih, sum_range_succ, wch_cons]
    cases b <;> simp [wch]

/-- **The chain of the rectangular word is the boundary of the flat disc.** -/
theorem wch_rword (p : ℕ) [Fact p.Prime] (Rt Rx : ℕ) :
    wch p (rword T D Rt Rx) = loop (ZMod p) T D Rt Rx := by
  rw [loop_eq, rectPts, sum_map, sum_product]
  simp only [rword, wch_append, wch_reverse, wch_side, Function.Embedding.coeFn_mk]
  let F : ℕ → ℕ → Edge T D →₀ ZMod p := fun i j => Finsupp.single (.pe ((i : ℤ), (j : ℤ)) 0 false) 1
  let H : ℕ → ℕ → Edge T D →₀ ZMod p := fun i j => Finsupp.single (.pe ((i : ℤ), (j : ℤ)) 0 true) 1
  have e1 : ∀ i j : ℕ, (((i : ℤ), (j : ℤ)) + u false : ℤ × ℤ) = (((i + 1 : ℕ) : ℤ), (j : ℤ)) := by
    intro i j; simp [u]
  have e2 : ∀ i j : ℕ, (((i : ℤ), (j : ℤ)) + u true : ℤ × ℤ) = ((i : ℤ), ((j + 1 : ℕ) : ℤ)) := by
    intro i j; simp [u]
  have hR : ∑ i ∈ range Rt, ∑ j ∈ range Rx, (F i j + H (i + 1) j - F i (j + 1) - H i j) =
      ∑ i ∈ range Rt, F i 0 + ∑ j ∈ range Rx, H Rt j - ∑ i ∈ range Rt, F i Rx -
        ∑ j ∈ range Rx, H 0 j := by
    have h1 : ∀ i j, F i j + H (i + 1) j - F i (j + 1) - H i j =
        (F i j - F i (j + 1)) + (H (i + 1) j - H i j) := fun i j => by abel
    simp only [h1, sum_add_distrib]
    have h2 : ∀ i, ∑ j ∈ range Rx, (F i j - F i (j + 1)) = F i 0 - F i Rx := fun i =>
      sum_range_sub' (F i) Rx
    rw [sum_congr rfl fun i _ => h2 i, sum_comm (f := fun i j => H (i + 1) j - H i j),
      sum_congr rfl fun j _ => sum_range_sub (fun i => H i j) Rt, sum_sub_distrib,
      sum_sub_distrib]
    abel
  simp only [e1, e2]
  refine Eq.trans ?_ hR.symm
  have s1 : ∀ i : ℕ, ((0 : ℤ × ℤ) + i • u false) = ((i : ℤ), ((0 : ℕ) : ℤ)) := by
    intro i; simp [u]
  have s2 : ∀ i : ℕ, (((Rt : ℤ), (0 : ℤ)) + i • u true) = ((Rt : ℤ), (i : ℤ)) := by
    intro i; simp [u]
  have s3 : ∀ i : ℕ, (((0 : ℤ), (Rx : ℤ)) + i • u false) = ((i : ℤ), (Rx : ℤ)) := by
    intro i; simp [u]
  have s4 : ∀ i : ℕ, ((0 : ℤ × ℤ) + i • u true) = (((0 : ℕ) : ℤ), (i : ℤ)) := by
    intro i; simp [u]
  simp only [s1, s2, s3, s4, if_true, Bool.false_eq_true, if_false, one_smul, neg_smul,
    sum_neg_distrib, F, H]
  abel

end QOU.StandardModel.CubicalAreaLawVolumeUniform
