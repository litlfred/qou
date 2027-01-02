import Mathlib.Tactic
import BraidKnotOctonion.BraidClosure

set_option autoImplicit false

/-!
# `QOU.StandardModel.Particles.Words` — particles that are single braid words

The model terms of the knot–particle dictionary that are fixed by one braid word, built on the
corpus carrier `QOU.BraidKnot.BraidWord n` (crossings with a generator index and a sign) and its
closure permutation `QOU.Knot.BraidClosure.closurePerm`. No measured value enters this file.

| term | word | closure | source of the word |
|---|---|---|---|
| antiparticle | the word turned by half a turn, dual strand weights (`antiparticleDual`) | same closure on dual strands | `def:antiparticle`, owner 2026-12-29 |
| mirror picture of the antiparticle | mirror word, dual strand weights (the CP image, `antiparticleCP`), read at `q⁻¹` | mirror closure | `def:antiparticle-mass-readout` |
| crossing reversal | reverse every crossing | mirror closure, same components | the mirror, parity P; time reversal T is word reversal, braid inversion is PT, owner 2026-12-07 |
| muon | `σ₀⁴σ₁⁻¹ ∈ B₃` | `T(2,4)`, lk 2 | owner 2026-11-28 (least-crossing ladder) |
| tau lepton | `σ₀⁶σ₁⁻¹ ∈ B₃` | `T(2,6)`, lk 3 | owner 2026-11-29 (the `T(2,6)` class) |
| lepton | `e, μ, τ` or the neutrino `σ₁ ∈ B₂` | neutrino: unknot, framing +1 | the ladder plus N8, owner 2026-12-07 |
| W boson | `σ₀⁴ ∈ B₂` | `T(2,4)` | dictionary Table 2 |
| Z boson | `σ₀⁶ ∈ B₂` | `T(2,6)` | dictionary Table 2, owner 2026-12-01 |
| Higgs boson | `σ₀⁸ ∈ B₂` | `T(2,8)` | dictionary Table 2, owner 2026-11-29 |
| pion | `σ₀^{±2} ∈ B₂` | Hopf link | `def:categorical-meson`, owner 2026-12-01 |

The linking number is computed from the word (`linkingSum`, twice the linking number of a
two-component closure), so the ruled grading "linking number = generation" is a theorem here
(`chargedLepton_linking`), not a label. The muon and the tau are Markov stabilisations of the W and
Z words (`muonWord_eq_stabilise`, `tauWord_eq_stabilise`), so each pair shares a link class.

-- Ref: [kassel2008] Kassel & Turaev, Braid Groups, GTM 247, §2.2 (closure components are the
--      cycles of the braid permutation) and §2.5 (Markov stabilisation preserves the closure).
-/

namespace QOU.StandardModel.Particles

open QOU.BraidKnot QOU.Knot.BraidClosure

/-! ## Crossing reversal -/

/-- **Crossing reversal** (the mirror). Reverse every crossing and keep the letters in order: `σᵢ ↦ σᵢ⁻¹`,
`σᵢ⁻¹ ↦ σᵢ`. This sends a word to its mirror, and the mirror is parity `P` (owner ruling
2026-12-07): it is the word part of the CP image `antiparticleCP`, the mirror picture of the antiparticle, whose weight part is the
dual weight (`C`). Time reversal `T` is the reversal of the word, which leaves every Markov trace
unchanged, and braid inversion `β ↦ β⁻¹` is `PT` (owner rulings 2026-12-07;
`QOU.BraidsAndKnots.TwoTimeReversals`). Until 2026-12-05
this map was called `timeReversal`, and before that `antiparticle`. -/
def crossingReversal {n : ℕ} (w : BraidWord n) : BraidWord n := w.map flipSign

@[deprecated crossingReversal (since := "2026-12-05")]
alias timeReversal := crossingReversal

@[simp] theorem crossingReversal_nil {n : ℕ} : crossingReversal ([] : BraidWord n) = [] := rfl

