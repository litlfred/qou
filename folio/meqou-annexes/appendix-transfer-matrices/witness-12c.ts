import { definition } from "../../schema/builders";

export default definition({
  label: "def:witness-12c",
  defines: ["witness-12c"],
  title: "Pauli witness for ${}^{12}\\mathrm{C}$ (exact in $q$)",
  tags: ["pauli-witness", "carbon-12", "doubly-magic", "exact-polynomial"],
  lean: { ref: "qou:QOU.MassTheory.PauliWitness.witness_12C",
  },
  uses: ["meqou-foundations:def:hecke-normal-form", "meqou-standard-model:prop:shell-closure-normal-form"],
});
