import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coulomb-strong-ratio-q-rational",
  title:
    "Coulomb/strong ratio $\\tanh(\\ln q)$ is the q-rational $(q^2-1)/(q^2+1)$",
  tags: ["coulomb", "ratio", "tanh", "q-rational", "identity", "lean"],
  lean: {
    ref: "qou:QOU.Braiding.coulomb_strong_ratio_every_item",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:writhe-character"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Braiding.coulomb_strong_ratio_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21254." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): Lean checks the identity as `QOU.Braiding.coulomb_strong_ratio_q_rational` for every real $q > 0$, and the cancellation, in the form cleared of denominators, as `coulomb_strong_ratio_positive_closure` over any commutative ring with $q\\,q^{-1} = 1$." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; for mixed crossing signs it acquires the multiplicity factor $\\tfrac{n_+ + n_-}{n_+ - n_-}$ and is not a constant of the framework ([decomposition](#prop:crossing-energy-decomposition), item 4)." },
  ],
});