@[simp] theorem crossingReversal_cons {n : ℕ} (c : BraidCrossing n) (w : BraidWord n) :
    crossingReversal (c :: w) = flipSign c :: crossingReversal w := rfl

/-- Crossing reversal is an involution. -/
theorem crossingReversal_crossingReversal {n : ℕ} (w : BraidWord n) :
    crossingReversal (crossingReversal w) = w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    simp only [crossingReversal_cons, ih]
    cases c; simp [flipSign]

/-- Crossing reversal negates the writhe. -/
theorem writhe_crossingReversal {n : ℕ} (w : BraidWord n) :
    BraidWord.writhe (crossingReversal w) = - BraidWord.writhe w := by
  induction w with
  | nil => simp
  | cons c w ih =>
    simp only [crossingReversal_cons, BraidWord.writhe_cons, ih, flipSign]
    cases c.positive <;> simp <;> ring

/-- Crossing reversal permutes the strands as the word does. -/
theorem closurePerm_crossingReversal {n : ℕ} (w : BraidWord n) :
    closurePerm (crossingReversal w) = closurePerm w := by
  induction w with
  | nil => rfl
  | cons c w ih => simp [ih]

/-- So the crossing-reversed word closes to the same number of components. -/
theorem components_crossingReversal {n : ℕ} (w : BraidWord n) :
    components (crossingReversal w) = components w := by
  simp [components, closurePerm_crossingReversal]

/-! ## Strand weights and the antiparticle -/

/-- **Strand weight.** The weight a strand of a particle word carries: the weak isospin `T₃`,
the baryon number `B` and the hypercharge `Y` (`def:antiparticle`, `up-quark-properties`,
`lepton-word-gauge-ledger`). These are labels of the model, not measured values. -/
structure StrandWeight where
  /-- Weak isospin `T₃`. -/
  t3 : ℚ
  /-- Baryon number `B`. -/
  baryon : ℚ
  /-- Weak hypercharge `Y`, normalised by `Q = T₃ + Y`. -/
  hypercharge : ℚ
  deriving DecidableEq

namespace StrandWeight

/-- The **dual weight**: every component changes sign. -/
instance : Neg StrandWeight := ⟨fun w => ⟨-w.t3, -w.baryon, -w.hypercharge⟩⟩

@[simp] theorem neg_t3 (w : StrandWeight) : (-w).t3 = -w.t3 := rfl
@[simp] theorem neg_baryon (w : StrandWeight) : (-w).baryon = -w.baryon := rfl
@[simp] theorem neg_hypercharge (w : StrandWeight) : (-w).hypercharge = -w.hypercharge := rfl

@[simp] theorem neg_neg (w : StrandWeight) : - -w = w := by
  cases w
  show StrandWeight.mk (- -_) (- -_) (- -_) = _
  simp only [_root_.neg_neg]

/-- The charge read from a weight, `Q = T₃ + Y`. -/
def charge (w : StrandWeight) : ℚ := w.t3 + w.hypercharge

/-- The dual weight has the opposite charge. -/
theorem charge_neg (w : StrandWeight) : (-w).charge = - w.charge := by
  simp [charge]; ring

/-- Dualising `T₃` alone, keeping `B` and `Y`: the narrow reading Route A rules out. -/
def flipT3Only (w : StrandWeight) : StrandWeight := ⟨-w.t3, w.baryon, w.hypercharge⟩

/-- The up-quark weight, `T₃ = 1/2`, `B = 1/3`, `Y = 1/6` (`up-quark-properties`). -/
def upQuark : StrandWeight := ⟨1/2, 1/3, 1/6⟩

/-- The down-quark weight, `T₃ = -1/2`, `B = 1/3`, `Y = 1/6`. -/
def downQuark : StrandWeight := ⟨-1/2, 1/3, 1/6⟩

