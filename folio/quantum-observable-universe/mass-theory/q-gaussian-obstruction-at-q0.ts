import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gaussian-obstruction-at-q0",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qGaussianObstructionAtQ0 proves that for $q > 1$ a sequence bounded below by $q^{m(m-1)/2}$ is unbounded; the lower bound on the crossing moments, the positivity of the Hankel determinants and the non-existence of the $q$-Fock construction are not formalised." },
  ],
  title:
    "Bożejko–Speicher $q$-Gaussian obstruction at the aether $q_0 > 1$",
  tags: [
    "q-gaussian",
    "bozejko-speicher",
    "moment-problem",
    "touchard",
    "crossing-number",
    "substrate-q0",
    "obstruction",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.qGaussianObstructionAtQ0",
    validation: "not_checked",
  },
  cites: ["bozejko-speicher1991"],
});
