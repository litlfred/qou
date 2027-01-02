import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wigner-spin-isospin-singlet",
  title: "The four-nucleon spin-isospin singlet: $\\dim \\Lambda^4(K^2 \\otimes K^2) = 1$",
  lean: { ref: "qou:QOU.BraidsAndKnots.wigner_spin_isospin_singlet" },
  proofs: ["prf:wigner-spin-isospin-singlet"],
  cites: ["wigner1937"],
  tags: ["wigner-su4", "spin-isospin", "exterior-power", "magic-shell", "helium-4"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Split out of conj:wigner-su4-from-spin-isospin (issue #14953, PR #14954). Owner card tap 17:42:52Z 2026-12-15, verbatim option \"Containment, prove A=4\" on \"Fix Wigner SU(4) from spin-isospin, which says SU(4) = SU(2)×SU(2)?\" (thread \"Pull back the SM and eightfold-way conjectures\"). Lean: `QOU.BraidsAndKnots.wigner_spin_isospin_singlet` bundles `spinIsospinState_card`, `wigner_a_four_antisymmetric_singlet` and `wigner_pauli_exclusion_gt_four`.",
    },
  ],
});
