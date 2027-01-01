import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-gamow-teller-selection",
  lean: {
    ref: "qou:QOU.Nuclear.FccGamowTellerSelection.fcc_gamow_teller_selection_package",
  },
  title:
    "Discrete $\\Lambda_{\\mathrm{FCC}}$ beta-selection rules, parity orthogonality, the $K_3$ mirror-doublet $\\lvert M_{\\mathrm{F}}\\rvert^2 = 1$, $\\lvert M_{\\mathrm{GT}}\\rvert^2 = 3$ quartet, and Mayer--Jensen open-subshell pair bounds",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "prop:framing-spin-orbit-belt-scale",
    "meqou-foundations:prop:independent-product-single-site-flip-factorisation",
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
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Gamow–Teller sector classifier labels (Lean constructor names → plain labels in the prose): `superallowedMirror` → *superallowed mirror*, `mirrorHalf` → *mirror half*, `superallowed00` → *superallowed 0⁺→0⁺*, `allowedGT` → *allowed Gamow–Teller*, `allowedIntraShell` → *allowed intra-shell*, `spinOrbitBeltCrossed` → *spin–orbit belt crossed*, `firstForbiddenUnique` → *first-forbidden unique*, `firstForbiddenNonUnique` → *first-forbidden non-unique*, `firstForbiddenParityFlip` → *first-forbidden parity flip*." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Formalised under milestone qou-10v9 / qou-2tzh in QOU/Nuclear/FccGamowTellerSelection.lean (fcc_gamow_teller_selection_package: 0 sorry, 0 custom axioms, 0 Real/Complex, 0 [Field], 0 field_simp) and verified at 85 dps in computations/probes/fcc_gamow_teller_halflife_selection_probe.py.",
    },
  ],
});