/-- The electron weight, `T₃ = -1/2`, `B = 0`, `Y = -1/2` (`lepton-word-gauge-ledger`). -/
def electron : StrandWeight := ⟨-1/2, 0, -1/2⟩

theorem charge_upQuark : upQuark.charge = 2/3 := by norm_num [charge, upQuark]
theorem charge_downQuark : downQuark.charge = -1/3 := by norm_num [charge, downQuark]
theorem charge_electron : electron.charge = -1 := by norm_num [charge, electron]

/-- The whole-weight dual gives the positron charge `+1`. -/
theorem charge_neg_electron : (-electron).charge = 1 := by norm_num [charge, electron]

/-- **The narrow dual fails.** Flipping `T₃` alone makes the positron neutral and gives the
anti-up the down quark's charge (the one-marker no-go, chirality-markers 2026-12-03). -/
theorem flipT3Only_fails :
    (flipT3Only electron).charge = 0 ∧ (flipT3Only upQuark).charge = downQuark.charge := by
  norm_num [charge, flipT3Only, electron, upQuark, downQuark]

end StrandWeight

/-- A **weighted word**: a braid word whose strands carry weights. -/
structure WeightedWord (n : ℕ) where
  /-- The braid word. -/
  word : BraidWord n
  /-- The weight of each strand. -/
  weight : Fin n → StrandWeight

/-- **The Route A map** (owner card 2026-12-05, Route A: "weights flip"; superseded 2026-12-07).
It keeps the word and replaces every strand weight by its dual, `λᵢ ↦ -λᵢ`, where `λᵢ` is the whole
weight of the strand (`T₃`, `B` and `Y` together). This is the Route A form of `def:antiparticle`.
Since the owner rulings of 2026-12-07 the antiparticle is the CP image `antiparticleCP`: the mirror
word with the dual weights. This map is now only the charge-conjugation (`C`) part of it
(`antiparticleCP_eq`). -/
def antiparticle {n : ℕ} (x : WeightedWord n) : WeightedWord n :=
  ⟨x.word, fun i => -x.weight i⟩

/-- The Route A map keeps the word. (Not true of the antiparticle since 2026-12-07; see
`antiparticleCP_word`.) Until 2026-12-07 this was called `antiparticle_word`. -/
@[simp] theorem antiparticleRouteA_word {n : ℕ} (x : WeightedWord n) :
    (antiparticle x).word = x.word := rfl

@[deprecated antiparticleRouteA_word (since := "2026-12-07")]
alias antiparticle_word := antiparticleRouteA_word

@[simp] theorem antiparticle_weight {n : ℕ} (x : WeightedWord n) (i : Fin n) :
    (antiparticle x).weight i = -x.weight i := rfl

/-- Taking the Route A map twice gives the particle back. -/
theorem antiparticle_antiparticle {n : ℕ} (x : WeightedWord n) :
    antiparticle (antiparticle x) = x := by
  cases x; simp [antiparticle]

/-- The Route A map keeps the writhe and the closure: every function of the word agrees on a
word and its Route A image. This is false of the antiparticle since 2026-12-07, whose writhe is
negated (`writhe_antiparticleCP`). Until 2026-12-07 this was called `writhe_antiparticle`. -/
theorem writhe_antiparticleRouteA {n : ℕ} (x : WeightedWord n) :
    BraidWord.writhe (antiparticle x).word = BraidWord.writhe x.word := rfl

@[deprecated writhe_antiparticleRouteA (since := "2026-12-07")]
alias writhe_antiparticle := writhe_antiparticleRouteA

/-- The Route A map keeps the number of closure components. Until 2026-12-07 this was called
`components_antiparticle`; for the antiparticle see `components_antiparticleCP`. -/
theorem components_antiparticleRouteA {n : ℕ} (x : WeightedWord n) :
    components (antiparticle x).word = components x.word := rfl

@[deprecated components_antiparticleRouteA (since := "2026-12-07")]
alias components_antiparticle := components_antiparticleRouteA

