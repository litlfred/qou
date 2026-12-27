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

/-- A **hadron**: a common base point on `S²` (spherical coordinates
    `θ, φ`) together with its constituent knot types (valence quarks
    in the knot picture), of which there must be at least two. -/
-- Ref: [leitner2026] §3, Definition: Hadron
structure Hadron where
  /-- Spherical coordinate `θ` of the common base point. -/
  theta : Archimedean.R_q
  /-- Spherical coordinate `φ` of the common base point. -/
  phi : Archimedean.R_q
  /-- The constituent knot types. -/
  constituents : List KnotTheory.BraidWord
  /-- A hadron must have at least 2 constituents. -/
  -- Ref: [leitner2026] §3, Definition: Hadron
  constituents_nonempty : constituents.length ≥ 2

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
