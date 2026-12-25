import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-separable-quantum-integers",
  title: "Proof of Centre, separability and splitting of $H_n(R, q)$ over a commutative ring",
  uses: ["prop:hecke-separable-quantum-integers", "prop:hoefsmit-seminormal-form", "prop:hecke-standard-basis"],
  cites: ["geckpfeiffer2000"],
});
