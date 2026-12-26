import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "2026-12-25, Carl's tap 18:02Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMSGBmHVAA23kHwbX5Ce65gZ): the Rep(SU_q(2)) QOU setting, the quantum-dimension weight form and the single-level mass |tr_M| moved to rem:feynman-weight-and-mass-readings; the statement is now the Hecke-tower identity the Lean covers." },
    {
      kind: "note",
      date: "2026-11-18",
      body:
        "**Rewritten 2026-11-18.** The `lean.ref` was the structure `FeynmanCategoricalTrace`, whose field " +
        "`amplitude_eq_markov` assumed the identity. It now points to `abs_amplitude_eq_abs_markovTrace` in " +
        "`QOU/FeynmanPathIntegrals/MarkovIdentificationInstance.lean`, which derives it at convention D from " +
        "`eq_wtrace_of_markov`. Three statement errors were also fixed: the inverse Markov rule is " +
        "$(z - h)\\,\\mathrm{tr}_M(x)$, not $z^{-1}\\mathrm{tr}_M(x)$; the weight is " +
        "$\\dim_q(V_\\lambda)/\\dim_q(V^{\\otimes n})$, without the extra factor $\\dim S_\\lambda$; and the mass is " +
        "$|\\mathrm{tr}_M|$, not $\\mathrm{tr}_M$. Base ring $\\mathbb{R}$, forced by `seminormalRep`.",
    },
  ],
  label: "prop:feynman-categorical-trace",
  lean: { ref: "qou:QOU.FeynmanPathIntegrals.eigenbasisAmplitude_conventionD",
    validation: "not_checked",
  },
  title: "Feynman transition amplitude as categorical trace",
  tags: ["path-integral", "feynman", "categorical-trace", "markov-trace", "eigenbasis"],
  uses: ["lem:feynman-markov-identification"],
  proofs: ["prf:feynman-categorical-trace"],
});