/-- The total charge of a weighted word, the sum of its strand charges. -/
def WeightedWord.charge {n : ℕ} (x : WeightedWord n) : ℚ :=
  ∑ i, (x.weight i).charge

/-- The Route A map gives the opposite total charge. -/
theorem charge_antiparticle {n : ℕ} (x : WeightedWord n) :
    (antiparticle x).charge = - x.charge := by
  simp [WeightedWord.charge, StrandWeight.charge_neg, Finset.sum_neg_distrib]

/-- The Route A map commutes with crossing reversal of the word. -/
theorem antiparticle_crossingReversal {n : ℕ} (x : WeightedWord n) :
    antiparticle ⟨crossingReversal x.word, x.weight⟩ = ⟨crossingReversal x.word, (antiparticle x).weight⟩ :=
  rfl

/-! ## The antiparticle as the dual process (owner card 2026-12-29) -/

/-- The strand position `i` counted from the other side: the generator `σᵢ` becomes `σ_{n-2-i}`,
with the same sign. -/
def flipGen {n : ℕ} (c : BraidCrossing n) : BraidCrossing n := { c with gen := Fin.rev c.gen }

/-- The word turned by half a turn: the letters in the opposite order, the strands counted from the
other side, every crossing with its sign. -/
def halfTurn {n : ℕ} (w : BraidWord n) : BraidWord n := (w.map flipGen).reverse

/-- **Antiparticle** (`def:antiparticle`; owner card 2026-12-29). The antiparticle is the dual
process of axiom W0: the word turned by half a turn, on dual strands, so each weight is replaced by
its dual and the strands are counted from the other side. It has its particle's mass at the same
`q` (`QOU.StandardModel.AntiparticleDual.massDual_eq`). -/
def antiparticleDual {n : ℕ} (x : WeightedWord n) : WeightedWord n :=
  ⟨halfTurn x.word, fun i => -x.weight (Fin.rev i)⟩

theorem halfTurn_halfTurn {n : ℕ} (w : BraidWord n) : halfTurn (halfTurn w) = w := by
  simp [halfTurn, List.map_reverse, Function.comp_def, flipGen]

/-- Taking the antiparticle twice gives the particle back. -/
theorem antiparticleDual_antiparticleDual {n : ℕ} (x : WeightedWord n) :
    antiparticleDual (antiparticleDual x) = x := by
  cases x
  simp only [antiparticleDual, halfTurn_halfTurn, Fin.rev_rev, StrandWeight.neg_neg]

/-- The antiparticle keeps the writhe: every crossing keeps its sign. -/
theorem writhe_antiparticleDual {n : ℕ} (x : WeightedWord n) :
    BraidWord.writhe (antiparticleDual x).word = BraidWord.writhe x.word := by
  have h : ∀ w : BraidWord n, BraidWord.writhe w =
      (List.map (fun c => if c.positive then (1 : ℤ) else -1) w).sum := by
    intro w
    induction w with
    | nil => simp
    | cons c w ih => rw [BraidWord.writhe_cons, ih, List.map_cons, List.sum_cons]
  rw [h, h]
  simp only [antiparticleDual, halfTurn, List.map_reverse, List.sum_reverse, List.map_map]
  rfl

/-- The antiparticle has the opposite total charge. -/
theorem charge_antiparticleDual {n : ℕ} (x : WeightedWord n) :
    (antiparticleDual x).charge = - x.charge := by
  simp only [WeightedWord.charge, antiparticleDual, StrandWeight.charge_neg, Finset.sum_neg_distrib]
  rw [Equiv.sum_comp Fin.revPerm (fun i => (x.weight i).charge) |>.symm]
  rfl

/-! ## The mirror picture of the antiparticle: the CP image (owner rulings 2026-12-07) -/

