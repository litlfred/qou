import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-k-derivation-procedure",
  of: "prop:alpha-k-derivation-procedure",
  renamedFrom: ["prf:alpha-k-derivation-procedure-sketch", "rem:alpha-k-derivation-procedure-proof-sketch"],
  title: "Proof of the values of the Jones--Markov trace on the strata",
  uses: ["prop:jones-markov-weights-unique", "prop:wedderburn-bratteli-recursion", "meqou-foundations:prop:hecke-separable-quantum-integers"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Full proof (bean qou-skf0). It replaces a sketch that proved only that the y_lambda system has a unique solution, which is prop:jones-markov-weights-unique." },
  ],
});
