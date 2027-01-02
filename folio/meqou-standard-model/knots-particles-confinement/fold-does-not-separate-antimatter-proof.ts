import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fold-does-not-separate-antimatter",
  title: "Proof that the diagram fold does not separate matter from antimatter",
  uses: ["prop:fold-does-not-separate-antimatter", "meqou-foundations:prop:hecke-diagram-fold-half-twist"],
});
