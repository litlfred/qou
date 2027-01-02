import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:gs-spectral-decomposition-existence",
  title:
    "Spectral decomposition of the mass into descended trace and residue sum",
  // This ref is CORRECT and was left unchanged (bean qou-ref10).
  //
  // It was listed as "absent from the whole corpus" because the corpus-wide
  // declaration grep enumerates top-level declaration keywords only.
  // `spectral_decomposition` is a FIELD of `class GBResidueSpectralSum` in
  // namespace `QOU.BraidKnot` — so the projection's fully-qualified name is
  // exactly `QOU.BraidKnot.GBResidueSpectralSum.spectral_decomposition`, and
  // the ref also resolves by module path to
  // `lean/QOU/BraidKnot/GBResidueSpectralSum.lean`. Nothing to fix.
  lean: {
    ref: "qou:QOU.BraidKnot.GBResidueSpectralSum.spectral_decomposition",
    validation: "not_checked",
  },
  uses: [
    "prop:no-nonzero-habiro-dilogarithm",
    "meqou-foundations:prop:block-energy-graded-markov-trace",
    "meqou-foundations:prop:graded-trace-additive-cutoff",
  ],
  tags: [
    "gs-filtration",
    "spectral-sequence",
    "mass",
    "spectral-decomposition",
    "noncomputable-opaque",
    "audit-flag-13a",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The graded trace and the confinement level are now the block-term ones; the cutoff of the residue sum is proved (prop:graded-trace-residue-vanishing). The decomposition itself stays a conjecture (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb)." },
    { kind: "status", date: "2026-12-15", body: "Residue at a root of unity defined as Habiro evaluation, with membership in the Habiro ring as the stated hypothesis; reality claimed only for bar-invariant elements. Owner card tap 17:28:04Z 2026-12-15, option \"Habiro evaluation\" (thread \"Define and report the T3 braid conjectures\", issue #14939). Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-7yj0`): `2026-09-04-item5-carriers-inhabitability.lean` inhabits unparameterised `GBResidueSpectralSum` at `levelBound = 0`, `mass = 0`.",
      see: "docs/audits/2026-09-04-item5-carriers-inhabitability.lean",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Conjectural status.** A Lean proof requires formalized definitions for the graded trace and residues, ..." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Lean encoding.** Encoded as the class-field axiom `spectral_decomposition` on `GBResidueSpectralSum`. Instances supply this identity." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/BraidKnot/GBResidueSpectralSum.lean` is a " +
        "spectral sum of **residues of the quantum dilogarithm at roots of " +
        "unity**: its `RootOfUnity.value : ℝ` is documented in the file as " +
        "*\"real part; full Mathlib version uses `Complex`\"*, and " +
        "`descended`/`residue`/`mass` are the MeV-valued categorical mass and " +
        "its cyclotomic corrections. Generalising a root-of-unity value or a " +
        "mass to an arbitrary ordered field would discard the meaning that " +
        "makes the sum a mass, so the block sits on the archimedean side of " +
        "the §7c wall by construction.",
    },
  ],
});
