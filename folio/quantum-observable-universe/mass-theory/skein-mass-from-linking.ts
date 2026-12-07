import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:skein-mass-from-linking",
  lean: { ref: "qou:BraidKnotOctonion.skein_mass_from_linking",
    validation: "not_checked",
  },
  title: "Mass functional on a Skein resolution: linking-energy plus constituent volume",
  tags: ["skein-resolution", "binding-energy", "torus-knot", "hopf-link"],
  uses: ["def:hadron"],
  proofs: ["prf:skein-mass-from-linking"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement restated (owner-approved) to name its hypotheses (T) termination in Hopf pairs and constituents, (L) linearity of $\\mathfrak{m}$ along the terminal resolution, (V) $\\mathfrak{m}(K_i) = \\mathrm{Vol}(K_i)/\\hbar_q^2$. The Lean skein_mass_from_linking packages the decomposition as a Prop and does not name (T), (L), (V) separately." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration skein_mass_from_linking is a definition of the decomposition as a proposition, from which only the torus-knot specialisation is derived; the evaluation of $\\mathfrak{m}$ on the terminal skein resolution is not formalised." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "**`[CommRing R]` cleared-denominator companion & `#10029` skein-mass alignment (`qou-zko1`).** Alongside `BraidKnotOctonion.skein_mass_from_linking` (`0 sorry` disposition-3 `Prop` + `skein_mass_torus_constituents` + `not_skeinMassDecomposition_of_free_data`), `lean/QOU/MassTheory/SkeinMassLinkingCommRing.lean` (`0 sorry`, `0 Real.*`) proves the cleared-denominator `[CommRing R]` identity $(q-1)^2 \\mathfrak{m}(H) = (q-1)^2 Q \\mathfrak{m}(\\mathcal{L}_{\\mathrm{Hopf}}) + q^2 \\sum \\mathrm{Vol}(K_i)$ (`units_sq_mul_hbarQ_sq`, `skeinMassLinkingCleared_torus_cancel`, `skeinMassLinkingCleared_add_constituents`), the $a = q$ $\\mathfrak{gl}_1$ collapse `gl1_homflypt_constant_one` (`rem:skein-generation-hadron-reading`), and `linear_skein_functional_zero_of_unknot_zero` explaining why this terminal-decomposition formula does not induce a linear skein relation on $\\mathfrak{m}$ (`rem:skein-mass-relation`, `#10029`).",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` inhabits unparameterised `SkeinMassFromLinkingContext` at `n = 0` constituents and zero mass.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/BraidsKnots/skein_mass_from_linking.lean` " +
        "carries `Vol_K : ℕ → ℝ` (hyperbolic volume, transcendental) alongside `mass_Hopf` and `hbar_q`. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
