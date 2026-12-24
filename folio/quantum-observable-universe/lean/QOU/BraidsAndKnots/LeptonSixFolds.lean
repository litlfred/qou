import QOU.BraidsAndKnots.BetaDecayFoldingWord

set_option autoImplicit false

/-!
# The six lepton folds

Owner request, 2026-12-06: *"Formalize the 6 lepton folds."* Mathematics only: the lepton word
`V₀²V₁ = σ₀σ₁⁻¹σ₀σ₁⁻¹σ₁σ₂⁻¹` is the γγ word of `QOU.Nuclear.NineStrandConditionalDischarge`
(`leptonWordV0SqV1`), its folding word is `leptonFold` of `QOU.BraidsAndKnots.BetaDecayFoldingWord`,
and `betaFinalFold = V₀³V₃²V₄` is the nucleon core (6 folds) followed by the lepton word shifted
up three slots (6 folds). No measured value, no pin and no fitted constant enters this file.

## What is proved unconditionally

* §1 The six folds, letter by letter: sides `0,1,0,1,1,2`, orientations `+,−,+,−,+,−`, three
  positive and three negative, every adjacent pair of opposite sign, six folds, generators
  `≤ 2` so the word lies in `6` strands (`InRange 6`), closing to four components.
* §2 The boundary with the single strip (rule Q). The first four folds are exactly the
  figure-eight strip `ruleQFold 4`; folds `5` and `6` (indices `4,5`) are `shiftFold 1 (ruleQFold 2)`
  and lie off rule Q (side `1`, `2` where rule Q puts `0`, `1`). In `betaFinalFold` the core (steps
  `0–5`) is rule Q, while **all six** lepton steps `6–11` lie off rule Q, because the whole lepton
  word is shifted by three slots.
* §3 The lepton half of `betaFinalFold` is the lepton word: `take 6 = borromeanFold`,
  `drop 6 = shiftFold 3 leptonFold`, `6 + 6 = 12`.
* §4 Over a generic commutative ring `R` (§7c, no ordering and no archimedean construct): the fold
  product `foldProduct wp wm` with free per-orientation weights `wp wm : R` of a γγ chain is
  `(wp·wm)^k`; for the lepton word `(wp·wm)^3`, for `betaFinalFold` `(wp·wm)^6`, and it factors as
  core times lepton. The signed fold sum of any weight `x : R` over a γγ chain is `0`.
  `wp`, `wm` are free: no value is selected here, so this is the combinatorial skeleton of a
  trace over the folds and not a weight.

## What is conditional

Whether the folds `5, 6` (and, in `betaFinalFold`, all of steps `6–11`) are traced by a
rotation-glued q-tetrahedron chain is the open slot-shift question C-FW1
(`BetaDecayFoldingWord.FoldSlotShift`). §5 isolates the part of it the lepton word alone needs, as
the content-bearing class `LeptonSlotRestart` (hypotheses only: the single strip is traced, a traced
even chain continues with the unit restarted at slot `1`, tracing implies the proved orientation
law). It is implied by `FoldSlotShift` (`leptonSlotRestart_of_foldSlotShift`). No instance is
provided; `leptonSlotRestart_alternating` shows only that the class does not contradict the
orientation law, and `not_leptonSlotRestart_true` that the class is not satisfied by a trivial
predicate. The `betaFinalFold` steps `6–11` need restarts at slots `3` and `4` and so the full
`FoldSlotShift`.
-/

namespace QOU.BraidsAndKnots.LeptonSixFolds

open QOU.BraidsAndKnots.QTetFoldRibbon
open QOU.BraidsAndKnots.BetaDecayFoldingWord
open QOU.Mass.GammaGammaWordSelection (Crossing)
open QOU.QBeta.GammaGammaLeptonPair (wordPerm numComponents InRange)
open QOU.Nuclear.NineStrandConditionalDischarge
  (leptonWordV0SqV1 twiceSetLinking hopfCompA hopfCompB)

/-! ## §1 The six folds -/

/-- The six folds, as steps (side, orientation). -/
theorem leptonFold_eq_steps :
    leptonFold = [⟨0, 1⟩, ⟨1, -1⟩, ⟨0, 1⟩, ⟨1, -1⟩, ⟨1, 1⟩, ⟨2, -1⟩] := by decide

theorem leptonFold_length : leptonFold.length = 6 := by decide

/-- Three positive and three negative folds. -/
theorem leptonFold_sign_count :
    (leptonFold.filter fun s => 0 < s.orient).length = 3 ∧
      (leptonFold.filter fun s => s.orient < 0).length = 3 := by decide

/-- Every adjacent pair of folds has opposite orientation (five alternations among six folds). -/
theorem leptonFold_adjacent_opposite :
    ∀ t ∈ List.range 5, (leptonFold.map FoldStep.orient)[t]? ≠ (leptonFold.map FoldStep.orient)[t + 1]? := by
  decide

/-- Orientations of the six folds are those of rule Q (`ε_t = (−1)^t`). -/
theorem leptonFold_orientations :
    leptonFold.readout.map Prod.snd = (ruleQ 6).map Prod.snd := leptonFold_alternating

