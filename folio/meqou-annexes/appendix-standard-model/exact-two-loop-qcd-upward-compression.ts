import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exact-two-loop-qcd-upward-compression",
  title:
    "Two-loop colour beta cascade, exact inverse-coupling potential, and upward asymptotic-freedom compression",
  lean: {
    ref: "qou:QOU.StandardModel.StrongCouplingBetaCascade.strong_coupling_beta_cascade_master",
    validation: "leanok",
  },
  proofs: ["prf:exact-two-loop-qcd-upward-compression"],
  tracking: ["qou-nm1o"],
  uses: [
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:gauge-action-groupoid",
  ],
  cites: [
    "caswell1974",
    "chetyrkin-kniehl-steinhauser1997",
    "gross-wilczek1973",
    "politzer1973",
    "jones1974",
    "gardi-grunberg-karliner1998",
    "vanritbergen-vermaseren-larin1997",
    "czakon2005",
    "pdg2024",
  ],
  tags: [
    "appendix",
    "standard-model",
    "strong-coupling",
    "renormalization-group",
    "asymptotic-freedom",
  ],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/strong_coupling_upward_rg_probe.py",
    witness:
      "computations/standard_model/strong-coupling-upward-rg-audit.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 19:00:57Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ), option \"Show the P2 arms, list every rung\": the corpus charm and bottom thresholds of the published strong coupling are read at the P2 boundary M_U (m_c 1.3381, m_b 5.5479 GeV), not at the retired window point k = 7 (F19, a selection by miss); alpha_s(M_Z) 0.11824 -> 0.11749 at four loops. Old text in fsh-guts/retired-blocks/charm-bottom-window-2027-01-02/." },
    { kind: "caveat", date: "2026-12-23", body: "RT-3 pass 32 (owner card 2026-12-23, \"Fix all 43, one PR\"): the two-loop upward step is corrected to $-11$ (RunDec hep-ph/0004189 eqs. 19-20: $\\alpha_s^{(N_f-1)} = \\alpha_s^{(N_f)}(1 + \\tfrac{11}{72}(\\alpha_s/\\pi)^2)$) in the statement, the proof and the Lean. The producer `computations/standard_model/strong_coupling_upward_rg_probe.py` still applies the decoupling factor upward with the old sign (2-loop and 3-loop terms), so the empirical numbers in this block were computed with the wrong sign. Owner card 2026-12-23, \"Fix both, report the miss\": the producer now applies the corrected step (2-loop and 3-loop terms) and the numbers here are recomputed from its witness. The dressed two-loop $\\alpha_s(M_Z) = 0.11707$ lies $1.03\\sigma$ below $0.1180 \\pm 0.0009$; the producer reports this comparison and no longer asserts agreement within $1\\sigma$." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Wave-6 Sector 2 (bean qou-w6s2; Sector III Ops #3, #11-#13): algebraic beta cascade, 2/23 heavy-quark threshold suppression, upward relative/quadratic uncertainty compression, and [3]_q + (1 - q^{-2}) = q^2 + 2 Type-B reflection identity formalized at Stage T2 over [CommRing R] in QOU/StandardModel/StrongCouplingBetaCascade.lean (strong_coupling_beta_cascade_master, cks_two_loop_upward_matching_diff; 0 sorry, 0 Matrix, 0 [Field], 0 Real). Single Archimedean derivative step HasDerivAt (fun x => x - r * Real.log (1 + x / r)) (u / (u + r)) u formalized in Stage-T5 QOU/Transcendental/StandardModel/QCDTwoLoopExactIntegralReal.lean (qcdTwoLoopExactPotential_hasDerivAt, per-theorem debt = 0). Backed by 85-dps zero-float64 closed-form Lambert-W_{-1} witness computations/standard_model/strong-coupling-upward-rg-audit.witness.json (computations/standard_model/strong_coupling_upward_rg_probe.py, selected = none).",
    },
    {
      kind: "caveat",
      date: "2026-12-18",
      body:
        "Lean coverage, after an independent proof-narrative-lean-equiv review returned warn. The master theorem strong_coupling_beta_cascade_master now carries every algebraic clause of items 1, 2 and 4: positivity for 0 <= N_f <= 8, the decrements 2 and 19, the CKS step (from the matching relation, a cited input, chetyrkin-kniehl-steinhauser1997), [3]_q + (1 - q^{-2}) = q^2 + 2, and the quotient form in cleared shape (dressed_scale_cleared_quotient: Lam [3]_q^2 = (q^2 + 2) m_p). In item 3 only the derivative Phi'(u) = u/(u + r) is in Lean. The integrated identity and the Lambert-W_{-1} inversion are cited (gardi-grunberg-karliner1998) and checked numerically by the 85-dps witness. They are not stated in Lean. Likewise the CKS decoupling relation of item 2 (vanishing one-loop jump, two-loop coefficient 11/72) is a cited input taken as the Lean hypothesis hmatch. Lean formalisation of the item-3 steps and of the CKS relation is tracked by bean qou-nm1o.",
    },
  ],
});
