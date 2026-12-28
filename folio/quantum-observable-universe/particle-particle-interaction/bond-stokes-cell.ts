import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:bond-stokes-cell",
  title: "Stokes for the bond",
  lean: { ref: "qou:QOU.BondCommutator.bond_stokes" },
  uses: ["prop:bond-commutator-of-meetings"],
  proofs: ["prf:bond-stokes-cell"],
  cites: ["yekutieli2015"],
  tags: ["key-result", "nonabelian-stokes", "holonomy", "nucleon-bond"],
});
