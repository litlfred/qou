import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-bratteli-recursion",
  title: "Proof of the Wedderburn–Bratteli recursion for the Jones–Markov weights",
  uses: ["prop:wedderburn-bratteli-recursion", "thm:jones-markov-trace"],
  cites: ["jones1987", "wenzl1988"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The weight formula at $z = q^3/(q^2+1)$ is proved in `QOU.SchurWeyl.MarkovWeights.markov_trace_eq_sum_schur`; the formula for a general $z$ is quoted only." },
  ],
});