/-- **The CP image**, the mirror picture of the antiparticle. From the owner rulings of 2026-12-07
until the owner card of 2026-12-29 this was the definition of the antiparticle; the antiparticle is
now `antiparticleDual`, and this picture of it is read at `q⁻¹`. It is
 the mirror word `crossingReversal x.word` (parity `P`) with every strand
weight replaced by its dual, `λᵢ ↦ -λᵢ` (charge conjugation `C`), where `λᵢ` is the whole weight of
the strand. On the mass it acts as `q ↦ q⁻¹`
(`QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar`), so read at `q⁻¹` it has the mass of
the antiparticle (`QOU.StandardModel.AntiparticleDual.massDual_eq_mirror_at_inverse`). -/
def antiparticleCP {n : ℕ} (x : WeightedWord n) : WeightedWord n :=
  ⟨crossingReversal x.word, fun i => -x.weight i⟩

/-- The CP image has the mirror word. -/
@[simp] theorem antiparticleCP_word {n : ℕ} (x : WeightedWord n) :
    (antiparticleCP x).word = crossingReversal x.word := rfl

@[simp] theorem antiparticleCP_weight {n : ℕ} (x : WeightedWord n) (i : Fin n) :
    (antiparticleCP x).weight i = -x.weight i := rfl

/-- The CP image is the Route A map (`C`) applied to the mirror word (`P`). -/
theorem antiparticleCP_eq {n : ℕ} (x : WeightedWord n) :
    antiparticleCP x = antiparticle ⟨crossingReversal x.word, x.weight⟩ := rfl

/-- The CP image is an involution. -/
theorem antiparticleCP_antiparticleCP {n : ℕ} (x : WeightedWord n) :
    antiparticleCP (antiparticleCP x) = x := by
  cases x
  simp only [antiparticleCP, crossingReversal_crossingReversal, StrandWeight.neg_neg]

/-- The CP image has the negated writhe: the mirror negates the framing. The antiparticle itself
keeps the writhe (`writhe_antiparticleDual`). -/
theorem writhe_antiparticleCP {n : ℕ} (x : WeightedWord n) :
    BraidWord.writhe (antiparticleCP x).word = - BraidWord.writhe x.word :=
  writhe_crossingReversal x.word

/-- The CP image closes to the same number of components (the mirror closure). -/
theorem components_antiparticleCP {n : ℕ} (x : WeightedWord n) :
    components (antiparticleCP x).word = components x.word :=
  components_crossingReversal x.word

/-- The CP image has the opposite total charge. -/
theorem charge_antiparticleCP {n : ℕ} (x : WeightedWord n) :
    (antiparticleCP x).charge = - x.charge := by
  simp [WeightedWord.charge, StrandWeight.charge_neg, Finset.sum_neg_distrib]

/-! ## Linking -/

/-- Reading one crossing: the arrangement (position ↦ strand) after the crossing. -/
def stepArr {n : ℕ} (arr : Fin n → Fin n) (c : BraidCrossing n) : Fin n → Fin n :=
  arr ∘ Equiv.swap (loIdx c.gen) (hiIdx c.gen)

/-- The list of crossings of a word as (strand, strand, sign), strands labelled by their starting
position. -/
def crossingRecord {n : ℕ} : (Fin n → Fin n) → BraidWord n → List (Fin n × Fin n × ℤ)
  | _, [] => []
  | arr, c :: w =>
      (arr (loIdx c.gen), arr (hiIdx c.gen), if c.positive then 1 else -1)
        :: crossingRecord (stepArr arr c) w

/-- The arrangement after the whole word. -/
def finalArr {n : ℕ} : (Fin n → Fin n) → BraidWord n → (Fin n → Fin n)
  | arr, [] => arr
  | arr, c :: w => finalArr (stepArr arr c) w

/-- Two strands lie on the same component of the closure. -/
def sameComponent {n : ℕ} (w : BraidWord n) (s t : Fin n) : Bool :=
  (List.range (n + 1)).any fun k => decide ((finalArr id w)^[k] s = t)

