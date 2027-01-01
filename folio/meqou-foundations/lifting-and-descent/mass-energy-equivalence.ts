import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mass-energy",
  title:
    "Mass--energy equivalence from the causal-cone Legendre transform ($E = m\\,c_q^2$)",
  tags: [
    "mass-energy",
    "legendre-transform",
    "speed-of-light",
    "information-theory",
  ],
  lean: {
    ref: "qou:QOU.Information.mass_energy_equivalence",
    validation: "not_checked",
  },
  proofs: ["prf:mass-energy"],
  uses: [
    "def:categorical-hamiltonian",
    "def:information-speed-of-light",
    "prop:energy-momentum-relation",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Narrowed to the unconditional worldline statement (owner, 2026-12-10, \"Do the E = m c_q² move\"). The rest energy of a braid class under conj:braid-boost-inertial-equivalence is cor:braid-rest-energy. The Lean theorem mass_energy_equivalence now states part 1 only, and its mass-shell clause is the ring-level identity of prop:energy-momentum-relation at γ = c_q/√(c_q² − v²) (worldline_mass_shell_of_ring)." },
    { kind: "note", date: "2026-12-07", body: "Lean ref moved from the definition energy to the theorem QOU.Information.mass_energy_equivalence, which states both parts: part 1 unconditionally (momentum, Legendre energy, mass shell, rest energy) and part 2 under the class BraidBoostInertialEquivalence, which carries conj:braid-boost-inertial-equivalence (§3b-cond). The block stays conditional on that conjecture." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration energy is the definition $\\mathfrak{E}(q,m) = m/(q-1)^2$; part 1 is proved by worldline_legendre_energy, worldline_rest_eq_energy and worldline_mass_shell, and part 2 by braidRestEnergy_eq_energy_of_boost_equiv only under the class BraidBoostInertialEquivalence, which carries the conjecture." },
    {
      kind: "refined-framing",
      date: "2026-11-24",
      body:
        "Promoted from standalone definition (`def:mass-energy`) to derived proposition (`prop:mass-energy`) " +
        "under the unified Legendre Hamiltonian (`def:categorical-hamiltonian`, `QOU.Core.CategoricalHamiltonianLegendre`): " +
        "on the Dirac causal cone $|v| < c_q = 1/(q-1)$, the worldline Legendre transform yields " +
        "$E(v) = m_{\\mathrm{in}} c_q^2 / \\sqrt{1 - v^2/c_q^2}$, rest value $E(0) = m_{\\mathrm{in}} c_q^2$, " +
        "and mass-shell $E^2 - p^2 c_q^2 = (m_{\\mathrm{in}} c_q^2)^2$ unconditionally; equating boosted " +
        "kinematic inertia $m_{\\mathrm{in}}(\\beta)$ with static Frobenius--Hopf holonomy mass $\\mathfrak{m}(\\beta)$ " +
        "(`def:mass-identity`) is isolated explicitly in the §3b-cond class `BraidBoostInertialEquivalence`.",
    },
  ],
});
