import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-mode-norm",
  title: "The mode norm $1/(2\\omega)$ is the vacuum variance of an oscillator, over any ring",
  lean: { ref: "qou:QOU.StandardModel.PhotonModeNorm.photon_mode_norm" },
  uses: [],
  cites: ["dirac1958", "bethe1947"],
  tags: ["photon", "oscillator", "vacuum", "ring-first", "lamb-shift"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.PhotonModeNorm.photon_mode_norm. Axioms propext, Classical.choice, Quot.sound at most. Issue #21145." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: heat_transform_mode_density, lattice_return_matches_mode_density, bethe_prefactor_of_bridge. Former wording: (Lean `three_avg_zz`, used in `bethe_prefactor_of_cubic_shell`)" },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card 2026-12-15 (\"Also add a proposition block\", thread \"Prove the photon mode norm 1/(2ω)\", issue #14607). Lean module `QOU.StandardModel.PhotonModeNorm`: `ladder_comm`, `four_omega_sq_vacuum_variance`, `two_omega_vacuum_variance`, `four_vacuum_momentum_variance`, `four_vacuum_energy`, `bethe_prefactor_assembly_cleared`, `bethe_prefactor_assembly`, `bethe_prefactor_of_cubic_shell` (with `QOU.StandardModel.PhotonModeLatticeTrace.three_avg_zz`). Archimedean steps: `QOU.Archimedean.PhotonModeDensityHeat.heat_transform_mode_density`, `QOU.Archimedean.PhotonModeDensityLatticeCLT.lattice_return_matches_mode_density` (with `LatticeLocalCLT.tendsto_lattice_local_clt`), `QOU.Archimedean.PhotonBethePrefactorBridge.bethe_prefactor_of_bridge`. Open premise: the photon mode density is ω²/(2π²) at small ω (Karamata converse plus bean qou-joo1). Sorry-free; axioms propext, Classical.choice, Quot.sound. Preregistered probe `computations/probes/photon_mode_norm/`.",
    },
  ],
});
