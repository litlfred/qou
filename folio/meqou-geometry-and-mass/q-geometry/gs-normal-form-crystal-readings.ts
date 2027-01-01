import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gs-normal-form-crystal-readings",
  title: "Strict-versus-loose crystal readings of Hecke Gröbner--Shirshov normal forms",
  lean: {
    ref: "qou:QOU.BraidKnot.CrystalReduction.crystal_reduction_readings",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:def:hecke-normal-form",
    "meqou-foundations:prop:hecke-simple-modules-restricted",
    "meqou-foundations:prop:restricted-partitions-crystal",
    "meqou-foundations:prop:basic-module-crystal-base",
  ],
  proofs: ["prf:gs-normal-form-crystal-readings"],
  cites: ["ariki2007finite", "kashiwara1991", "bokut2001"],
  tags: ["crystal-graph", "kashiwara-operator", "grobner-shirshov", "restricted-partition"],
});