/-- **Twice the linking number** of a two-component closure: the signed count of the crossings
whose two strands lie on different components. -/
def linkingSum {n : ℕ} (w : BraidWord n) : ℤ :=
  ((crossingRecord id w).filter fun r => !sameComponent w r.1 r.2.1).foldr
    (fun r acc => r.2.2 + acc) 0

/-! ## Words -/

/-- `σ₀^k` on two strands with all crossings of one sign. -/
def torusWord2 (k : ℕ) (pos : Bool) : BraidWord 2 := List.replicate k ⟨0, pos⟩

/-- **Markov stabilisation** `B₂ → B₃`, `β ↦ β σ₁⁻¹`. -/
def stabilise (w : BraidWord 2) : BraidWord 3 :=
  w.map (fun c => (⟨⟨c.gen.val, by have := c.gen.isLt; omega⟩, c.positive⟩ : BraidCrossing 3))
    ++ [⟨1, false⟩]

/-- The electron word `σ₀σ₁σ₀ ∈ B₃` (owner ruling 2026-11-21; closure the Hopf link). -/
def electronWord : BraidWord 3 := [⟨0, true⟩, ⟨1, true⟩, ⟨0, true⟩]

/-- **Muon.** The word `σ₀⁴σ₁⁻¹ ∈ B₃` (owner ruling 2026-11-28), whose closure is `T(2,4)`. -/
def muonWord : BraidWord 3 :=
  [⟨0, true⟩, ⟨0, true⟩, ⟨0, true⟩, ⟨0, true⟩, ⟨1, false⟩]

/-- **Tau lepton.** The word `σ₀⁶σ₁⁻¹ ∈ B₃`, the representative of the ruled `T(2,6)` link class
(owner ruling 2026-11-29; `σ₀⁵σ₁σ₀` is the other representative of the same class). -/
def tauWord : BraidWord 3 :=
  [⟨0, true⟩, ⟨0, true⟩, ⟨0, true⟩, ⟨0, true⟩, ⟨0, true⟩, ⟨0, true⟩, ⟨1, false⟩]

/-- **W boson** `W⁺`: the word `σ₀⁴ ∈ B₂`, closure `T(2,4)`; `W⁻` is its antiparticle, with mirror picture
`σ₀⁻⁴` with dual weights (`antiparticleCP`). -/
def wBosonWord : BraidWord 2 := torusWord2 4 true

/-- **Z boson**: the word `σ₀⁶ ∈ B₂`, closure `T(2,6)`. -/
def zBosonWord : BraidWord 2 := torusWord2 6 true

/-- **Higgs carrier** (`def:higgs-boson`): the word `H = σ₀⁸ ∈ B₂`, closure `T(2,8)`. The word
carries the Higgs doublet; the Higgs boson `h` is its bar-even part `A₊` (owner card 2026-12-26,
"Restate both definitions"). The Higgs mass mechanism `𝔎_H` is the figure-eight knot `4₁`, a
different object. -/
def higgsBosonWord : BraidWord 2 := torusWord2 8 true

/-- **Pion** `π⁺`: the meson word `σ₀² ∈ B₂` (`def:categorical-meson`); `π⁻` is its antiparticle,
with mirror picture `σ₀⁻²` with dual weights (`antiparticleCP`). -/
def pionPlusWord : BraidWord 2 := torusWord2 2 true

/-- The mirror pion word `σ₀⁻²`. Until 2026-12-05 this was called `pionMinusWord`. Under the CP
image (owner rulings 2026-12-07) it is again the word of `π⁻`, which carries the dual weights; the
name records the Route A reading (2026-12-05), when `π⁻` was `σ₀²` with dual weights. -/
def pionTimeReversedWord : BraidWord 2 := crossingReversal pionPlusWord

