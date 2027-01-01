import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:odd-even-difference-misses-parity-term",
  title: "The odd–even difference of the three-point gap does not contain the parity term",
  lean: { ref: "qou:QOU.Nuclear.OddEvenSignatureCurvature.sig_decomposition" },
  proofs: ["prf:odd-even-difference-misses-parity-term"],
  uses: ["prop:level-filling-symmetry-energy", "prop:quasi-spin-pairing-gap"],
  cites: ["satula-dobaczewski-nazarewicz1998"],
  tags: ["pairing", "odd-even-staggering", "symmetry-energy", "level-spacing"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, braids and chains cluster). Lean, sorry-free, in `OddEvenSignatureCurvature`: `sig_decomposition` (the statement, with both sides doubled, so that 2 need not be a unit), from `sig_add`, `sig_ladder`, `sig_quadratic`, `sig_pairing`. The sum of the two filters, their separate values and the example with one shell are not in Lean." },
  ],
});
