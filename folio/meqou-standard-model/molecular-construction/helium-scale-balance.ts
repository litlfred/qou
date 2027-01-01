import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:helium-scale-balance",
  title: "Helium ground state from the two-electron scale balance",
  tags: ["helium", "two-electron", "scale-balance", "green-function", "virial", "ring-level"],
  cites: ["hylleraas1929"],
  lean: {
    ref: "qou:QOU.Observations.HeliumHartree.helium_hartree",
    validation: "leanok",
  },
  uses: ["prop:rydberg-scale-balance", "meqou-geometry-and-mass:prop:discrete-quantum-pressure"],
  proofs: ["prf:helium-scale-balance"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "The orbital integrals and Newton's shell theorem are proved (`map_norm_newton`, `orbital_repulsion`, `helium_hartree`), so the Lean no longer starts from the moments. The ring-level statement `helium_scale_balance_statement` remains as the algebraic part.",
    },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card 2026-12-15 (\"Propagator + helium, then Hylleraas\"), thread \"Derive the Lamb 11/24 and helium\". Conditional on the like-charge extension of the named hypothesis PressureGreenCoulomb (two electrons repel through the same Green function, sign +), in three dimensions, both electrons in one symmetric 1s orbital (spin singlet). The reduction of J to radial moments is the shell theorem; the Lean starts from the moments.",
    },
  ],
});
