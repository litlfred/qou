import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-semisimple-criterion",
  title: "Proof of the semisimplicity criterion for $H_n(q)$",
  of: "prop:hecke-semisimple-criterion",
  uses: ["prop:hecke-semisimple-criterion", "prop:hoefsmit-seminormal-form", "prop:hecke-standard-basis"],
});
