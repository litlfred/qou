import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-radical-and-zero-divisors",
  of: "prop:trace-radical-and-zero-divisors",
  title: "Proof: When the radical of the Markov trace is the Temperley--Lieb ideal",
  uses: ["prop:trace-radical-and-zero-divisors", "thm:hecke-radical-is-tl-kernel", "prop:markov-trace-gram-determinant", "meqou-standard-model:prop:photons-cannot-hear-tl-kernel"],
  lean: { ref: "qou:QOU.MassTheory.MarkovRadicalSharp.radical_iff_ideal" },
});
