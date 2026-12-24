import L6.Grade
import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominators
open QOU.BraidsAndKnots.RationalAssociator.U4NF
open QOU.BraidsAndKnots.RationalAssociator
open QOU.BraidsAndKnots.RationalAssociator.Natural

/-!
# The Lyndon (Lie) form of `Φ₂, Φ₄, Φ₆` as identities in `ℚ⟨X, Y⟩`

`24 Φ₂ = B₂`, `5760 Φ₄ = B₄ + 5 B₂²`, `5806080 Φ₆ = B₆ + 21 (B₂B₄ + B₄B₂) + 70 B₂³`, where
`Bₖ` is the integer Lie polynomial `BₖT` (Lyndon basis, standard bracketing). Each identity is one
small `decide +kernel` normal-form comparison of word expansions.
-/

namespace L6

local notation "F2" => FreeAlgebra ℚ (Fin 2)

noncomputable section

/-- Integer word polynomials in `X = 0`, `Y = 1`. -/
abbrev WPoly := List (List (Fin 2) × ℤ)

/-- `Σ c • w` in `ℚ⟨X, Y⟩`. -/
def evw : WPoly → F2
  | [] => 0
  | (w, c) :: l => c • word w + evw l

def wmul (p q : WPoly) : WPoly := p.flatMap fun a => q.map fun b => (a.1 ++ b.1, a.2 * b.2)
def wscale (k : ℤ) (p : WPoly) : WPoly := p.map fun a => (a.1, k * a.2)

def wBT : BT → WPoly
  | .X => [([0], 1)]
  | .Y => [([1], 1)]
  | .br u v => wmul (wBT u) (wBT v) ++ wscale (-1) (wmul (wBT v) (wBT u))

def wL : List (ℤ × BT) → WPoly
  | [] => []
  | (k, u) :: l => wscale k (wBT u) ++ wL l

def wS : List (ℤ × String) → WPoly
  | [] => []
  | (k, s) :: l => (s.toList.map fun c => if c = 'X' then (0 : Fin 2) else 1, k) :: wS l

/-- Into the `U(𝔱₄)` normal form (letters `0, 1`, no `T` part) to reuse its sort. -/
def toP (p : WPoly) : Poly := p.map fun a => ((a.1.map Fin.castSucc, []), a.2)

theorem word_append (u v : List (Fin 2)) : word (u ++ v) = word u * word v := by
  simp [word, List.map_append, List.prod_append]

theorem evw_append (p q : WPoly) : evw (p ++ q) = evw p + evw q := by
  induction p with
  | nil => simp [evw]
  | cons a p ih => obtain ⟨w, c⟩ := a; simp [evw, ih, add_assoc]

theorem evw_wscale (k : ℤ) (p : WPoly) : evw (wscale k p) = k • evw p := by
  induction p with
  | nil => simp [evw, wscale]
  | cons a p ih =>
    obtain ⟨w, c⟩ := a
    simp only [wscale, List.map_cons] at ih ⊢
    simp [evw, ih, smul_add, mul_smul]

theorem evw_map_mul (w : List (Fin 2)) (c : ℤ) (q : WPoly) :
    evw (q.map fun b => (w ++ b.1, c * b.2)) = (c • word w) * evw q := by
  induction q with
  | nil => simp [evw]
  | cons b q ih =>
    obtain ⟨w, c⟩ := b
    simp only [List.map_cons, evw, ih, word_append, mul_add]
    rw [smul_mul_smul_comm, mul_comm]

theorem evw_wmul (p q : WPoly) : evw (wmul p q) = evw p * evw q := by
  induction p with
  | nil => simp [evw, wmul]
  | cons a p ih =>
    obtain ⟨w, c⟩ := a
    simp only [wmul, List.flatMap_cons] at ih ⊢
    rw [evw_append, ih, evw_map_mul, evw, add_mul]

theorem evw_wBT (u : BT) : evw (wBT u) = evBT (FreeAlgebra.ι ℚ 0) (FreeAlgebra.ι ℚ 1) u := by
  induction u with
  | X => simp [wBT, evw, evBT, word]
  | Y => simp [wBT, evw, evBT, word]
  | br u v hu hv =>
    rw [wBT, evw_append, evw_wscale, evw_wmul, evw_wmul, hu, hv, evBT]
    simp [sub_eq_add_neg]

theorem evw_wL (l : List (ℤ × BT)) :
    evw (wL l) = evL (FreeAlgebra.ι ℚ 0) (FreeAlgebra.ι ℚ 1) l := by
  induction l with
  | nil => simp [wL, evw, evL]
  | cons a l ih =>
    obtain ⟨k, u⟩ := a
    rw [wL, evw_append, evw_wscale, evw_wBT, ih, evL, zsmul_eq_mul]

theorem evw_wS (L : List (ℤ × String)) : evw (wS L) = ofInt L := by
  induction L with
  | nil => simp [wS, evw, ofInt]
  | cons a L ih =>
    obtain ⟨k, s⟩ := a
    simp [wS, evw, ih, ofInt, wordS]

/-- The letters `0, 1` of `U(𝔱₄)`'s `A` part, read as `X, Y`; the `T` part is zero. -/
def Aw : Fin 3 → F2 := ![FreeAlgebra.ι ℚ 0, FreeAlgebra.ι ℚ 1, 0]

theorem wordA_castSucc (w : List (Fin 2)) : wordA Aw (w.map Fin.castSucc) = word w := by
  induction w with
  | nil => simp [wordA, word]
  | cons i w ih =>
    simp only [List.map_cons, wordA, ih, word, List.prod_cons]
    fin_cases i <;> rfl

theorem ev_toP (p : WPoly) : ev Aw (0 : Fin 3 → F2) (toP p) = evw p := by
  induction p with
  | nil => simp [toP, ev, evw]
  | cons a p ih =>
    obtain ⟨w, c⟩ := a
    simp only [toP, List.map_cons] at ih ⊢
    rw [ev, ih, evw, evM, wordA_castSucc, zsmul_eq_mul]
    simp [wordA]

theorem evw_eq_of_normS {p q : WPoly} (h : normS (toP p) = normS (toP q)) : evw p = evw q := by
  have hc : ∀ g : Fin 3, g ≠ 2 → Commute ((0 : Fin 3 → F2) 2) ((0 : Fin 3 → F2) g) :=
    fun _ _ => Commute.zero_left _
  rw [← ev_toP, ← ev_toP, ← ev_normS hc, h, ev_normS hc]

end
end L6
