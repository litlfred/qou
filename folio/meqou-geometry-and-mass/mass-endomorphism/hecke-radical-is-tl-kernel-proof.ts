import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-radical-is-tl-kernel",
  title: "Proof that the Hecke trace radical is the Temperley--Lieb kernel up to $\\theta$",
  uses: [
    "thm:hecke-radical-is-tl-kernel",
    "meqou-foundations:thm:jones-markov-trace",
  ],
});
