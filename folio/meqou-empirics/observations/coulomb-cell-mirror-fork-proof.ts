import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coulomb-cell-mirror-fork",
  of: "prop:coulomb-cell-mirror-fork",
  title: "Proof: The Coulomb cell is $q^2$ or $1$, by one rule about crossings",
  uses: ["prop:coulomb-cell-mirror-fork", "def:coulomb-cell-fibre-steps"],
  lean: { ref: "qou:QOU.Nuclear.CoulombCellMirrorInvariance.cell_fork" },
});