/-- The mirror electron word `σ₀⁻¹σ₁⁻¹σ₀⁻¹`. Under the CP image (owner rulings 2026-12-07) it is
the positron's word, which carries the dual weights. The name records the Route A reading
(2026-12-05), when the positron was `electronWord` with dual weights. -/
def electronTimeReversedWord : BraidWord 3 := crossingReversal electronWord

/-- The mirror electron word is a different word from the electron: its writhe is `-3`. -/
theorem writhe_electronTimeReversedWord : BraidWord.writhe electronTimeReversedWord = -3 := by
  decide

/-- The three charged-lepton words, indexed by generation `0, 1, 2`. -/
def chargedLeptonWord : Fin 3 → BraidWord 3
  | 0 => electronWord
  | 1 => muonWord
  | 2 => tauWord

/-- **Lepton.** A lepton is a charged lepton of generation `g` (word `chargedLeptonWord g`), or the
neutrino: the closure of `σ₁ ∈ B₂`, the unknot with framing `+1` (named choice N8, owner ruling
2026-12-07). `B₂` has one generator, which `BraidWord 2` indexes as `0`; the paper's N8 names it
`σ₁`. Until 2026-12-07 the neutrino was the empty word on one strand. The neutrino carries no generation: its
flavour is open (owner ruling 2026-11-29, option F). Antileptons are their antiparticles, drawn as the mirror
words with dual weights (`antiparticleCP`). -/
inductive Lepton
  | charged (g : Fin 3)
  | neutrino
  deriving DecidableEq

/-- The strand count of a lepton word. The neutrino itself counts as one strand
(`FixedStrandQILP.leptonCount`); its word here is a two-strand diagram of the same framed unknot. -/
def Lepton.strands : Lepton → ℕ
  | .charged _ => 3
  | .neutrino => 2

/-- The braid word of a lepton. -/
def Lepton.word : (l : Lepton) → BraidWord l.strands
  | .charged g => chargedLeptonWord g
  | .neutrino => torusWord2 1 true

/-- The word `σ₀⁻¹σ₁⁻¹σ₀⁻¹` of the positron's mirror picture: the CP image of the electron, its mirror word with dual
weights (owner rulings 2026-12-07). The same word as `electronTimeReversedWord`, under the name the
blocks cite. -/
def positronWord : BraidWord 3 := electronTimeReversedWord

/-- The neutrino's word `σ₀ ∈ B₂` (the paper's `σ₁`, named choice N8): its closure is the unknot
with framing `+1`. The same word as `Lepton.neutrino.word`. -/
def neutrinoWord : BraidWord 2 := torusWord2 1 true

/-- The antineutrino's word `σ₀⁻¹ ∈ B₂`: the mirror of the neutrino's, the unknot with framing
`−1`. -/
def antineutrinoWord : BraidWord 2 := crossingReversal neutrinoWord

/-- The word `𝔎_H = σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃` of the Higgs mass mechanism (`def:higgs-field`), whose
closure is the figure-eight knot `4₁` (owner card 2026-12-14, "Add all, statuses as ruled"; renamed
from "Higgs field" by owner card 2026-12-26, "Restate both definitions"). Its identification with
the Higgs mass mechanism is open; this declaration fixes the word only. -/
def higgsFieldWord : BraidWord 3 := [⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩]

/-! ## What the words are -/

theorem pionTimeReversedWord_eq : pionTimeReversedWord = torusWord2 2 false := rfl

/-- The muon is the stabilisation of the W word: they share the link class `T(2,4)`. -/
theorem muonWord_eq_stabilise : muonWord = stabilise wBosonWord := rfl

/-- The tau is the stabilisation of the Z word: they share the link class `T(2,6)`. -/
theorem tauWord_eq_stabilise : tauWord = stabilise zBosonWord := rfl

