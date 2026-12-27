import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `eos_borromean_cfl` is a definition of a proposition stating the energy-density and pressure formulas over an assumed context, not a theorem; neither the formulas nor the speed-of-sound and pressure-ratio consequences are derived." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "rem:eos-borromean-cfl",
  renamedFrom: ["prop:eos-borromean-cfl"],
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
  lean: { ref: "qou:QOU.Observations.EosBorromeanCfl.fermi_gas_sound_speed",
    validation: "not_checked",
  },
  uses: ["rem:borromean-hopf-energy-crossover"],
});
