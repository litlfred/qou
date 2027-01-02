import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-hydrogen-bond-factor",
  of: "prop:two-hydrogen-bond-factor",
  title: "Proof: The two-hydrogen-bond factor: what the count and the symmetry fix",
  uses: ["prop:two-hydrogen-bond-factor"],
  lean: { ref: "qou:QOU.Molecular.HydrogenBondFactorFree.two_hydrogen_bond_factor" },
});
