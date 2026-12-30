import { proof } from "../../schema/builders";

export default proof({
  label: "prf:schur-weyl-mass-decomposition",
  title: "Proof of the Schur–Weyl decomposition of the atomic mass trace",
  uses: [
    "prop:schur-weyl-mass-decomposition",
    "meqou-foundations:thm:jones-markov-trace",
    "prop:markov-pair-z2",
    "def:atomic-braid",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
    "meqou-foundations:prop:quantum-schur-weyl-duality",
    "meqou-foundations:lem:feynman-eigenbasis-decomposition",
  ],
  cites: ["jimbo1986", "macdonald1995", "jones1987"],
});
