import QOU.BraidsAndKnots.QTetFoldRibbon
import QOU.Nuclear.NineStrandConditionalDischarge

set_option autoImplicit false

/-!
# A folding word for the 9-strand β-decay channel

Owner, 2026-12-03: *"get a real folding word something like beta decay"*. Mathematics only: the
decay `n → p e⁻ ν̄ₑ` is a reading. Folding words and their readout are from
`QOU.BraidsAndKnots.QTetFoldRibbon` (PR #11067); the 9-strand channel and its lepton word are from
`QOU.Nuclear.NineStrandBetaAmplitude` and `QOU.Nuclear.NineStrandConditionalDischarge`.

## What the corpus fixes, and what it does not

* **The nucleon core is already a folding word.** The proton and neutron share the Borromean word
  `(σ₀σ₁⁻¹)³ = V₀³` on three strands; they differ in the weight space the word acts on
  (`wpV3A` against `wnV3B`), not in the word. Its folding word is `borromeanFold`
  (`nucleonCoreFold_eq`). So the `d → u` change is a relabelling of a strand, with **no fold**.
* **The lepton sector is a γγ word.** The cost-minimal six-strand lepton word is
  `V₀²V₁ = σ₀σ₁⁻¹σ₀σ₁⁻¹σ₁σ₂⁻¹` (`leptonWordV0SqV1`). Every γγ word `V_{i₁} ⋯ V_{i_k}` is the
  readout of the folding word `vertexChain [i₁, …, i_k]` (`toBraid_vertexChain`), and every such
  folding word has the alternating orientations `ε_t = (−1)^t` that rotation gluing forces
  (`vertexChain_alternating`, compare `QTetFoldRibbon.fold_orientation`). So the γγ rule and the
  fold orientation law agree.
* **But the lepton word does not lie on one strip.** Rule Q puts hinge `t` on side `t mod 2`;
  the lepton folding word has sides `0,1,0,1,1,2` (`leptonFold_not_singleStrip`). Fold 4 restarts
  the two-fold unit one slot higher: `leptonFold = ruleQFold 4 ++ shift 1 (ruleQFold 2)`
  (`leptonFold_eq_ruleQ_shift`). No corpus rule says where the next q-tetrahedron attaches when
  the unit moves up a slot. That extension is the conjecture class `FoldSlotShift` below
  (chosen dictionary, primary, no instance on the geometric side).
* **The W boson and the `σ₀σ₁σ₀` electron are not folding words.** Both have two positive letters
  in a row, which an alternating chain cannot read out (`not_toBraid_of_second_positive`). The
  9-strand channel has no W word; its electron is the Hopf component of `V₀²V₁`.

## The word

`betaFinalFold = vertexChain [0, 0, 0, 3, 3, 4]`: the core on strands `0–2`, then the lepton word
on strands `3–8`. Twelve folds, alternating throughout (`betaFinalFold_alternating`), closing to
seven components (`betaFinalFold_components`): the Borromean rings (three), the Hopf link `e⁻`
(two, strand sets `{3,5,6}` and `{4}`), and two unknots (`ν̄ₑ` and the spare strand).

**The decay step** is folds `6–11` only under the reading that the six lepton strands start as
the split vacuum `1₆` (the reading of `stinespring_resolves_r1_vs_hopf`, which the C9-H
verification of 2026-12-03 found to be a change of model, not a derivation). Under the other
corpus reading R1 the lepton word is the same before and after and the decay adds no fold.
Scope (a). No measured value enters this file.
-/

namespace QOU.BraidsAndKnots.BetaDecayFoldingWord

open QOU.BraidsAndKnots.QTetFoldRibbon
open QOU.Mass.GammaGammaWordSelection (Crossing vertex GammaGammaWord)
open QOU.QBeta.GammaGammaLeptonPair (wordPerm numComponents)
open QOU.Nuclear.NineStrandConditionalDischarge
  (leptonWordV0SqV1 twiceSetLinking hopfCompA hopfCompB vacuum6_vs_hopf_closure_distinct)

/-- Braid words with explicit crossings (the γγ carrier). -/
abbrev BraidW := QOU.Mass.GammaGammaWordSelection.Word

/-! ## §1 γγ vertices as folds -/

/-- The γγ vertex `V_i = σ_i σ_{i+1}⁻¹` as two folds. -/
def vertexFold (i : ℕ) : FoldingWord := [⟨i, 1⟩, ⟨i + 1, -1⟩]

/-- The folding word of the γγ word `V_{i₁} ⋯ V_{i_k}`. -/
def vertexChain (l : List ℕ) : FoldingWord := l.flatMap vertexFold

/-- Shift every fold up `k` slots. -/
def shiftFold (k : ℕ) (fw : FoldingWord) : FoldingWord := fw.map fun s => ⟨s.side + k, s.orient⟩

/-- The readout of a folding word as a braid word with explicit crossings. -/
def toBraid (fw : FoldingWord) : BraidW := fw.map fun s => ⟨s.side, decide (0 < s.orient)⟩

theorem vertexFold_zero : vertexFold 0 = ruleQFold 2 := by decide

theorem toBraid_vertexChain (l : List ℕ) : toBraid (vertexChain l) = l.flatMap vertex := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [vertexChain, List.flatMap_cons, toBraid, List.map_append] at ih ⊢
    rw [ih]; rfl

/-- Every vertex chain reads out a γγ word. -/
theorem vertexChain_gammaGamma (l : List ℕ) : GammaGammaWord (toBraid (vertexChain l)) := by
  rw [toBraid_vertexChain]
  induction l with
  | nil => exact GammaGammaWord.nil
  | cons i l ih => exact GammaGammaWord.cons i ih

/-! ## §2 The orientation law -/

/-- **Alternating orientations**: the orientation sequence is that of rule Q, `ε_t = (−1)^t`, the
law `fold_orientation` proves for every rotation-glued chain. -/
def Alternating (fw : FoldingWord) : Prop :=
  fw.readout.map Prod.snd = (ruleQ fw.length).map Prod.snd

instance (fw : FoldingWord) : Decidable (Alternating fw) := by
  unfold Alternating; infer_instance

/-- **One strip**: the folding word is rule Q itself (hinge `t` on side `t mod 2`). -/
def SingleStrip (fw : FoldingWord) : Prop := fw = ruleQFold fw.length

instance (fw : FoldingWord) : Decidable (SingleStrip fw) := by
  unfold SingleStrip; infer_instance

theorem ruleQ_two : ruleQ 2 = [(0, 1), (1, -1)] := by decide

/-- Appending a vertex to an alternating word of even length keeps it alternating. -/
theorem alternating_append_vertex (fw : FoldingWord) (i : ℕ) (h : Alternating fw)
    (he : Even fw.length) : Alternating (fw ++ vertexFold i) := by
  obtain ⟨m, hm⟩ := he
  unfold Alternating at h ⊢
  have hl : (fw ++ vertexFold i).length = 2 * (m + 1) := by
    simp [vertexFold, hm]; ring
  have h' : fw.readout.map Prod.snd = (ruleQ (2 * m)).map Prod.snd := by
    rw [h, show fw.length = 2 * m by omega]
  rw [hl, ruleQ_add_two, List.map_append, ← h', ruleQ_two]
  simp [FoldingWord.readout, vertexFold]

theorem vertexChain_append (l : List ℕ) (i : ℕ) :
    vertexChain (l ++ [i]) = vertexChain l ++ vertexFold i := by
  simp [vertexChain]

theorem vertexChain_length (l : List ℕ) : (vertexChain l).length = 2 * l.length := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [vertexChain, List.flatMap_cons, List.length_append, List.length_cons] at ih ⊢
    rw [ih]; simp [vertexFold]; ring

/-- **Every γγ vertex chain has the alternating orientations of a rotation-glued fold chain.** -/
theorem vertexChain_alternating (l : List ℕ) : Alternating (vertexChain l) := by
  induction l using List.reverseRecOn with
  | nil => decide
  | append_singleton l i ih =>
    rw [vertexChain_append]
    exact alternating_append_vertex _ i ih ⟨l.length, by rw [vertexChain_length]; ring⟩

/-- An alternating chain reads out a negative second letter, so no word whose second letter is
positive is the readout of an alternating folding word. -/
theorem not_toBraid_of_second_positive (fw : FoldingWord) (h : Alternating fw)
    (c₀ c₁ : Crossing) (rest : BraidW) (hc : c₁.pos = true) :
    toBraid fw ≠ c₀ :: c₁ :: rest := by
  intro heq
  match fw, h, heq with
  | a :: b :: fw', h, heq =>
    simp only [toBraid, List.map_cons, List.cons.injEq] at heq
    have hb : decide (0 < b.orient) = true := by rw [← hc, ← heq.2.1]
    unfold Alternating at h
    simp only [FoldingWord.readout, List.map_cons, List.length_cons, ruleQ,
      List.range_succ_eq_map, List.map_map] at h
    simp only [List.cons.injEq, Nat.succ_eq_add_one] at h
    have hbo : b.orient = -1 := by simpa using h.2.1
    simp [hbo] at hb

/-! ## §3 The words of the channel -/

/-- The nucleon core `V₀³ = (σ₀σ₁⁻¹)³` (proton and neutron share it). -/
def nucleonCoreFold : FoldingWord := vertexChain [0, 0, 0]

theorem nucleonCoreFold_eq : nucleonCoreFold = borromeanFold := by decide

/-- The lepton word `V₀²V₁`. -/
def leptonFold : FoldingWord := vertexChain [0, 0, 1]

theorem leptonFold_toBraid : toBraid leptonFold = leptonWordV0SqV1 := by decide

theorem leptonFold_readout :
    leptonFold.readout = [(0, 1), (1, -1), (0, 1), (1, -1), (1, 1), (2, -1)] := by decide

/-- The lepton word restarts the unit one slot higher after four folds. -/
theorem leptonFold_eq_ruleQ_shift : leptonFold = ruleQFold 4 ++ shiftFold 1 (ruleQFold 2) := by
  decide

theorem leptonFold_alternating : Alternating leptonFold := vertexChain_alternating _

/-- The lepton folding word is not traced by one strip under rule Q. -/
theorem leptonFold_not_singleStrip : ¬ SingleStrip leptonFold := by decide

/-- Closure of the lepton word: four components; `{0,2,3}` and `{1}` form a Hopf link
(twice-linking 2), strands `4` and `5` are unknots. -/
theorem leptonFold_closure :
    numComponents (wordPerm 6 (toBraid leptonFold)) = 4 ∧
      twiceSetLinking 6 (toBraid leptonFold) hopfCompA hopfCompB = 2 := by
  rw [leptonFold_toBraid]
  exact ⟨(vacuum6_vs_hopf_closure_distinct).2.2.2.1, (vacuum6_vs_hopf_closure_distinct).2.2.2.2.2.1⟩

/-- **The 9-strand final-state folding word**: core on strands `0–2`, lepton word on `3–8`. -/
def betaFinalFold : FoldingWord := vertexChain [0, 0, 0, 3, 3, 4]

theorem betaFinalFold_eq : betaFinalFold = nucleonCoreFold ++ shiftFold 3 leptonFold := by decide

theorem betaFinalFold_length : betaFinalFold.length = 12 := by decide

theorem betaFinalFold_alternating : Alternating betaFinalFold := vertexChain_alternating _

theorem betaFinalFold_gammaGamma : GammaGammaWord (toBraid betaFinalFold) :=
  vertexChain_gammaGamma _

/-- Seven closure components on nine strands: 3 (Borromean) + 2 (Hopf) + 2 (unknots). -/
theorem betaFinalFold_components : numComponents (wordPerm 9 (toBraid betaFinalFold)) = 7 := by
  decide

/-- The strand permutation of the final word: the core strands close on themselves, the lepton
strands `3,5,6` form one cycle, `4`, `7`, `8` are fixed. -/
theorem betaFinalFold_perm :
    (wordPerm 9 (toBraid betaFinalFold)) 0 = 0 ∧ (wordPerm 9 (toBraid betaFinalFold)) 1 = 1 ∧
      (wordPerm 9 (toBraid betaFinalFold)) 2 = 2 ∧ (wordPerm 9 (toBraid betaFinalFold)) 4 = 4 ∧
      (wordPerm 9 (toBraid betaFinalFold)) 7 = 7 ∧ (wordPerm 9 (toBraid betaFinalFold)) 8 = 8 ∧
      (wordPerm 9 (toBraid betaFinalFold)) 3 ≠ 3 := by
  decide

/-- From the split vacuum `1₆` the decay appends exactly the six lepton folds. -/
theorem decay_from_split_vacuum :
    betaFinalFold = (nucleonCoreFold ++ shiftFold 3 []) ++ shiftFold 3 leptonFold := by decide

/-! ## §4 Words that are not folding words -/

/-- The W-boson word `σ₀⁴`. -/
def wBosonBraid : BraidW := List.replicate 4 ⟨0, true⟩

/-- The electron word `σ₀σ₁σ₀`. -/
def electronBraid : BraidW := [⟨0, true⟩, ⟨1, true⟩, ⟨0, true⟩]

theorem wBoson_not_fold (fw : FoldingWord) (h : Alternating fw) : toBraid fw ≠ wBosonBraid :=
  not_toBraid_of_second_positive fw h _ ⟨0, true⟩ _ rfl

theorem electron_not_fold (fw : FoldingWord) (h : Alternating fw) :
    toBraid fw ≠ electronBraid :=
  not_toBraid_of_second_positive fw h _ ⟨1, true⟩ _ rfl

/-! ## §5 The missing rule, as a conjecture class -/

/-- **C-FW1 (slot shift; chosen dictionary, primary conjecture).** `Traced fw` is the statement
that some rotation-glued q-tetrahedron fold chain traces `fw`. The class asks: the single-strip
rule-Q words of even length are traced; a traced chain of even length can continue with the
two-fold unit restarted at any slot `i`; and every traced word obeys the proved orientation law.
Nothing in the corpus says where the next q-tetrahedron attaches when the unit moves to another
slot, so this is an assumption. It is consistent with the orientation law
(`alternating_foldSlotShift` is an instance for `Traced = Alternating`), which says only that
the assumption does not contradict what is proved. -/
class FoldSlotShift (Traced : FoldingWord → Prop) : Prop where
  single_strip : ∀ m : ℕ, Traced (ruleQFold (2 * m))
  shift_vertex : ∀ (fw : FoldingWord) (i : ℕ), Traced fw → Even fw.length →
    Traced (fw ++ vertexFold i)
  faithful : ∀ fw : FoldingWord, Traced fw → Alternating fw

theorem ruleQFold_zero : ruleQFold 0 = [] := rfl

/-- Under C-FW1 every γγ word is traced by a fold chain. -/
theorem traced_vertexChain (Traced : FoldingWord → Prop) [FoldSlotShift Traced] (l : List ℕ) :
    Traced (vertexChain l) := by
  induction l using List.reverseRecOn with
  | nil =>
    have h0 : vertexChain [] = ruleQFold (2 * 0) := rfl
    rw [h0]; exact FoldSlotShift.single_strip (Traced := Traced) 0
  | append_singleton l i ih =>
    rw [vertexChain_append]
    exact FoldSlotShift.shift_vertex _ i ih ⟨l.length, by rw [vertexChain_length]; ring⟩

/-- Under C-FW1 the lepton word and the 9-strand final word are traced by fold chains. -/
theorem betaFinalFold_traced (Traced : FoldingWord → Prop) [FoldSlotShift Traced] :
    Traced leptonFold ∧ Traced betaFinalFold :=
  ⟨traced_vertexChain Traced _, traced_vertexChain Traced _⟩

theorem ruleQFold_alternating (m : ℕ) : Alternating (ruleQFold (2 * m)) := by
  unfold Alternating
  rw [ruleQFold_readout, show (ruleQFold (2 * m)).length = 2 * m by simp [ruleQFold]]

/-- C-FW1 is consistent with the orientation law. -/
instance alternating_foldSlotShift : FoldSlotShift Alternating where
  single_strip := ruleQFold_alternating
  shift_vertex := fun fw i h he => alternating_append_vertex fw i h he
  faithful := fun _ h => h

end QOU.BraidsAndKnots.BetaDecayFoldingWord
