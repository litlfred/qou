import { definition } from "../../schema/builders";

export default definition({
  label: "def:witness-4he",
  defines: ["witness-4he"],
  title: "Pauli witness for ${}^4\\mathrm{He}$ (exact in $q$)",
  tags: ["pauli-witness", "helium-4", "doubly-magic", "exact-polynomial"],
  lean: { ref: "qou:QOU.MassTheory.PauliWitness.witness_4He",
  },
  uses: ["meqou-foundations:def:hecke-normal-form", "meqou-standard-model:prop:shell-closure-normal-form"],
});
