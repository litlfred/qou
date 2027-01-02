import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-exponential-taylor-regimes",
  title: "Convergence of the $q$-exponential series for every $q$",
  uses: ["prop:q-exponential-taylor"],
  lean: { ref: "qou:QOU.QExponentialRegimes.q_exponential_regimes" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Remark turned into a proposition: every regime is proved in Lean (`q_exponential_regimes`; QOU/Transcendental/MathlibExt/QExponential.lean; the formal identities are over a commutative ring in MathlibExt/QExponentialFormal.lean). The heuristic on the unit circle is replaced by the exact radius $|1-q|^{-1}\\liminf|1-q^n|^{1/n}$ for every $q$ that is not a root of unity. Items 1, 2 and 5 hold over any nontrivially normed field (complete for the asymptotics)." },
  ],
  tags: ["q-exponential", "taylor-series", "archimedean"],
});
