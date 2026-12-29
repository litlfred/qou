import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-phase-boundaries-semialgebraic",
  title: "Proof that a confinement program has finitely many phase boundaries, an open confinement locus, and an analytic stability index under non-degeneracy",
  uses: ["prop:confinement-phase-boundaries-semialgebraic", "prop:confinement-sdp"],
  cites: ["bochnak-coste-roy1998", "alizadeh-haeberly-overton-1997"],
});