theorem writhe_muonWord : BraidWord.writhe muonWord = 3 := by decide
theorem writhe_tauWord : BraidWord.writhe tauWord = 5 := by decide
theorem writhe_electronWord : BraidWord.writhe electronWord = 3 := by decide
theorem writhe_wBosonWord : BraidWord.writhe wBosonWord = 4 := by decide
theorem writhe_zBosonWord : BraidWord.writhe zBosonWord = 6 := by decide
theorem writhe_higgsBosonWord : BraidWord.writhe higgsBosonWord = 8 := by decide
theorem writhe_positronWord : BraidWord.writhe positronWord = -3 := by decide
theorem writhe_neutrinoWord : BraidWord.writhe neutrinoWord = 1 := by decide
theorem writhe_antineutrinoWord : BraidWord.writhe antineutrinoWord = -1 := by decide
/-- The mass-mechanism word is balanced: writhe `0`, as for the amphichiral `4₁`. -/
theorem writhe_higgsFieldWord : BraidWord.writhe higgsFieldWord = 0 := by decide
theorem neutrinoWord_eq_lepton : neutrinoWord = Lepton.neutrino.word := rfl
theorem antineutrinoWord_eq : antineutrinoWord = torusWord2 1 false := rfl
theorem writhe_pionTimeReversedWord : BraidWord.writhe pionTimeReversedWord = -2 := by decide

/-- **Linking number = generation.** Twice the linking number of the generation-`g` charged lepton
closure is `2(g+1)`: the electron, muon and tau close with linking numbers 1, 2, 3. -/
theorem chargedLepton_linking (g : Fin 3) :
    linkingSum (chargedLeptonWord g) = 2 * ((g : ℤ) + 1) := by
  fin_cases g <;> decide

/-- The W, Z and Higgs-boson closures have linking numbers 2, 3 and 4; the pion's is 1. -/
theorem boson_linking :
    linkingSum wBosonWord = 4 ∧ linkingSum zBosonWord = 6 ∧ linkingSum higgsBosonWord = 8 ∧
      linkingSum pionPlusWord = 2 := by
  decide

/-- Crossing reversal reverses the linking number (checked on the pion and the muon). -/
theorem linking_crossingReversal_examples :
    linkingSum pionTimeReversedWord = -2 ∧ linkingSum (crossingReversal muonWord) = -4 := by
  decide

/-! ## Components -/

private theorem components_three_of_swap (w : BraidWord 3) (a b : Fin 3) (hab : a ≠ b)
    (h : closurePerm w = Equiv.swap a b) : components w = 2 := by
  have hc : (Equiv.swap a b).cycleType = {(Equiv.swap a b).support.card} :=
    (Equiv.Perm.isCycle_swap hab).cycleType
  simp [components, h, hc, Equiv.Perm.card_support_swap hab]

private theorem components_two_of_one (w : BraidWord 2) (h : closurePerm w = 1) :
    components w = 2 := by
  simp [components, h]

/-- Every charged-lepton closure has two components. -/
theorem components_chargedLepton (g : Fin 3) : components (chargedLeptonWord g) = 2 := by
  fin_cases g
  · exact components_three_of_swap _ 0 2 (by decide) (by decide)
  · exact components_three_of_swap _ 1 2 (by decide) (by decide)
  · exact components_three_of_swap _ 1 2 (by decide) (by decide)

/-- The W, Z, Higgs-boson and pion closures have two components. -/
theorem components_bosons :
    components wBosonWord = 2 ∧ components zBosonWord = 2 ∧
      components higgsBosonWord = 2 ∧ components pionPlusWord = 2 :=
  ⟨components_two_of_one _ (by decide), components_two_of_one _ (by decide),
    components_two_of_one _ (by decide), components_two_of_one _ (by decide)⟩

/-- The neutrino closes to one component (the unknot). -/
theorem components_neutrino : components Lepton.neutrino.word = 1 :=
  components_two_one_crossing _

/-- The neutrino word has writhe `+1`: its closure is the unknot with framing `+1` (N8). -/
theorem writhe_neutrino : BraidWord.writhe Lepton.neutrino.word = 1 := by decide

end QOU.StandardModel.Particles
