import QOU.BraidsAndKnots.KnotTheory
import HeckeTemperleyLieb.GroundRing


/-!
# QOU.ParticleInteractions.HadronDisplay

Authoritative library home for the `Hadron` structure, previously
defined only inside the content-object display snippet
`particle-interactions/hadron.lean`.  Relocated here (2026-06-09 axiom
audit) so the companion `hadron-unique.lean` display file can `import`
the real structure and carry a genuinely type-checked uniqueness
statement.

Ground ring `R_q = ℤ[q, q⁻¹]` from `QOU.Archimedean.GroundRing`;
`BraidWord` from `QOU.KnotTheory`.

## References

- [leitner2026] §3, Definition: Hadron
- [jones1987] Hecke Algebra Representations of Braid Groups
-/

namespace QOU

/-! ## Pure braid words

A braid word is *pure* when every strand ends where it starts: following strand `j` through the
word, each letter `σ_i^{±1}` exchanges the positions `i` and `i + 1` (the sign of the crossing
does not matter for where a strand goes), and a pure word brings every position `j < n` back to
`j`. The closure of a pure word then has one component per strand, and each component, taken
alone, is the closure of a one-strand braid, an unknot. -/

namespace KnotTheory

/-- Where a strand at position `j` goes after the crossing `l = σ_i^{±1}`: the positions `i` and
`i + 1` are exchanged, every other position is fixed. -/
def BraidLetter.swapStrand (l : BraidLetter) (j : ℕ) : ℕ :=
  if j = l.index then l.index + 1 else if j = l.index + 1 then l.index else j

/-- The closure permutation of a braid word, as a map on strand positions: the position at the
bottom of the strand that starts at position `j`, the letters read left to right. -/
def BraidWord.strandEnd (β : BraidWord) (j : ℕ) : ℕ :=
  β.letters.foldl (fun k l => l.swapStrand k) j

/-- A braid word is **pure** when its closure permutation fixes every strand position
`j < β.strands`. -/
def BraidWord.IsPure (β : BraidWord) : Prop :=
  ∀ j, j < β.strands → β.strandEnd j = j

instance (β : BraidWord) : Decidable β.IsPure :=
  inferInstanceAs (Decidable (∀ j, j < β.strands → β.strandEnd j = j))

/-- Every letter of the word is a generator of `B_n`: `σ_i` with `i + 1 < n`. -/
def BraidWord.InRange (β : BraidWord) : Prop :=
  ∀ l ∈ β.letters, l.index + 1 < β.strands

instance (β : BraidWord) : Decidable β.InRange :=
  inferInstanceAs (Decidable (∀ l ∈ β.letters, l.index + 1 < β.strands))

/-- The meson word `σ_0²` (the Hopf link) is pure. -/
theorem hopfLink_isPure : hopfLink.IsPure := by decide

/-- The Borromean word `(σ_0 σ_1⁻¹)³` is pure. -/
theorem borromeanRings_isPure : borromeanRings.IsPure := by decide

/-- The electron word `σ_0 σ_1 σ_0` in `B_3`, whose closure is the Hopf link. -/
def electronBraidWord : BraidWord where
  name := "electron"
  strands := 3
  letters := [⟨0, .positive⟩, ⟨1, .positive⟩, ⟨0, .positive⟩]
  components := 2

/-- The electron word is not pure: its closure permutation exchanges the strands `0` and `2`. -/
theorem electronBraidWord_strandEnd_zero : electronBraidWord.strandEnd 0 = 2 := by decide

/-- **The electron word is not pure**, so it is not the word of a hadron. -/
theorem electronBraidWord_not_isPure : ¬ electronBraidWord.IsPure := by decide

end KnotTheory

/-- A **hadron**: a common base point on `S²` (spherical coordinates `θ, φ`) together with a
    pure braid word on at least two strands, every letter a generator of `B_n`. Its closure has
    one component per strand, each an unknot; the constituents are these unknots
    (`Hadron.constituents`). Non-splitness of the closure is not recorded here. -/
-- Ref: [leitner2026] §3, Definition: Hadron
structure Hadron where
  /-- Spherical coordinate `θ` of the common base point. -/
  theta : Archimedean.R_q
  /-- Spherical coordinate `φ` of the common base point. -/
  phi : Archimedean.R_q
  /-- The braid word of the hadron. -/
  word : KnotTheory.BraidWord
  /-- The word is pure: every strand closes onto itself. -/
  word_pure : word.IsPure
  /-- Every letter is a generator of `B_n`, `n = word.strands`. -/
  word_inRange : word.InRange
  /-- A hadron has at least 2 strands. -/
  -- Ref: [leitner2026] §3, Definition: Hadron
  strands_ge_two : 2 ≤ word.strands

