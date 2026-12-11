import Mathlib.Data.List.Basic
import Mathlib.Tactic.DeriveFintype

set_option autoImplicit false

/-!
# Strand and component ledger for the lepton, neutrino, quark and meson words

Named choices N5 (lepton ladder), N8 (neutrino `σ₁ ∈ B₂`, framing `+1`), N9 (quark = unknot
strand) and N26 (closure components = constituents; meson `σ₀^{±2}`) are statements about how the
strands of a braid word close up. This file is an exact combinatorial ledger of those words:
the closure permutation, which strands form one component, the blackboard self-writhe (framing)
of each component, twice the linking number of two components, and the sub-braid obtained by
deleting every strand outside a set. All computations are by `decide` on explicit words; no ring,
no number other than crossing signs, no measured value.

A word on `n` strands is a list of letters `(i, s)`: a crossing of the strands at positions `i`
and `i + 1`, positive iff `s = true`. Strands are labelled by their starting position.

Results:

* `neutrino_*`, `antineutrino_*`: `σ₁ ∈ B₂` closes to one component of framing `+1`; `σ₁⁻¹` to one
  component of framing `-1` (the 2026-12-07 ruling's data).
* `electron_*`: `σ₀σ₁σ₀` has two components, strands `{0, 2}` and `{1}`, linking number `1`; the
  component `{0, 2}` has framing `+1`, and **deleting strand `1` leaves exactly the neutrino word
  `σ₁ ∈ B₂`** (`electron_restrict_02`); the other component is a bare strand.
* `muon_*`, `tau_*`: the ledger words `σ₀⁴σ₁⁻¹`, `σ₀⁶σ₁⁻¹` have linking numbers `2`, `3`, and
  their two-strand component is the antineutrino word `σ₁⁻¹` (framing `-1`). So the lepton words
  as written do not carry one framing pattern; N5 is a statement about unframed link classes.
* `borromean_*`: `(σ₀σ₁⁻¹)³` is pure (three components), every pairwise linking number is `0`,
  every component has framing `0`, and deleting all but one strand leaves the empty word: each
  quark strand is a framing-`0` unknot, **not** the framing-`+1` neutrino word.
* `meson_*`, `two_strand_shortest_linked`: on two strands, among all words of length at most
  `2`, the only one with two components and linking number `+1` is `σ₀²`; `σ₀^k` is pure iff `k`
  is even, with linking number `k/2` (checked for `k ≤ 8`).
* `vertex_*`: the photon vertex `σ₀σ₁⁻¹` closes to one component of framing `0`.

Ref: [birman1974] J. S. Birman, *Braids, Links, and Mapping Class Groups* (1974), §1.4 (closure,
pure braids). Ref: [rolfsen] D. Rolfsen, *Knots and Links* (1976), §5.D (linking number from a
diagram). Ref: [leitner2026] `def:neutrino-knot`, `def:antineutrino-knot`, `def:electron-knot`,
`rem:lepton-word-gauge-ledger`, `def:up-quark`, `def:categorical-meson`.
-/

namespace QOU.StandardModel.StrandComponentLedger

/-- A crossing of the strands at positions `i`, `i+1`; positive iff the flag is `true`. -/
abbrev Letter := ℕ × Bool

abbrev Word := List Letter

/-- Exchange the strands at positions `i` and `i + 1`. -/
def swapAt (arr : List ℕ) (i : ℕ) : List ℕ :=
  (arr.set i (arr.getD (i + 1) 0)).set (i + 1) (arr.getD i 0)

def sgn (s : Bool) : ℤ := if s then 1 else -1

/-- The crossings of a word, as (strand, strand, sign), from a starting arrangement. -/
def crossingsFrom : List ℕ → Word → List (ℕ × ℕ × ℤ)
  | _, [] => []
  | arr, (i, s) :: w => (arr.getD i 0, arr.getD (i + 1) 0, sgn s) :: crossingsFrom (swapAt arr i) w

/-- The final arrangement of strands. -/
def finalFrom : List ℕ → Word → List ℕ
  | arr, [] => arr
  | arr, (i, _) :: w => finalFrom (swapAt arr i) w

def crossings (n : ℕ) (w : Word) : List (ℕ × ℕ × ℤ) := crossingsFrom (List.range n) w

/-- Closure map: the strand that ends at position `j` continues as strand `j`. -/
def next (n : ℕ) (w : Word) (a : ℕ) : ℕ := (finalFrom (List.range n) w).findIdx (· == a)

/-- Component of a strand: the least label in its closure orbit. -/
def comp (n : ℕ) (w : Word) (a : ℕ) : ℕ :=
  ((List.range n).map (fun k => (next n w)^[k] a)).foldl min a

/-- Number of closure components. -/
def numComponents (n : ℕ) (w : Word) : ℕ :=
  ((List.range n).filter (fun a => comp n w a == a)).length

/-- Blackboard self-writhe (framing) of the component with representative `c`. -/
def selfWrithe (n : ℕ) (w : Word) (c : ℕ) : ℤ :=
  ((crossings n w).filter (fun x => comp n w x.1 == c && comp n w x.2.1 == c)).foldr
    (fun x acc => x.2.2 + acc) 0

/-- Twice the linking number of the components with representatives `c ≠ d`. -/
def lk2 (n : ℕ) (w : Word) (c d : ℕ) : ℤ :=
  ((crossings n w).filter (fun x =>
      (comp n w x.1 == c && comp n w x.2.1 == d) || (comp n w x.1 == d && comp n w x.2.1 == c))).foldr
    (fun x acc => x.2.2 + acc) 0

/-- Delete every strand outside `S`: the crossings among strands of `S`, re-indexed by relative
position. -/
def restrictFrom (S : List ℕ) : List ℕ → Word → Word
  | _, [] => []
  | arr, (i, s) :: w =>
      let a := arr.getD i 0
      let b := arr.getD (i + 1) 0
      if S.contains a && S.contains b then
        ((arr.take i).countP (fun x => S.contains x), s) :: restrictFrom S (swapAt arr i) w
      else restrictFrom S (swapAt arr i) w

def restrict (n : ℕ) (w : Word) (S : List ℕ) : Word := restrictFrom S (List.range n) w

/-! ## Words -/

def nu : Word := [(0, true)]
def nuBar : Word := [(0, false)]
def electron : Word := [(0, true), (1, true), (0, true)]
def muon : Word := List.replicate 4 (0, true) ++ [(1, false)]
def tau : Word := List.replicate 6 (0, true) ++ [(1, false)]
def tau' : Word := List.replicate 5 (0, true) ++ [(1, true), (0, true)]
def vertex : Word := [(0, true), (1, false)]
def borromean : Word := vertex ++ vertex ++ vertex
def meson : Word := [(0, true), (0, true)]
def sigmaPow (k : ℕ) : Word := List.replicate k (0, true)

/-! ## Neutrino and antineutrino (N8) -/

theorem nu_components : numComponents 2 nu = 1 := by decide
theorem nu_framing : selfWrithe 2 nu 0 = 1 := by decide
theorem nuBar_components : numComponents 2 nuBar = 1 := by decide
theorem nuBar_framing : selfWrithe 2 nuBar 0 = -1 := by decide

/-! ## Charged leptons (N5) -/

theorem electron_components : numComponents 3 electron = 2 := by decide
theorem electron_comp : comp 3 electron 0 = 0 ∧ comp 3 electron 2 = 0 ∧ comp 3 electron 1 = 1 := by
  decide
theorem electron_lk : lk2 3 electron 0 1 = 2 := by decide
theorem electron_framings : selfWrithe 3 electron 0 = 1 ∧ selfWrithe 3 electron 1 = 0 := by decide
/-- Deleting strand `1` from the electron leaves the neutrino word `σ₁ ∈ B₂`. -/
theorem electron_restrict_02 : restrict 3 electron [0, 2] = nu := by decide
theorem electron_restrict_1 : restrict 3 electron [1] = [] := by decide

theorem muon_components : numComponents 3 muon = 2 := by decide
theorem muon_comp : comp 3 muon 0 = 0 ∧ comp 3 muon 1 = 1 ∧ comp 3 muon 2 = 1 := by decide
theorem muon_lk : lk2 3 muon 0 1 = 4 := by decide
theorem muon_framings : selfWrithe 3 muon 0 = 0 ∧ selfWrithe 3 muon 1 = -1 := by decide
/-- The muon's two-strand component is the antineutrino word. -/
theorem muon_restrict_12 : restrict 3 muon [1, 2] = nuBar := by decide

theorem tau_components : numComponents 3 tau = 2 := by decide
theorem tau_lk : lk2 3 tau 0 1 = 6 := by decide
theorem tau_restrict_12 : restrict 3 tau [1, 2] = nuBar := by decide

theorem tau'_components : numComponents 3 tau' = 2 := by decide
theorem tau'_comp : comp 3 tau' 0 = 0 ∧ comp 3 tau' 1 = 1 ∧ comp 3 tau' 2 = 0 := by decide
theorem tau'_lk : lk2 3 tau' 0 1 = 6 := by decide
theorem tau'_framing : selfWrithe 3 tau' 0 = 1 := by decide
/-- The other `lk = 3` representative carries the neutrino word instead. -/
theorem tau'_restrict_02 : restrict 3 tau' [0, 2] = nu := by decide

/-! ## Baryon strands (N9) -/

theorem borromean_pure : numComponents 3 borromean = 3 := by decide
theorem borromean_lk :
    lk2 3 borromean 0 1 = 0 ∧ lk2 3 borromean 0 2 = 0 ∧ lk2 3 borromean 1 2 = 0 := by decide
theorem borromean_framings :
    selfWrithe 3 borromean 0 = 0 ∧ selfWrithe 3 borromean 1 = 0 ∧ selfWrithe 3 borromean 2 = 0 := by
  decide
/-- Each strand of the Borromean word, alone, is the empty word: a framing-`0` unknot. -/
theorem borromean_restrict_single :
    restrict 3 borromean [0] = [] ∧ restrict 3 borromean [1] = [] ∧ restrict 3 borromean [2] = [] := by
  decide
/-- So a quark strand is not the neutrino word. -/
theorem quark_strand_ne_nu : restrict 3 borromean [0] ≠ nu := by decide

/-! ## Photon vertex (N1/N2) -/

theorem vertex_components : numComponents 3 vertex = 1 := by decide
theorem vertex_framing : selfWrithe 3 vertex 0 = 0 := by decide

/-! ## Meson (N26) -/

theorem meson_components : numComponents 2 meson = 2 := by decide
theorem meson_lk : lk2 2 meson 0 1 = 2 := by decide
theorem meson_framings : selfWrithe 2 meson 0 = 0 ∧ selfWrithe 2 meson 1 = 0 := by decide

/-- All two-strand words of length at most two. -/
def twoStrandShort : List Word :=
  [[], [(0, true)], [(0, false)], [(0, true), (0, true)], [(0, true), (0, false)],
   [(0, false), (0, true)], [(0, false), (0, false)]]

/-- Among two-strand words of length `≤ 2`, the only one with two components and linking number
`+1` is the meson `σ₀²`. -/
theorem two_strand_shortest_linked :
    twoStrandShort.filter (fun w => numComponents 2 w == 2 && lk2 2 w 0 1 == 2) = [meson] := by
  decide

/-- `σ₀^k` on two strands: two components iff `k` is even, and then linking number `k/2`
(`lk2 = k`); checked for `k ≤ 8`. -/
theorem sigmaPow_ladder :
    ∀ k, k ≤ 8 → (numComponents 2 (sigmaPow k) = 2 ↔ k % 2 = 0) ∧
      (k % 2 = 0 → lk2 2 (sigmaPow k) 0 1 = k) := by
  decide

/-! ## Minimal chiral one-component two-strand closure (N8 → N26 + N37) -/

/-- Crossing-sign mirror (time/chirality reversal `σ_i^ε ↦ σ_i^{-ε}`) of a braid word. -/
def mirrorWord (w : Word) : Word :=
  w.map (fun (i, s) => (i, !s))

/-- Among all two-strand words of length `≤ 2`, the one-component closures with non-zero
blackboard self-writhe (required for Weyl chiral separation from the mirror word) are uniquely
the single-crossing framed unknots `nu = σ₁ ∈ B₂` (framing `+1`) and `nuBar = σ₁⁻¹ ∈ B₂`
(framing `−1`), exchanged by `mirrorWord`. Which of the two signs is named matter is the
global orientation/matter convention N37. -/
theorem minimal_chiral_two_strand_closure :
    twoStrandShort.filter (fun w => numComponents 2 w == 1 && selfWrithe 2 w 0 != 0) =
      [nu, nuBar] := by
  decide

/-- Equivalent membership characterisation of `minimal_chiral_two_strand_closure` (`N8 → N26 + N37`). -/
theorem minimal_chiral_two_strand_closure_iff (w : Word) (hw : w ∈ twoStrandShort) :
    (numComponents 2 w = 1 ∧ selfWrithe 2 w 0 ≠ 0) ↔ (w = nu ∨ w = nuBar) := by
   revert w hw
   decide

theorem mirrorWord_nu_eq_nuBar : mirrorWord nu = nuBar ∧ mirrorWord nuBar = nu := by
  decide

end QOU.StandardModel.StrandComponentLedger
