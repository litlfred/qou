import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-stokes-cell",
  of: "thm:bond-stokes-cell",
  title: "Stokes for the bond",
  uses: ["thm:bond-stokes-cell", "prop:bond-commutator-of-meetings"],
  lean: { ref: "qou:QOU.BondCommutator.bond_stokes" },
});
