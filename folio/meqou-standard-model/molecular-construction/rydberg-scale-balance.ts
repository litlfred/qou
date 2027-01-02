import { proposition } from "../../schema/builders";

/**
 * Pauli's relation from the self-square and a two-term scale balance:
 * L·M = 0 and L² + M² + 1 = n² hold identically on End(V_j); the minimum of
 * K/s² − κ/s with K = τ(4C+1) is −κ²/(4τn²). Research for bean qou-ezhl.
 */
export default proposition({
  label: "prop:rydberg-scale-balance",
  title: "Pauli's relation from the self-square and a two-term scale balance",
  lean: {
    ref: "qou:QOU.Observations.RydbergContentLadder.rydberg_scale_balance_statement",
    validation: "not_checked",
  },
  uses: [
    "meqou-geometry-and-mass:prop:twisted-discrete-quantum-pressure", "prop:rydberg-content-ladder", "prop:shell-capacity-self-square", "prop:rydberg-qdim-ladder-not-rydberg", "meqou-geometry-and-mass:prop:discrete-quantum-pressure", "meqou-geometry-and-mass:rem:discrete-quantum-pressure-madelung-factor", "prop:lattice-green-function-decay", "meqou-foundations:def:writhe-character"],
  tags: ["hydrogen", "rydberg", "pauli", "runge-lenz", "virial", "scale-balance", "self-square"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-19",
      body: "Owner card 2026-12-19 (\"Add the paragraph\"): the nuclear-charge paragraph derives the Z^2 scaling of hydrogen-like ions from the PressureGreenCoulomb hypothesis plus def:coulomb-charge (charge additivity, cross term linear in the source, point nucleus). This retires 'kappa proportional to Z' as a separate input of the zf2a benchmark (bean qou-zfm0). No numbers change. Lean twin QOU.Observations.RydbergNuclearCharge (owner card 2026-12-19 \"Open the Lean PR\"): nucleus_threeCharge, kappa_nucleus, min_scale; sorry-free, axioms propext/Classical.choice/Quot.sound only.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Owner card 2026-12-11 (\"Yes: named hypothesis + Lean\"): the degree input is traded for the named hypothesis `PressureGreenCoulomb` (kinetic = discrete quantum pressure, Coulomb = Green function of the same Laplacian in dimension d). Lean `QOU.Observations.RydbergPressureGreen`: `laplacian_smul`, `pressure_cleared_smul`, `greenPotential_scale`, `doubled_degree_iff_dim_three`, `degrees_of_dim_three`; second card 2026-12-11 (\"Yes: add to PR 13666\"): hypothesis weakened via `complete_square` (charge couples linearly to a field whose energy is its total pressure), plus `fcc_first_moment`, `fcc_second_moment` (A3 lattice isotropic in 3-D). Check (not in any proof): with tau = hbar^2/(2 m_e) (CAL-1) and kappa = alpha_q, R_inf = alpha_q^2 m_e c/(2h) misses CODATA 2022 by +7.3e-10, all of it alpha_q's own error. Preregistration: project file vertex-dispersion-2026-12-11/preregistration-rydberg-inputs.md.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Thread 'Derive the hydrogen 1/n2 ladder', bean qou-ezhl, owner route 'Runge–Lenz, Fock as fallback'. Lean: `selfSquare_LdotM_zero`, `selfSquare_LsqMsq`, `scaleEnergy_ge`, `scaleEnergy_at_min`, `rydberg_of_scale_balance`, `fock_coulomb_eigenvalue` in `QOU.Observations.RydbergContentLadder`. Literature (refs kibler1991, castro2015; full text not yet ingested, network blocked): Kibler–Négadi keep the Pauli relation as a starting point and substitute q-Casimir eigenvalues, E_j = E_0/(4[j][j+1]+1). Castro–Kullock also start from the undeformed Casimir identity but argue that substituting the deformed Casimir is physically inconsistent; their spectrum depends on j and m. Neither derives the Pauli relation.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Two inputs remain: the degrees −2 and −1 of the two terms, and the identification of the degree −2 coefficient with τ(4C+1). Neither is derived from the Hecke algebra here.",
    },
  ],
});
