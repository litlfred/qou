import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-three-strand-wedderburn",
  renamedFrom: ["prf:three-parameters-wedderburn"],
  of: "prop:hecke-three-strand-wedderburn",
  title: "Proof of the Wedderburn decomposition of $H_3(q)$",
  uses: ["prop:hecke-three-strand-wedderburn"],
});
