import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:descended-level-zero",
  title:
    "In the Habiro evaluation, the transient parts of the jet integrand are traceless",
  proofs: ["prf:descended-level-zero"],
  tags: [
    "descent",
    "jet-tower",
    "mass-endomorphism",
    "level-counting",
    "audit",
  ],
  lean: {
    ref: "qou:QOU.Descent.HabiroTransient.habiro_transients",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Lean (bean qou-dlzr): `habiro_transients` in `BraidKnotOctonion/HabiroColourSum.lean` replaces `even_regular_sum_eq_zero`, which proved the pairing identity only. It states the expansion of a knot with coefficients in Z[q^±1] (from `cyclotomic_expansion`), the unique expansion of every function of the colour (`Generic.exists_unique_expansion`), and that every term has the regularised sum 0 for every tensor power (`Generic.reg_term_eq_zero`). The channel rule is `Generic.ev_chan`, the forced value `Generic.reg_shift`. Until now the page treated A and A ⊗ A only, and the links were not argued. New on the page: both sides of the display are 0 in this evaluation, for every function of the colour." },
    { kind: "status", date: "2026-12-11", body: "Owner cards 2026-12-11: \"Habiro cyclotomic evaluation\" (cmsg_01CLiYvjTLE97k3bqmy2GDQM2pK5oHzN4MCfj14kydSCYQ) and \"Open PR, restate as prop\" (cmsg_01CLiYvjTLE97k3bqmy2GDQM6VzVr4ydry23No1cyW6quv). Promoted from conj:descended-level-zero. The zeta rules alone are framing-dependent (audit docs/audits/2026-12-04-mtower-m2-premise-p-descent.md section 9); in the Habiro evaluation every transient regularises to 0. Bean qou-m2tr closes with this." },
    { kind: "status", date: "2026-12-04", body: "Restated by Carl's card answer \"Telescoping + named conj\" (2026-12-04 23:31Z): the counted-once reading is now prop:descended-counted-once (proved, Lean QOU.Descent.Telescope.trace_telescope); this block keeps the literal display as a named conjecture, shown equivalent to tracelessness of the transients (Lean QOU.Descent.Telescope.literal_iff_transients_traceless). The norm in the old display predates the MassInRing ruling and is dropped." },
    { kind: "status", date: "2026-12-04", body: "M2 (PR pending, audit docs/audits/2026-12-04-mtower-m2-premise-p-descent.md; Lean QOU/LiftingDescent/DescendedLevelZeroTelescope.lean): the counted-once reading is PROVED over any commutative ring: tr α_N = tr α_0 + Σ_{n<N} tr((1 − τ̂_n) α_{n+1}) (trace_telescope), given D∘L = id, trace compatibility (trace_ascent_end, cyclicity) and descent of the integrand (lem:descent step 2, commutative case). The literal display (descended component = base trace at every level) holds IFF every transient part is traceless (literal_iff_transients_traceless). Proposed restatement awaits Carl's card. Statement unchanged." },
    { kind: "status", date: "2026-11-30", body: "Owner, 2026-11-30: \"be honest in paper. if needs to be a conj. make it so\"; the lead applied option 1 of the F9 card (demote conj:descended-level-zero, audit its users one level down). Was conj:descended-level-zero. CONJECTURE: no proof exists. The Lean ref names the claim as a Prop and does not prove it (bean qou-lo1t), and there is no narrative proof. It rests on ident:mass-endomorphism-tower and on prf:topological-mass, the proof of conj:topological-mass." },
    {
      kind: "note",
      date: "2026-08-23",
      body:
        "**The sibling re-introduced the exact projection the library had " +
        "removed** (bean `qou-lo1t`). `QOU/Descent/descended_level_zero.lean` " +
        "records the decision: *\"The self-assuming `claim_descended_level_zero` " +
        "carrier field of the old encoding is removed; inhabiting the " +
        "proposition is the open conditional claim, not faked by a " +
        "projection.\"* It names the claim as a `Prop` and asserts nothing.\n\n" +
        "The sibling `descended-level-zero.lean` carried a " +
        "`DescendedLevelZeroContext` class whose `desc_contrib_zero` field is " +
        "the conclusion verbatim, and a theorem returning that field — the " +
        "§3b-cond item-5 degenerate shape. Per §0a the sibling resolves " +
        "*first*, so the block pointed at the projection rather than at the " +
        "repaired encoding.\n\n" +
        "Sibling deleted; nothing referenced it or its class. The ref now " +
        "resolves to the library's named `Prop`, which leaves the claim " +
        "visibly open instead of discharging it by assumption.",
    },
  ],
  uses: ["prop:descended-counted-once", "meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion", "rem:descended-level-zero-commutative-model", "meqou-geometry-and-mass:prop:topological-mass-archimedean-bound", "ident:mass-endomorphism-tower", "meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
  cites: ["leitner2026", "habiro2008"],
});
