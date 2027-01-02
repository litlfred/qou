import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge",
  lean: {
    ref: "qou:QOU.EightfoldWay.KuperbergA2SpiderCoendAndQcdScaleBridge.eightfold_way_tensor_cube_adjoint_square_and_coend_filtration",
    validation: "leanok",
  },
  title:
    "Rank-$2$ Kuperberg $A_2$ web spider projector algebras, $\\dim_q(\\mathbf{8}) = [3]_q^2 - 1 = [2]_q[4]_q > 8$ across locally varying $q(x) > 1$ patches, baryon tensor-cube and adjoint-square decompositions, Peter--Weyl quantum Plancherel sum $[3]_q^4 + 2$, and Caswell--Jones $\\mathrm{SU}(3)_c$ beta ladders",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "prop:color-su3-from-g2",
    "thm:garside-amphichirality-and-strong-cp-vanishing",
  ],
  cites: [
    "kuperberg1996",
    "woronowicz1988",
    "caswell1974",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/sm_wall1_kuperberg_a2_spider_qcd_scale_probe.py",
    witness:
      "computations/eightfold_way/sm-wall1-kuperberg-a2-spider-qcd-scale.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:kuperberg-a2-spider-coend-and-qcd-scale-bridge"],
  tags: [
    "eightfold-way",
    "color-algebra",
    "kuperberg-spiders",
    "coend",
    "qcd-running",
    "quantum-dimension",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/KuperbergA2SpiderCoendAndQcdScaleBridge.lean`: `kuperberg_a2_spider_coherence_and_patch_positivity`, `kuperberg_end_v_vstar_and_v_v_projector_idempotents`, `eightfold_way_tensor_cube_adjoint_square_and_coend_filtration`, `su3_beta_coefficients_from_kuperberg_a2_casimirs`, and `four_threshold_log_bridge_and_kuperberg_web_scale_ratios`, with zero-instance premise carrier `KuperbergA2SpiderCoendAndQcdScalePremise`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/eightfold_way/sm-wall1-kuperberg-a2-spider-qcd-scale.witness.json` (audit: `docs/audits/2026-12-17-sm-wall1-kuperberg-a2-spider-qcd-scale.md`).",
    },
  ],
});
