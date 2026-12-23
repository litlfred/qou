import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-radical-is-tl-kernel",
  title: "Proof that the Hecke trace radical is the Temperley--Lieb kernel up to $\\theta$",
  uses: [
    "thm:hecke-radical-is-tl-kernel",
    "prop:convention-d-kills-antisymmetriser",
    "thm:jones-markov-trace",
    "thm:markov-trace-ring-level",
    "prop:hecke-semisimple-criterion",
    "prop:quantum-schur-weyl-duality",
  ],
});
