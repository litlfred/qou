import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-mass-relation",
  of: "prop:no-skein-mass-relation",
  title: "Proof that the mass functional obeys no skein relation",
  uses: ["meqou-foundations:prop:markov-theorem", "meqou-geometry-and-mass:thm:figure-eight-complement"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "The skein triple at the first crossing of the figure-eight knot is `QOU.MathlibExt.PL.GeomBraid.figureEight_skein`, and its amphichirality `figureEight_amphichiral`, both for links in space. The three volumes stay inputs." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"In Lean this step is `QOU.Experimental.no_skein_relation_volume`, over any field, with the three volumes as inputs.\"" },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation refutation guard (`qou-x60n`, `qou-z9ws`): `2026-08-30-skein-mass-relation-is-false.lean` (`skein_pnd_identity_false_guard`) guards removal of the false `SkeinMassRelationHolds` class from `QOU.HadronicMass`; since 2026-12-11 it checks the symbolic criterion `skein_pnd_identity_iff_quartic` (holds iff $q^{1/2}$ is a root of $m_p s^4 - m_d s^3 + m_d s - m_n$), the decimal-$q$ refutation being prose.",
      see: "docs/audits/2026-08-30-skein-mass-relation-is-false.lean",
    },
    {
      kind: "refined-framing",
      date: "2026-11-21",
      body:
        "Opening sentence brought in line with the owner ruling of 2026-11-21: " +
        "the electron is $\\sigma_0\\sigma_1\\sigma_0 \\in B_3$ (Hopf-link closure), " +
        "with the trefoil as backup. The earlier sentence also stated " +
        "$\\mathrm{Vol}_q(\\beta_{3_1}) = 0$, citing `def:algebraic-quantum-volume`; " +
        "that definition is the full Markov trace, which does not vanish on a " +
        "torus knot or on the Hopf link, so the claim is replaced by the true " +
        "statement that both complements have hyperbolic volume $0$. A mass " +
        "formula of the form $m_e \\cdot \\mathrm{Vol} \\cdot \\rho/\\hbar_q^2$ " +
        "therefore assigns zero mass to the electron under either reading; " +
        "this block takes the electron as the unit, so that objection is not " +
        "resolved here.",
    },
  ],
  lean: { ref: "qou:QOU.Experimental.no_skein_relation_volume" },
  cites: ["thurston1978"],
});
