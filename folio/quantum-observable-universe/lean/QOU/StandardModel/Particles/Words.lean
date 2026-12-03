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
| antiparticle | reverse every crossing | same components | `def:positron-knot`, owner 2026-12-03 |
| muon | `σ₀⁴σ₁⁻¹ ∈ B₃` | `T(2,4)`, lk 2 | owner 2026-11-28 (least-crossing ladder) |
| tau lepton | `σ₀⁶σ₁⁻¹ ∈ B₃` | `T(2,6)`, lk 3 | owner 2026-11-29 (the `T(2,6)` class) |
| lepton | `e, μ, τ` or the neutrino | | the ladder plus the unknot |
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

/-! ## Antiparticle -/

/-- **Antiparticle.** The antiparticle of a particle word reverses every crossing and keeps the
letters in order: `σᵢ ↦ σᵢ⁻¹`, `σᵢ⁻¹ ↦ σᵢ` (`def:positron-knot`; owner ruling 2026-12-03,
crossing orientation marks particle against antiparticle). -/
def antiparticle {n : ℕ} (w : BraidWord n) : BraidWord n := w.map flipSign

@[simp] theorem antiparticle_nil {n : ℕ} : antiparticle ([] : BraidWord n) = [] := rfl

@[simp] theorem antiparticle_cons {n : ℕ} (c : BraidCrossing n) (w : BraidWord n) :
    antiparticle (c :: w) = flipSign c :: antiparticle w := rfl

/-- Taking the antiparticle twice gives the particle back. -/
theorem antiparticle_antiparticle {n : ℕ} (w : BraidWord n) :
    antiparticle (antiparticle w) = w := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    simp only [antiparticle_cons, ih]
    cases c; simp [flipSign]

/-- The antiparticle has the opposite writhe. -/
theorem writhe_antiparticle {n : ℕ} (w : BraidWord n) :
    BraidWord.writhe (antiparticle w) = - BraidWord.writhe w := by
  induction w with
  | nil => simp
  | cons c w ih =>
    simp only [antiparticle_cons, BraidWord.writhe_cons, ih, flipSign]
    cases c.positive <;> simp <;> ring

/-- The antiparticle permutes the strands as the particle does. -/
theorem closurePerm_antiparticle {n : ℕ} (w : BraidWord n) :
    closurePerm (antiparticle w) = closurePerm w := by
  induction w with
  | nil => rfl
  | cons c w ih => simp [ih]

/-- So the antiparticle closes to the same number of components. -/
theorem components_antiparticle {n : ℕ} (w : BraidWord n) :
    components (antiparticle w) = components w := by
  simp [components, closurePerm_antiparticle]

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

/-- **W boson** `W⁺`: the word `σ₀⁴ ∈ B₂`, closure `T(2,4)`; `W⁻` is its antiparticle. -/
def wBosonWord : BraidWord 2 := torusWord2 4 true

/-- **Z boson**: the word `σ₀⁶ ∈ B₂`, closure `T(2,6)`. -/
def zBosonWord : BraidWord 2 := torusWord2 6 true

/-- **Higgs boson**: the word `σ₀⁸ ∈ B₂`, closure `T(2,8)`. (The Higgs *field* is the
figure-eight knot `4₁`, a different object.) -/
def higgsBosonWord : BraidWord 2 := torusWord2 8 true

/-- **Pion** `π⁺`: the meson word `σ₀² ∈ B₂` (`def:categorical-meson`); `π⁻` is its antiparticle. -/
def pionPlusWord : BraidWord 2 := torusWord2 2 true

/-- `π⁻ = σ₀⁻²`. -/
def pionMinusWord : BraidWord 2 := antiparticle pionPlusWord

/-- The three charged-lepton words, indexed by generation `0, 1, 2`. -/
def chargedLeptonWord : Fin 3 → BraidWord 3
  | 0 => electronWord
  | 1 => muonWord
  | 2 => tauWord

/-- **Lepton.** A lepton is a charged lepton of generation `g` (word `chargedLeptonWord g`), or the
neutrino (the unknot, the empty word on one strand). The neutrino carries no generation: its
flavour is open (owner ruling 2026-11-29, option F). Antileptons are their antiparticles. -/
inductive Lepton
  | charged (g : Fin 3)
  | neutrino
  deriving DecidableEq

/-- The strand count of a lepton word. -/
def Lepton.strands : Lepton → ℕ
  | .charged _ => 3
  | .neutrino => 1

/-- The braid word of a lepton. -/
def Lepton.word : (l : Lepton) → BraidWord l.strands
  | .charged g => chargedLeptonWord g
  | .neutrino => []

/-! ## What the words are -/

theorem pionMinusWord_eq : pionMinusWord = torusWord2 2 false := rfl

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
theorem writhe_pionMinusWord : BraidWord.writhe pionMinusWord = -2 := by decide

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

/-- The antiparticle reverses the linking number (checked on the pion and the muon). -/
theorem linking_antiparticle_examples :
    linkingSum pionMinusWord = -2 ∧ linkingSum (antiparticle muonWord) = -4 := by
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
theorem components_neutrino : components Lepton.neutrino.word = 1 := by
  simp [Lepton.word, Lepton.strands]

end QOU.StandardModel.Particles