/-- The constituents of a hadron: one unknot for each strand of its pure word. -/
def Hadron.constituents (h : Hadron) : List KnotTheory.BraidWord :=
  List.replicate h.word.strands KnotTheory.unknot

/-- A hadron has as many constituents as its word has strands. -/
theorem Hadron.constituents_length (h : Hadron) : h.constituents.length = h.word.strands :=
  List.length_replicate

/-- Every constituent of a hadron is the unknot. -/
theorem Hadron.constituent_eq_unknot (h : Hadron) :
    ∀ K ∈ h.constituents, K = KnotTheory.unknot :=
  fun _ hK => List.eq_of_mem_replicate hK

/-- A hadron has at least 2 constituents. -/
theorem Hadron.constituents_nonempty (h : Hadron) : h.constituents.length ≥ 2 := by
  rw [h.constituents_length]; exact h.strands_ge_two

/-- The common base point `(θ, φ)` on `S²`. -/
def basePoint (h : Hadron) : Archimedean.R_q × Archimedean.R_q :=
  (h.theta, h.phi)

/-! ## Classification and mass structure

Moved here 2026-12-27 from the content-block copy
`particles-defined/hadron.lean`, which redeclared `QOU.Hadron` with drifted
text (owner card 2026-12-27, one definition per name). Its local
`LocalizedKnot` and `Hadron.fromLocalizedKnots` were not moved: `LocalizedKnot`
is owned by the `localized-knot` block, and a second copy here would recreate
the duplicate. They are in the Recycle Bin with the rest of that file. -/

/-- A baryon is a hadron with exactly 3 constituents. -/
def Hadron.isBaryon (h : Hadron) : Prop := h.constituents.length = 3

/-- A meson is a hadron with exactly 2 constituents. -/
def Hadron.isMeson (h : Hadron) : Prop := h.constituents.length = 2

/-- Every hadron is either a meson, a baryon, or exotic (≥ 4 constituents). -/
-- Ref: [leitner2026] §3, Remark: Hadron classification
theorem Hadron.meson_or_baryon_or_exotic (h : Hadron) :
    h.isMeson ∨ h.isBaryon ∨ h.constituents.length ≥ 4 := by
  unfold Hadron.isMeson Hadron.isBaryon
  have h2 := h.constituents_nonempty
  omega

/-- Number of constituents (valence quarks). -/
def Hadron.valence (h : Hadron) : ℕ :=
  h.constituents.length

/-- Total crossing number of all constituent knots. -/
def Hadron.totalCrossings (h : Hadron) : ℕ :=
  h.constituents.foldl (fun acc k => acc + k.crossingCount) 0

/-- Binding structure: the Hopf link and its Skein polynomial contribution. -/
-- Ref: [leitner2026] §3, Definition: Hadron mass
structure HadronBinding where
  /-- The q-deformation parameter (formal indeterminate of `R_q`). -/
  q : Archimedean.R_q
  /-- The binding link (Hopf link braid word). -/
  bindingLink : KnotTheory.BraidWord
  /-- The Skein polynomial evaluation `Q(q) · M(L_Hopf)`, as an archimedean
      mass value in `ℝ` (post-wall numerical evaluation). -/
  bindingMass : ℝ

/-- Mass of a single constituent knot, given by its hyperbolic volume. -/
noncomputable def constituentMass (_k : KnotTheory.BraidWord)
    (vol : KnotTheory.HyperbolicVolume) : ℝ :=
  vol.value

/-- The total mass of a hadron given a binding structure and constituent
    volumes: `m_H = bindingMass + Σᵢ vol(Kᵢ)`. -/
-- Ref: [leitner2026] §3, Proposition: Terminal resolution
noncomputable def Hadron.mass (_h : Hadron) (binding : HadronBinding)
    (volumes : List KnotTheory.HyperbolicVolume) : ℝ :=
  binding.bindingMass + volumes.foldl (fun acc v => acc + v.value) 0

/-- A baryon has at least 2 constituents (follows from the hadron constraint). -/
theorem Hadron.baryon_ge_two (h : Hadron) (hb : h.isBaryon) :
    h.constituents.length ≥ 2 := by
  unfold Hadron.isBaryon at hb; omega

/-- A meson has exactly the minimum number of constituents. -/
theorem Hadron.meson_is_minimal (h : Hadron) (hm : h.isMeson) :
    h.valence = 2 := hm

end QOU
