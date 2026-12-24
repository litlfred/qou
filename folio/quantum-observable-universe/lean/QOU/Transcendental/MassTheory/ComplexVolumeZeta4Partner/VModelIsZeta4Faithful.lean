import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner.VModelEqFaithfulSum

/-!
# `ComplexVolumeZeta4Partner`, step 11 of 13: `vModel_isZeta4Faithful`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 vModel_isZeta4Faithful
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner
open Complex

/-! ## The ζ₄-faithfulness constraint as a §3b conjecture class (bean 5nx8)

The 5nx8 deliverable: turn the "any candidate single-`𝔙` assembly must be
ζ₄-faithful" **constraint** (identified above from `vModel_orbit_sum_zero` +
`vModel_sign_isotype_zero`) into a formal, falsifiable object — a predicate on
candidate assemblies plus the §3b conjecture class carrying the open
single-`𝔙` assembly as a ζ₄-faithful fibre object.

* `IsZeta4Faithful A` — the predicate: the ζ₄-orbit sum (trivial isotype) and
  alternating orbit sum (sign isotype) of `A` both vanish, i.e. `A` is
  supported entirely on the two faithful `±i` characters. This is the exact
  falsifiable constraint: a candidate assembly with a nonzero orbit sum or
  sign isotype is refuted.
* `vModel_isZeta4Faithful` — the proved `cosh + i·sinh` model satisfies it
  (non-vacuity: the constraint is realisable, so the conjecture asks something
  possible; what is open is whether the *physical* assembly is such an object).
* `IsZeta4Faithful.zeta4_sq` — a **derived, sorry-free** structural consequence:
  faithfulness alone forces `ζ₄² = −1` on the assembly. This is the class's
  non-degenerate content (§3b-tax): the conjectural field has a genuine
  provable consequence, not a bare marker.
-/

/-- The `ζ₄ = i` rotation of the fibre argument, `z ↦ z + iπ/2` (reducible, so
    it is definitionally the inline form used by the proved orbit/sign lemmas
    above). Names the term the ζ₄-faithfulness constraints iterate. -/
noncomputable abbrev zeta4Rot (z : ℂ) : ℂ := z + (↑(Real.pi / 2) : ℂ) * Complex.I

/-- **ζ₄-faithfulness predicate.** A candidate assembly `A : ℂ → ℂ` is
    ζ₄-faithful iff both non-faithful `ℤ₄` isotypes vanish: the full ζ₄-orbit
    sum (trivial isotype) and the alternating orbit sum (sign isotype) are `0`,
    so `A` is supported on the two faithful `±i` characters. The falsifiable
    constraint on the open single-`𝔙` assembly. -/
def IsZeta4Faithful (A : ℂ → ℂ) : Prop :=
  (∀ z, A z + A (zeta4Rot z) + A (zeta4Rot (zeta4Rot z))
        + A (zeta4Rot (zeta4Rot (zeta4Rot z))) = 0)
  ∧ (∀ z, A z - A (zeta4Rot z) + A (zeta4Rot (zeta4Rot z))
        - A (zeta4Rot (zeta4Rot (zeta4Rot z))) = 0)

/-- **Non-vacuity: the `cosh + i·sinh` model is ζ₄-faithful.** Direct from the
    proved orbit/sign-isotype vanishing lemmas — the constraint is realisable,
    so the conjecture below asks for something possible. -/
theorem vModel_isZeta4Faithful : IsZeta4Faithful vModel :=
  ⟨vModel_orbit_sum_zero, vModel_sign_isotype_zero⟩

end QOU.Mass.ComplexVolumeZeta4Partner