/-- The six folds read out the lepton word `V₀²V₁`, a γγ word on six strands; its crossings use
only the generators `0, 1, 2`. -/
theorem leptonFold_word :
    toBraid leptonFold = leptonWordV0SqV1 ∧ InRange 6 (toBraid leptonFold) ∧
      (∀ c ∈ toBraid leptonFold, c.gen ≤ 2) := by
  refine ⟨leptonFold_toBraid, ?_, ?_⟩
  · unfold InRange; decide
  · decide

/-- Closure: four components, Hopf link `{0,2,3}`–`{1}`; this is `leptonFold_closure`
restated next to the six folds. -/
theorem leptonFold_closure' :
    numComponents (wordPerm 6 (toBraid leptonFold)) = 4 ∧
      twiceSetLinking 6 (toBraid leptonFold) hopfCompA hopfCompB = 2 := leptonFold_closure

/-! ## §2 The boundary with the single strip (rule Q) -/

/-- The first four folds are the figure-eight strip. -/
theorem leptonFold_take_four : leptonFold.take 4 = figureEightFold := by decide

/-- The last two folds are the two-fold unit restarted one slot higher. -/
theorem leptonFold_drop_four : leptonFold.drop 4 = shiftFold 1 (ruleQFold 2) := by decide

/-- Folds `1–4` (indices `0–3`) agree with rule Q in side and orientation. -/
theorem leptonFold_prefix_ruleQ :
    ∀ t ∈ List.range 4, leptonFold.readout[t]? = (ruleQ 6)[t]? := by decide

/-- Folds `5, 6` (indices `4, 5`) differ from rule Q in the side. -/
theorem leptonFold_tail_off_ruleQ :
    leptonFold.readout[4]? ≠ (ruleQ 6)[4]? ∧ leptonFold.readout[5]? ≠ (ruleQ 6)[5]? := by decide

/-- In `betaFinalFold` the nucleon core (steps `0–5`) is rule Q. -/
theorem betaFinalFold_core_ruleQ :
    ∀ t ∈ List.range 6, betaFinalFold.readout[t]? = (ruleQ 12)[t]? := by decide

