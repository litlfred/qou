import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:qcd-running-alpha-s-cks-and-r-ratio",
  title:
    "Algebraic identities for entered perturbative QCD $\\beta$-coefficients, CKS matching factors, and parton $R(s)$ sums",
  lean: {
    ref: "qou:QOU.StandardModel.QCDRunningAlphaSAndRRatioBridge.qcd_running_alpha_s_cks_and_r_ratio_package",
    validation: "leanok",
  },
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/qcd_running_alpha_s_and_r_ratio_bridge_probe.py",
    witness: [
      "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json",
    ],
  },
  uses: [
    "meqou-geometry-and-mass:prop:braid-jones-ratio-writhe-and-gram-invariance",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "gross-wilczek1973",
    "politzer1973",
    "chetyrkin-kniehl-steinhauser1997",
    "broadhurst-kataev-tarasov1993",
  ],
  proofs: ["prf:qcd-running-alpha-s-cks-and-r-ratio"],
  tags: [
    "qcd-running",
    "asymptotic-freedom",
    "banks-zaks",
    "cks-matching",
    "r-ratio",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over `ℤ` and any strict linearly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/StandardModel/QCDRunningAlphaSAndRRatioBridge.lean` (`qcd_running_alpha_s_cks_and_r_ratio_package`). Certified 85-dps 4-loop running and PDG 2024 / BES / CLEO / PETRA comparison live in `rem:qcd-running-alpha-s-cks-and-r-ratio-comparison`.",
    },
  ],
});
