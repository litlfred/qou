import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-gamow-teller-selection",
  lean: {
    ref: "qou:QOU.Nuclear.FccGamowTellerSelection.fcc_gamow_teller_selection_package",
  },
  title:
    "Discrete $\\Lambda_{\\mathrm{FCC}}$ beta-selection rules, parity orthogonality, the $K_3$ mirror-doublet $\\lvert M_{\\mathrm{F}}\\rvert^2 = 1$, $\\lvert M_{\\mathrm{GT}}\\rvert^2 = 3$ quartet, and Mayer--Jensen open-subshell pair bounds",
  uses: [
    "def:quantum-observable-universe",
    "prop:framing-spin-orbit-belt-scale",
    "prop:branching-qvalue-factorization",
  ],
  cites: [
    "wigner1937",
    "mayer1949",
    "haxel-jensen-suess1949",
    "behrens-buhring1982",
  ],
  proofs: ["prf:fcc-gamow-teller-selection"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/fcc_gamow_teller_halflife_selection_probe.py",
    witness:
      "computations/probes/fcc-gamow-teller-halflife-selection-probe.witness.json",
    status: "verified",
  },
  tags: [
    "beta-decay",
    "gamow-teller",
    "selection-rules",
    "parity",
    "magic-numbers",
    "mayer-jensen",
    "tritium",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Formalised under milestone qou-10v9 / qou-2tzh in QOU/Nuclear/FccGamowTellerSelection.lean (fcc_gamow_teller_selection_package: 0 sorry, 0 custom axioms, 0 Real/Complex, 0 [Field], 0 field_simp) and verified at 85 dps in computations/probes/fcc_gamow_teller_halflife_selection_probe.py.",
    },
  ],
});
