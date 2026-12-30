import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-exponential-taylor",
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (standing rule 2026-12-11). Rule 2: the hypothesis actually used (every [n]_q, n >= 1, invertible; char 0 dropped as not needed) and the meaning of D_q on formal series are in the statement; the link to the grouplike is stated as a consequence for realisations intertwining D_q and evaluation at 0. Lean ref moved to the new QOU.q_exponential_taylor_statement, which proves existence and uniqueness of the formal solution over any commutative ring (q_exponential_formal_taylor) and real summability for q > 1 (qExponentialTaylor). Rule 3: the regime analysis and asymptotic table moved from the proof to new rem:q-exponential-taylor-regimes. The archimedean claim is now real x, as proved." },
  ],
  title: "Taylor series of $\\exp_q$ (archimedean)",
  tags: ["q-exponential", "taylor-series", "archimedean"],
  lean: { ref: "qou:QOU.q_exponential_taylor_statement" },
  uses: [
    "meqou-foundations:def:q-exponential",
    "meqou-foundations:rem:archimedean-realisations",
  ],
});
