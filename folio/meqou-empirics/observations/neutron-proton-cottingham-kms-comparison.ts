import { remark } from "../../schema/builders";

export default remark({
  label: "rem:neutron-proton-cottingham-kms-comparison",
  title:
    "Cottingham strong-plus-electromagnetic decomposition, pion-Compton versus close-packed $D_3$ radii, and the nine-strand KMS release boundary",
  interprets: "meqou-standard-model:prop:neutron-proton-isospin-two-row-em-bridge",
  uses: [
    "meqou-standard-model:prop:neutron-proton-isospin-two-row-em-bridge",
    "meqou-standard-model:prop:neutron-qvalue-symbolic",
    "meqou-standard-model:rem:beta-decay-energy-scale",
  ],
  cites: [
    "cottingham1963",
    "borsanyi-et-al-2015",
    "geer-patureau-mirand-turaev-2009",
    "codata2022",
    "gasser-leutwyler-rusetsky-2020-epjc",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/neutron_proton_two_row_and_em_bridge_probe.py",
    witness:
      "computations/probes/neutron-proton-two-row-and-em-bridge-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "beta-decay",
    "cottingham",
    "electromagnetic-self-energy",
    "pion-compton",
    "nine-strand",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Algebraic Cottingham-plus-nine-strand energy-balance dichotomy proved over `[CommRing K]` in `QOU/Nuclear/NeutronProtonIsospinTwoRowBridge.lean` (`cottingham_kms_hopf_vs_closure_dichotomy` and `spectator_twoRow_cancels_in_kms_log_ratio`), cross-linking `QOU/Nuclear/NineStrandBetaAmplitude.lean` and `QOU/Nuclear/NineStrandConjectureReductions.lean` (`#10846`). Numerical values certified to 85 decimal digits (`q0Anchor = 'proton'`) in `computations/probes/neutron-proton-two-row-and-em-bridge-probe.witness.json` across beans `qou-v3oz`, `qou-mbfv`, `qou-az9l`, and `qou-xwur`.",
    },
  ],
});
