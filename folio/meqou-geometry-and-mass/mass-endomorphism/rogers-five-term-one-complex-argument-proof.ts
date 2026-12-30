import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rogers-five-term-one-complex-argument",
  title: "Proof of the five-term relation with one complex argument",
  uses: ["thm:rogers-five-term-one-complex-argument", "thm:rogers-abel-five-term", "lem:rogers-dilogarithm-reflection"],
  cites: [],
});
