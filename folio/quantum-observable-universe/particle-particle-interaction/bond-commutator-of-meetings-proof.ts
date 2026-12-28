import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-commutator-of-meetings",
  of: "prop:bond-commutator-of-meetings",
  title: "The bond of two nucleons is a commutator of two meetings",
  uses: ["prop:bond-commutator-of-meetings", "prop:photon-vertex-cube-commutator"],
  lean: { ref: "qou:QOU.BondCommutator.bond_two_meetings" },
});
