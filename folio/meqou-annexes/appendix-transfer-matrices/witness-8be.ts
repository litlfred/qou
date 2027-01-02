import { definition } from "../../schema/builders";

export default definition({
  label: "def:witness-8be",
  defines: ["witness-8be"],
  title: "Pauli witness for ${}^8\\mathrm{Be}$ (exact in $q$)",
  tags: ["pauli-witness", "beryllium-8", "exact-polynomial"],
  lean: { ref: "qou:QOU.MassTheory.PauliWitness.witness_8Be",
  },
  uses: ["meqou-foundations:def:hecke-normal-form", "meqou-standard-model:prop:shell-closure-normal-form"],
});
