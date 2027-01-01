import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dolbeault-reading-square",
  lean: { ref: "qou:QOU.Lichnerowicz.DolbeaultDirac.dolbeault_reading",
    validation: "not_checked",
  },
  title: "The degree-zero block of the Dolbeault–Dirac square is the Laplacian",
  tags: ["lichnerowicz", "dolbeault", "kahler-identity", "categorical-dirac", "clifford", "ring-first"],
  uses: ["meqou-foundations:def:categorical-dirac-operator"],
  cites: ["huybrechts2005-complex-geometry"],
  proofs: ["prf:dolbeault-reading-square"],
});
