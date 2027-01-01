import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:braid-rest-energy",
  title: "Rest energy of a braid class ($\\mathfrak{E} = \\mathfrak{m} \\cdot c_q^2$)",
  tags: ["mass-energy", "legendre-transform", "speed-of-light", "information-theory"],
  lean: {
    ref: "qou:QOU.Core.CategoricalHamiltonianLegendre.braidRestEnergy_eq_holonomyMass_div_sq",
    validation: "not_checked",
  },
  proofs: ["prf:braid-rest-energy"],
  uses: [
    "meqou-foundations:prop:mass-energy",
    "meqou-geometry-and-mass:def:mass-identity",
    "def:braid-inertial-mass",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:16Z, \"Yes, add the note and open the PR\". Added the paragraph on the muon and the tau; the statement is unchanged." },
    { kind: "note", date: "2026-12-27", body: "Now unconditional: inertial mass is defined as holonomy mass (def:braid-inertial-mass), owner card 2026-12-27 'Say it is a definition', bean qou-2k68. The Lean theorem is braidRestEnergy_eq_holonomyMass_div_sq." },
    { kind: "note", date: "2026-12-10", body: "Part 2 of prop:mass-energy before the split (owner, 2026-12-10, \"Do the E = m c_q² move\"). Conditional on conj:braid-boost-inertial-equivalence, carried in Lean as the class BraidBoostInertialEquivalence (§3b-cond, zero instances); the Lean theorem proves both forms m(β) c_q² and m(β)/(q − 1)² from the rest value of the worldline Legendre energy." },
  ],
});
