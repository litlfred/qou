import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gs-normal-form-crystal-readings",
  renamedFrom: ["prf:crystal-reduction-readings"],
  of: "prop:gs-normal-form-crystal-readings",
  title: "Proof of the two readings of reduction steps on the crystal",
  uses: ["prop:gs-normal-form-crystal-readings", "meqou-foundations:prop:hecke-simple-modules-restricted"],
  lean: { ref: "qou:QOU.BraidKnot.CrystalReduction.crystal_reduction_readings" },
});
