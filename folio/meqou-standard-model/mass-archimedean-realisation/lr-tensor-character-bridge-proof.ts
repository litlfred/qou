import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lr-tensor-character-bridge",
  title: "Proof of LR comultiplication bridge for tensor-product braids (trivial-interface, k-factor specialisation)",
  uses: ["cor:lr-tensor-character-bridge", "meqou-foundations:prop:hoefsmit-seminormal-form", "meqou-foundations:prop:hecke-separable-quantum-integers"],
});