/-- In `betaFinalFold` every lepton step (`6–11`) lies off rule Q in the side (the lepton word is
shifted by three slots), while every orientation is rule Q's. -/
theorem betaFinalFold_lepton_off_ruleQ :
    (∀ t ∈ List.range' 6 6, betaFinalFold.readout[t]? ≠ (ruleQ 12)[t]?) ∧
      betaFinalFold.readout.map Prod.snd = (ruleQ 12).map Prod.snd := by
  refine ⟨by decide, ?_⟩
  have h := betaFinalFold_alternating
  unfold Alternating at h
  rwa [show betaFinalFold.length = 12 from betaFinalFold_length] at h

/-! ## §3 The lepton half of `betaFinalFold` -/

theorem betaFinalFold_core_half : betaFinalFold.take 6 = borromeanFold := by decide

theorem betaFinalFold_lepton_half : betaFinalFold.drop 6 = shiftFold 3 leptonFold := by decide

/-- `12 = 6 + 6`: six core folds and six lepton folds. -/
theorem betaFinalFold_six_plus_six :
    betaFinalFold.length = nucleonCoreFold.length + (shiftFold 3 leptonFold).length ∧
      nucleonCoreFold.length = 6 ∧ (shiftFold 3 leptonFold).length = 6 := by decide

/-! ## §4 Generic-ring fold products and signed sums (`[CommRing R]`) -/

section GenericRing

variable {R : Type*} [CommRing R]

/-- Per-fold weight with free values `wp` (orientation `+1`) and `wm` (otherwise). -/
def foldFactor (wp wm : R) (s : FoldStep) : R := if 0 < s.orient then wp else wm

/-- Product of the per-fold weights of a folding word. -/
def foldProduct (wp wm : R) (fw : FoldingWord) : R := (fw.map (foldFactor wp wm)).prod

/-- Signed sum of a constant weight over the folds. -/
def foldSignedSum (x : R) (fw : FoldingWord) : R := (fw.map fun s => (s.orient : R) * x).sum

theorem foldProduct_append (wp wm : R) (u v : FoldingWord) :
    foldProduct wp wm (u ++ v) = foldProduct wp wm u * foldProduct wp wm v := by
  simp [foldProduct, List.map_append, List.prod_append]

theorem foldProduct_shiftFold (wp wm : R) (k : ℕ) (fw : FoldingWord) :
    foldProduct wp wm (shiftFold k fw) = foldProduct wp wm fw := by
  simp only [foldProduct, shiftFold, List.map_map]
  congr 1

theorem foldProduct_vertexFold (wp wm : R) (i : ℕ) :
    foldProduct wp wm (vertexFold i) = wp * wm := by
  simp [foldProduct, vertexFold, foldFactor]

/-- A γγ chain of `k` vertices has fold product `(wp·wm)^k`. -/
theorem foldProduct_vertexChain (wp wm : R) (l : List ℕ) :
    foldProduct wp wm (vertexChain l) = (wp * wm) ^ l.length := by
  induction l with
  | nil => simp [foldProduct, vertexChain]
  | cons i l ih =>
    have : vertexChain (i :: l) = vertexFold i ++ vertexChain l := by simp [vertexChain]
    rw [this, foldProduct_append, foldProduct_vertexFold, ih, List.length_cons, pow_succ]
    ring

theorem foldProduct_leptonFold (wp wm : R) : foldProduct wp wm leptonFold = (wp * wm) ^ 3 := by
  have := foldProduct_vertexChain wp wm [0, 0, 1]
  simpa [leptonFold] using this

theorem foldProduct_betaFinalFold (wp wm : R) :
    foldProduct wp wm betaFinalFold = (wp * wm) ^ 6 := by
  have := foldProduct_vertexChain wp wm [0, 0, 0, 3, 3, 4]
  simpa [betaFinalFold] using this

/-- The fold product of the final word is the core times the (shifted) lepton word. -/
theorem foldProduct_betaFinalFold_split (wp wm : R) :
    foldProduct wp wm betaFinalFold =
      foldProduct wp wm nucleonCoreFold * foldProduct wp wm leptonFold := by
  rw [betaFinalFold_eq, foldProduct_append, foldProduct_shiftFold]

theorem foldSignedSum_vertexFold (x : R) (i : ℕ) : foldSignedSum x (vertexFold i) = 0 := by
  simp [foldSignedSum, vertexFold]

/-- The signed sum of a constant weight over a γγ chain cancels: orientations alternate. -/
theorem foldSignedSum_vertexChain (x : R) (l : List ℕ) : foldSignedSum x (vertexChain l) = 0 := by
  induction l with
  | nil => simp [foldSignedSum, vertexChain]
  | cons i l ih =>
    have : vertexChain (i :: l) = vertexFold i ++ vertexChain l := by simp [vertexChain]
    have h2 : ∀ u v : FoldingWord, foldSignedSum x (u ++ v) = foldSignedSum x u + foldSignedSum x v := by
      intro u v; simp [foldSignedSum, List.map_append, List.sum_append]
    rw [this, h2, foldSignedSum_vertexFold, ih, add_zero]

theorem foldSignedSum_leptonFold (x : R) : foldSignedSum x leptonFold = 0 :=
  foldSignedSum_vertexChain x [0, 0, 1]

end GenericRing

/-! ## §5 The conditional class -/

/-- The restart of the lepton unit at slot `1`: the only geometric input the lepton word alone
needs beyond rule Q. `Traced fw` means a rotation-glued q-tetrahedron fold chain traces `fw`.
Hypotheses only: the strip of four folds is traced, a traced chain of even length continues with
the two-fold unit restarted at slot `1`, and a traced word obeys the proved orientation law. The
class does not mention `leptonFold`; the conclusion is derived in `leptonFold_traced_of_restart`.
No instance on the geometric side exists (this is part of C-FW1). -/
class LeptonSlotRestart (Traced : FoldingWord → Prop) : Prop where
  single_strip_four : Traced (ruleQFold 4)
  restart_slot_one : ∀ fw : FoldingWord, Traced fw → Even fw.length → Traced (fw ++ vertexFold 1)
  faithful : ∀ fw : FoldingWord, Traced fw → Alternating fw

theorem leptonFold_eq_four_append_vertexFold : leptonFold = ruleQFold 4 ++ vertexFold 1 := by
  decide

/-- Under the slot-1 restart the six lepton folds are traced, and obey the orientation law. -/
theorem leptonFold_traced_of_restart (Traced : FoldingWord → Prop) [LeptonSlotRestart Traced] :
    Traced leptonFold ∧ Alternating leptonFold := by
  have h : Traced leptonFold := by
    rw [leptonFold_eq_four_append_vertexFold]
    exact LeptonSlotRestart.restart_slot_one _ LeptonSlotRestart.single_strip_four ⟨2, rfl⟩
  exact ⟨h, LeptonSlotRestart.faithful _ h⟩

/-- `FoldSlotShift` (C-FW1) implies the lepton restart. -/
theorem leptonSlotRestart_of_foldSlotShift (Traced : FoldingWord → Prop) [FoldSlotShift Traced] :
    LeptonSlotRestart Traced :=
  ⟨FoldSlotShift.single_strip 2, fun fw h he => FoldSlotShift.shift_vertex fw 1 h he,
    FoldSlotShift.faithful⟩

/-- Consistency only: the orientation law itself satisfies the class. This is not a geometric
tracing relation and is deliberately not an `instance`. -/
theorem leptonSlotRestart_alternating : LeptonSlotRestart Alternating :=
  leptonSlotRestart_of_foldSlotShift Alternating

/-- The class is not trivially satisfiable: the everywhere-true predicate fails `faithful`. -/
theorem not_leptonSlotRestart_true : ¬ LeptonSlotRestart (fun _ => True) := by
  intro h
  have := h.faithful [⟨0, 1⟩, ⟨0, 1⟩] trivial
  revert this
  decide

end QOU.BraidsAndKnots.LeptonSixFolds
