import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weyl-module-dimension",
  of: "prop:weyl-module-dimension",
  title: "Proof of the dimension formula by counting tableaux",
  uses: ["prop:weyl-module-dimension", "prop:quantum-schur-weyl-duality", "prop:hoefsmit-seminormal-form", "prop:hecke-semisimple-criterion"],
  lean: { ref: "qou:QOU.SchurWeyl.QuantumGL.weyl_module_dimension" },
});
