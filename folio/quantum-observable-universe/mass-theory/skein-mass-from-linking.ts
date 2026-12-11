import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:skein-mass-from-linking",
  lean: { ref: "qou:QOU.BraidsKnots.skein_mass_from_linking_terminal",
    validation: "not_checked",
  },
  title: "Mass functional on a Skein resolution: linking-energy plus constituent volume",
  tags: ["skein-resolution", "binding-energy", "torus-knot", "hopf-link"],
  uses: ["def:hadron"],
  proofs: ["prf:skein-mass-from-linking"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Lean ref repointed to `skein_mass_from_linking_terminal` (`lean/BraidKnotOctonion/skein_mass_from_linking.lean`, sorry-free), which closes the two gaps of the 2026-12-07 equivalence review. $Q$ is the sum over branches of products of skein coefficients $\\pm 1$, $\\pm(q - q^{-1})$ (`IsSkeinFactor`), and `skeinCoeff_mem_range` shows it is the value at $q$ of some $P \\in \\mathbb{Z}[T, T^{-1}]$ (the proof's first paragraph). Hypothesis (L) is a single equation on the terminal combination for an arbitrary function $\\mathfrak{m}$, not a global linear map, as the proof's last paragraph requires. The global-linear version `skein_mass_from_linking_of_resolution` is kept." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 2 and 3): (T) and (L) now say what the Lean skein_mass_from_linking_of_resolution assumes, H = Q L_Hopf + sum K_i in a real vector space M with the mass linear on M (M can be the span of the terminal pieces). The claim Q in Z[q^{+-1}], the torus-knot case and the discussion of (L) moved to rem:skein-mass-linking-coefficient.",
    },
    { kind: "note", date: "2026-12-07", body: "The Lean `skein_mass_from_linking_of_resolution` (in `lean/BraidKnotOctonion/skein_mass_from_linking.lean`) takes (T) as the terminal resolution $H = Q\\,\\mathcal{L}_{\\mathrm{Hopf}} + \\sum_i K_i$ in a real skein module, (L) as linearity of the mass functional on that module, and (V) as $\\mathfrak{m}(K_i) = \\mathrm{Vol}(K_i)/\\hbar_q^2$, and derives the decomposition `skein_mass_from_linking`; the torus-knot case is `skein_mass_torus_constituents`." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "**`[CommRing R]` cleared-denominator companion.** Alongside `BraidKnotOctonion.skein_mass_from_linking` (`0 sorry` disposition-3 `Prop` + `skein_mass_torus_constituents` + `not_skeinMassDecomposition_of_free_data`), `lean/QOU/MassTheory/SkeinMassLinkingCommRing.lean` (`0 sorry`, `0 Real.*`) proves the cleared-denominator `[CommRing R]` identity $(q-1)^2 \\mathfrak{m}(H) = (q-1)^2 Q \\mathfrak{m}(\\mathcal{L}_{\\mathrm{Hopf}}) + q^2 \\sum \\mathrm{Vol}(K_i)$ (`units_sq_mul_hbarQ_sq`, `skeinMassLinkingCleared_torus_cancel`, `skeinMassLinkingCleared_add_constituents`), the $a = q$ $\\mathfrak{gl}_1$ collapse `gl1_homflypt_constant_one` (`rem:skein-generation-hadron-reading`), and `linear_skein_functional_zero_of_unknot_zero` explaining why this terminal-decomposition formula does not induce a linear skein relation on $\\mathfrak{m}$ (`rem:skein-mass-relation`).",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "`docs/audits/2026-08-30-context-classes-hand-adjudicated.lean` inhabits unparameterised `SkeinMassFromLinkingContext` at `n = 0` constituents and zero mass.",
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
