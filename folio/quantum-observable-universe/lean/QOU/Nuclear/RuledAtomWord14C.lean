import QOU.Observations.KnotConvolutionOperator

/-!
# The ruled ¹⁴C braid word, and why its closure cannot carry the isobar colour

Thread "Find ruled ¹⁴C braid word" (2026-12-03). Probe and preregistration:
`computations/probes/ruled_atom_word_14c/`.

## The word (assembled from rulings already on record; nothing new is chosen)

Write `V(s) = σ_s σ_{s+1}⁻¹`, the γγ vertex.

* Nucleon block `k` sits on strands `3k, 3k+1, 3k+2` and carries the Borromean word `V(3k)³`.
  Proton and neutron share it: `d → u` relabels a strand and adds no crossing
  (`QOU.BraidsAndKnots.BetaDecayFoldingWord`).
* The bond between blocks `k` and `k+1` is the ruled letter `V(3k+2)³` (cheapest-passing rule,
  owner card 2026-11-25; scorecard row 2026-11-27).
* The blocks are contiguous and bonded as a chain (`QOU.OneDim.GammaGammaLinearLayout`).

The bond cubes have disjoint supports (`3k+2 … 3k+4`), so their order does not matter; the
nucleon cubes come first, as in the deuteron word `F · V(2)³` of `QOU.Nuclear.BondWordOptions`.
For `A = 14`: 42 strands, 27 cubes, 162 crossings.

## What is proved (all by `decide +kernel`, the kernel's own evaluation, on finite data, or by unfolding)

* `ruledAtomWord14_length` — 162 crossings.
* `writhe_ruledAtomWord14` — writhe `0`.
* `perm_ruledAtomWord14` — the underlying permutation is the identity, so the closure has
  42 components, each one strand.
* `linking_ruledAtomWord14` — every pair of strands crosses with signed total `0`: all pairwise
  linking numbers vanish.
* `nucleusWord_eq` — the ruled word of a nucleus depends only on the number of nucleons, not on
  which are protons.
* `colourRule_isobar_eq` — **the no-go.** For any rule `f` sending a braid word to a colour `N`,
  and any central convolution operator `z` (`KnotConvolutionOperator.ConvOp`), `z` acts by the
  same scalar on ¹⁴C (6 protons) and ¹⁴N (7 protons). So no rule that reads the closure alone
  can give a central (knot convolution) operator an isobar splitting; its contribution to
  `ΔB(¹⁴N − ¹⁴C)` is `0`.

## Scope

* The link type of the closure beyond components, writhe and pairwise linking (for instance
  whether it is split) is not computed here.
* A rule that separates the isobars must read the strand flavour labels. Those fix
  `T_z = (Z − N)/2` and nothing more; choosing `T` from `T_z` is gap G5. The variational reading
  of PR #11063 (H-var) gives `T = A/2` for both isobars with the ruled letter, so it does not
  separate them either. The rule `N = 2|T_z| + 1` separates them but is a choice, not derived.
* No measured value enters. Pure `ℕ`/`ℤ` data.
-/

namespace QOU.Nuclear.RuledAtomWord14C

open QOU.Observations.KnotConvolutionOperator

/-- A crossing `σ_i^{e}`, `e = ±1`. -/
abbrev Crossing := ℕ × ℤ

/-- The γγ vertex `V(s) = σ_s σ_{s+1}⁻¹`. -/
def V (s : ℕ) : List Crossing := [(s, 1), (s + 1, -1)]

/-- `V(s)³`. -/
def cube (s : ℕ) : List Crossing := V s ++ V s ++ V s

/-- The ruled chain word on `3A` strands: nucleon cubes, then bond cubes. -/
def ruledAtomWord (A : ℕ) : List Crossing :=
  ((List.range A).map (fun k => cube (3 * k))).flatten ++
  ((List.range (A - 1)).map (fun k => cube (3 * k + 2))).flatten

/-- The word of a nucleus given its nucleons (`true` = proton). The flavour is a strand label
and enters no crossing, so it is not read. -/
def nucleusWord (nucleons : List Bool) : List Crossing := ruledAtomWord nucleons.length

theorem nucleusWord_eq (ns : List Bool) : nucleusWord ns = ruledAtomWord ns.length := rfl

/-- Writhe: sum of crossing signs. -/
def writhe (w : List Crossing) : ℤ := (w.map Prod.snd).sum

/-- Swap the entries at positions `i`, `i+1`. -/
def swapAt (p : List ℕ) (i : ℕ) : List ℕ :=
  (p.set i (p.getD (i + 1) 0)).set (i + 1) (p.getD i 0)

/-- Strand labels at each position after reading the word (`p[pos] = strand`). -/
def finalPositions (w : List Crossing) (n : ℕ) : List ℕ :=
  w.foldl (fun p c => swapAt p c.1) (List.range n)

/-- The crossing records: `(strand a, strand b, sign)` for each crossing, in order. -/
def records (w : List Crossing) (n : ℕ) : List (ℕ × ℕ × ℤ) :=
  (w.foldl (fun (acc : List ℕ × List (ℕ × ℕ × ℤ)) c =>
      let p := acc.1
      let a := p.getD c.1 0
      let b := p.getD (c.1 + 1) 0
      (swapAt p c.1, (min a b, max a b, c.2) :: acc.2))
    (List.range n, [])).2

/-- Signed crossing total between the strands of one record's pair. -/
def pairTotal (rs : List (ℕ × ℕ × ℤ)) (a b : ℕ) : ℤ :=
  ((rs.filter (fun r => r.1 = a ∧ r.2.1 = b)).map (fun r => r.2.2)).sum

/-- Every pair that crosses has signed total zero (so every linking number, half of it, is 0). -/
def allLinkingZero (w : List Crossing) (n : ℕ) : Bool :=
  let rs := records w n
  rs.all (fun r => pairTotal rs r.1 r.2.1 = 0)

theorem ruledAtomWord14_length : (ruledAtomWord 14).length = 162 := by decide +kernel

theorem writhe_ruledAtomWord14 : writhe (ruledAtomWord 14) = 0 := by decide +kernel

theorem perm_ruledAtomWord14 : finalPositions (ruledAtomWord 14) 42 = List.range 42 := by
  decide +kernel

theorem linking_ruledAtomWord14 : allLinkingZero (ruledAtomWord 14) 42 = true := by decide +kernel

/-- ¹⁴C: 6 protons, 8 neutrons. -/
def carbon14 : List Bool := List.replicate 6 true ++ List.replicate 8 false

/-- ¹⁴N: 7 protons, 7 neutrons. -/
def nitrogen14 : List Bool := List.replicate 7 true ++ List.replicate 7 false

theorem carbon14_ne_nitrogen14 : carbon14 ≠ nitrogen14 := by decide

theorem isobar_words_eq : nucleusWord carbon14 = nucleusWord nitrogen14 := by
  simp [nucleusWord, carbon14, nitrogen14]

/-- **No-go.** Whatever rule `f` reads a colour off the braid word, a central convolution
operator acts by the same scalar on ¹⁴C and ¹⁴N. -/
theorem colourRule_isobar_eq {R : Type*} (f : List Crossing → ℕ) (z : ConvOp R) :
    z.c (f (nucleusWord carbon14)) = z.c (f (nucleusWord nitrogen14)) := by
  rw [isobar_words_eq]

end QOU.Nuclear.RuledAtomWord14C
