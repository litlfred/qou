import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rational-wedderburn-sdp-semialgebraic-loci",
  renamedFrom: ["prop:confinement-phase-boundaries-semialgebraic"],
  title: "Semialgebraic feasible loci, finite boundary points, and real-analytic dual optima of rational-parameter Wedderburn SDPs",
  lean: {
    ref: "qou:QOU.Confinement.confinement_phases",
    validation: "leanok",
  },
  cites: ["bochnak-coste-roy1998", "alizadeh-haeberly-overton-1997"],
  proofs: ["prf:rational-wedderburn-sdp-semialgebraic-loci"],
  tags: ["semidefinite-programming", "semialgebraic-geometry", "tarski-seidenberg", "strict-complementarity", "real-analyticity"],
});
