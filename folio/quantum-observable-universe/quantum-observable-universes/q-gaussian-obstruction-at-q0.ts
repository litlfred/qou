import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gaussian-obstruction-at-q0",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The $q$-Fock positivity obstruction outside $[-1,1]$, Touchard crossing-moment formula, and $q$-Hermite Jacobi coefficients $[k]_q$ are cited (`provedIn`) to Bożejko–Speicher Thm. 1–2 (with Hankel positivity in Simon 1998); the Lean declaration `qGaussianObstructionAtQ0` verifies super-exponential divergence for $q > 1$.",
    },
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
  cites: ["bozejko-speicher1991", "simon1998"],
  tracking: ["qou-i8u9"],
  provedIn: {
    cite: "bozejko-speicher1991",
    locator:
      "Thm. 1–2 (Fock-space positivity of the q-commutation relations holds iff −1 ≤ q ≤ 1; Touchard crossing moments and q-Hermite three-term Jacobi coefficients [k]_q; Hamburger Hankel criterion in simon1998)",
  },
});
