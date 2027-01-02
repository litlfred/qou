import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-bratteli-recursion",
  title: "Proof of the Wedderburn–Bratteli recursion for the Jones–Markov weights",
  uses: ["prop:wedderburn-bratteli-recursion", "meqou-foundations:thm:jones-markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "(Superseded 2026-12-23: the proof now takes the weights from thm:jones-markov-trace.) The weight formula is proved for every $z$ in `QOU.SchurWeyl.SeminormalRep.eq_ocneanuWtrace_of_markov`, by the interpolation in $z$ described in the scope paragraph." },
  ],
});
