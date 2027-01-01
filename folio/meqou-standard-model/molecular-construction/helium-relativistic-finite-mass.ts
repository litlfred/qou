import { remark } from "../../schema/builders";

export default remark({
  label: "rem:helium-relativistic-finite-mass",
  title: "Helium ionisation energy with finite nuclear mass and order-α² terms",
  tags: ["helium", "two-electron", "breit-pauli", "fine-structure", "finite-mass", "comparison"],
  cites: ["hylleraas1929", "pekeris1959", "bethesalpeter1957", "kandula2010", "fang2023helium", "codata2022"],
  uses: ["prop:helium-scale-balance", "rem:helium-hylleraas-convergence"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: Probe: `computations/probes/helium_breit_pauli/` (preregistered; findings, witness and comparison alongside)." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card 2026-12-15 (\"Finite mass + alpha^2 terms\"), thread \"Derive the Lamb 11/24 and helium\". The one-body alpha^2 operators come from the Dirac-Coulomb reduction of the Bohr/Zeeman thread (QOU/Observations/DiracCoulombReduction.lean, branch claude/dirac-coulomb-fine-structure-2026-12-15, not yet on main). The magnetic (Breit) terms come from transverse photon exchange and are reported apart pending an owner ruling under the 2026-11-16 no-virtual-photon ruling. Probe: computations/probes/helium_breit_pauli/ (preregistered).",
    },
  ],
});
