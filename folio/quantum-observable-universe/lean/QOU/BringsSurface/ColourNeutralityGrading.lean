/-!
# Colour R-matrix: neutrality grading is exact, S3 relabelling is a symmetry only at t = 1
(core-only; no Mathlib). Local rule of the U_t(sl3) fundamental braid generator on two
colour labels a b : Fin 3, with coefficients cleared of 1/t: the extra term has coefficient
`c = t^2 - 1` (originally `t - 1/t`). Matches `rgb_colour_rmatrix_s3_probe.py`.
Scope: the 2-strand local rule only; the colour-tube = Klein-leaf identification is not proved.
-/
namespace QOU.BringsSurface.ColourGrading

abbrev Col := Fin 3

/-- outputs of the local generator on the pair (a,b): list of (pair, coefficient), c = t^2-1. -/
def rOut (c : Int) (a b : Col) : List ((Col × Col) × Int) :=
  if a = b then [((a, a), 1)]            -- t scaled away: overall normalisation
  else if a.val < b.val then [((b, a), 1)]
  else [((b, a), 1), ((a, b), c)]

/-- colour counts of a pair -/
def cnt (p : Col × Col) (k : Col) : Nat :=
  (if p.1 = k then 1 else 0) + (if p.2 = k then 1 else 0)

/-- support of the outputs (independent of c) -/
def rSupp (a b : Col) : List (Col × Col) := (rOut 0 a b).map (·.1)

/-- P1: every output pair of every local generator has the same colour counts as the input
(neutrality / weight grading is exact). The coefficient c (any t) does not enter the support
except through the extra term, whose pair is the input pair itself. -/
theorem weight_conserved :
    ∀ a b : Col, ∀ o ∈ rSupp a b, ∀ k : Col, cnt o k = cnt (a, b) k := by
  decide

/-- the extra term (present when a > b) has the input pair itself, so also weight-preserving
for every c. -/
theorem extra_term_support (c : Int) (a b : Col) (h : b.val < a.val) :
    ((a, b), c) ∈ rOut c a b := by
  have : a ≠ b := fun e => by subst e; omega
  have h2 : ¬ a.val < b.val := by omega
  simp [rOut, this, h2]

/-- P2 witness: relabel colours 0 <-> 1 (swap), apply to input (0,1).
act-then-relabel gives only (0,1) with coefficient 1 ( = relabel of (1,0)); relabel-then-act on
(1,0) has the extra term ((1,0), c). They agree on that term iff c = 0, i.e. t^2 = 1. -/
def swp : Col → Col := fun x => if x = 0 then 1 else if x = 1 then 0 else x

theorem relabel_then_act_extra (c : Int) :
    ((1, 0), c) ∈ rOut c (swp 0) (swp 1) := by
  simp [swp, rOut]

theorem rOut_01 (c : Int) : rOut c 0 1 = [((1, 0), 1)] := by
  simp [rOut]

theorem act_then_relabel_no_extra (c : Int) :
    ∀ e ∈ (rOut c 0 1).map (fun x => ((swp x.1.1, swp x.1.2), x.2)), e = ((0, 1), 1) := by
  rw [rOut_01]; intro e he; simp [swp] at he; rw [he]

theorem noncommute_of_c_ne_zero (c : Int) :
    c ≠ 0 → ((1, 0), c) ∈ rOut c (swp 0) (swp 1) ∧ ((1, 0), c) ∉ (rOut c 0 1).map (fun x => ((swp x.1.1, swp x.1.2), x.2)) := by
  intro hc
  refine ⟨relabel_then_act_extra c, ?_⟩
  intro h
  have := act_then_relabel_no_extra c _ h
  simp at this

end QOU.BringsSurface.ColourGrading
