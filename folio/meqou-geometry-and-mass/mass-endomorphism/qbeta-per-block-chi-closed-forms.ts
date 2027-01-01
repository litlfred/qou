import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qbeta-per-block-chi-closed-forms",
  renamedFrom: ["conj:qbeta-per-block-chi-closed-forms"],
  title:
    "Per-block character closed forms for $\\chi_\\lambda(\\Delta_{T_\\beta})(q)$ over $H_3(q)$, antipode pairing, and vanishing at $q = 1$",
  uses: [
    "prop:markov-trace-axiomatic-closed-form",
  ],
  cites: ["hoefsmit1974"],
  tags: [
    "qbeta",
    "per-block",
    "pre-archimedean",
    "wedderburn",
    "antipode",
    "closed-form",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge.qbeta_per_block_chi_from_H3_representations",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Upgraded from conj:qbeta-per-block-chi-closed-forms. `QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge.hecke_H3_V21_relations` and `qbeta_per_block_chi_from_H3_representations` prove over any `[CommRing R]` with `q * qInv = 1` (zero divisions, zero half-powers, axioms `[propext, Quot.sound]`) that the canonical 11-letter Borromean proton/neutron words `B_p = (σ_0 σ_1⁻¹)^3 σ_0 avg_0 avg_1 σ_0^2` and `B_n = (σ_0 σ_1⁻¹)^3 avg_0^2 σ_1⁻¹ σ_0^2` evaluate in `V_{(3)}, V_{(2,1)}, V_{(1,1,1)}` to all three closed forms, together with the antipode pairing `q^4 χ_{(1,1,1)} = χ_{(3)}`, palindromy `q^12 P(q⁻¹) = P(q)`, `P(1) = -1`, and vanishing at `q = 1`.",
    },
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "The sibling file `qbeta-per-block-chi-closed-forms.lean` also houses the separate conditional class `CanonicalMarkovWeightsH3` (inhabited via (y3, y21, y111) = (1, 0, 0) in `2026-09-04-conjecture-carriers-round-two.lean`); the three per-block characters themselves are now unconditional.",
      see: "docs/audits/2026-09-04-conjecture-carriers-round-two.lean",
    },
  ],
});
