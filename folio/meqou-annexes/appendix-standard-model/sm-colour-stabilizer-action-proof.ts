import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sm-colour-stabilizer-action",
  title: "Proof of The colour algebra acts on three colour strands and commutes with the crossings at $q = 1$",
  of: "prop:sm-colour-stabilizer-action",
  uses: ["prop:sm-colour-stabilizer-action", "meqou-foundations:prop:rank-three-octonion-and-jimbo-three-strand-commutation"],
});
