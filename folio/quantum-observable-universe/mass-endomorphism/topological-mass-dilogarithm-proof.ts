import { proof } from "../../schema/builders";

// Was prf:topological-mass-dilogarithm. The block it argued for is now the
// conjecture conj:topological-mass-dilogarithm (owner card, 2026-11-21:
// "Demote both"), so the argument is recorded as a sketch, not a proof.
export default proof({
  label: "prf:topological-mass-dilogarithm-sketch",
  sketch: true,
  of: "conj:topological-mass-dilogarithm",
  renamedFrom: ["prf:topological-mass-dilogarithm", "rem:topological-mass-dilogarithm-sketch"],
  title: "Symmetric $q$-dilogarithm evaluation",
  uses: ["conj:topological-mass-dilogarithm"],
});
