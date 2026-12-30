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
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Stays a sketch (bean qou-skf0, third pass). The left side is a multiplicative integral of a connection, which has no definition here. For a commuting connection such an integral is the exponential of the ordinary integral, so its logarithm, and not its norm, would be the integral in the statement. The definition has to be fixed before the equality can be proved or refuted. The second equality, with -Li_2^q(-z_i), holds by termwise integration." },
  ],
});
