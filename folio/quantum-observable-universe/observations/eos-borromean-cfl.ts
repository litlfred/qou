import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `eos_borromean_cfl` is a definition of a proposition stating the energy-density and pressure formulas over an assumed context, not a theorem; neither the formulas nor the speed-of-sound and pressure-ratio consequences are derived." },
    { kind: "status", date: "2026-12-07", body: "The derived parts are proved sorry-free in `QOU.Observations.EosBorromeanCfl.eos_borromean_cfl`, for arbitrary real constants and in the Fermi wavenumber $k = n^{1/3}$: the derivatives of both equations of state, $c_s^2 = \\tfrac{2}{3}E_F/(M + E_F)$ without the gap, $c_s^2 \\to 2/3$ with or without the gap term, and the stiffness-ratio identity. The energy-density and pressure formulas themselves, the phase masses $M_B$, $M_D$ and the gap $\\Delta_{\\mathrm{CFL}}$ are model inputs, not consequences. The Lean ref moved from the named `def … : Prop` `QOU.Transcendental.MassTheory.eos_borromean_cfl`, which proves nothing." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:eos-borromean-cfl",
  title:
    "Equation of state: Borromean hadronic matter vs CFL quark matter",
  tags: [
    "equation-of-state",
    "pressure",
    "energy-density",
    "speed-of-sound",
    "conformal-limit",
    "neutron-star",
    "borromean",
    "CFL",
    "fermi-gas",
  ],
  lean: { ref: "qou:QOU.Observations.EosBorromeanCfl.eos_borromean_cfl",
    validation: "not_checked",
  },
  uses: ["rem:borromean-hopf-energy-crossover"],
});
