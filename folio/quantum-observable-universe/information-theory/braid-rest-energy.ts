import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:braid-rest-energy",
  title: "Rest energy of a braid class ($\\mathfrak{E} = \\mathfrak{m} \\cdot c_q^2$)",
  tags: ["mass-energy", "legendre-transform", "speed-of-light", "information-theory", "conditional-class"],
  lean: {
    ref: "qou:QOU.Core.CategoricalHamiltonianLegendre.braidRestEnergy_eq_holonomyMass_div_sq_of_boost_equiv",
    validation: "not_checked",
  },
  proofs: ["prf:braid-rest-energy"],
  uses: [
    "prop:mass-energy",
    "def:mass-identity",
    "conj:braid-boost-inertial-equivalence",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Part 2 of prop:mass-energy before the split (owner, 2026-12-10, \"Do the E = m c_q² move\"). Conditional on conj:braid-boost-inertial-equivalence, carried in Lean as the class BraidBoostInertialEquivalence (§3b-cond, zero instances); the Lean theorem proves both forms m(β) c_q² and m(β)/(q − 1)² from the rest value of the worldline Legendre energy." },
  ],
});
