import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nine-strand-conditional-discharge",
  title:
    "Neutral lepton-pair modular cancellation, torus-cut boundary partial trace, Gaussian regulator commensurability, and fifteen-strand mirror-doublet reduction",
  lean: {
    ref: "qou:QOU.Nuclear.NineStrandConditionalDischarge.nine_strand_conditional_discharge_full_package",
    validation: "not_checked",
  },
  uses: [
    "def:aether-parameter",
    "def:bar-involution",
    "def:braid-group",
    "def:antineutrino-knot",
    "prop:borromean-two-photon-factorisation",
    "prop:brunnian-property-of-borromean",
    "prop:gamma-gamma-two-nucleon-tower-vertex",
  ],
  proofs: ["prf:nine-strand-conditional-discharge"],
  cites: [
    "jones1987",
    "wenzl1988",
    "jimbo1986",
    "schwinger1948",
    "thurston1978",
    "faddeev1995",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/qbeta/qbeta_nine_strand_stinespring_volume_probe.py",
    witness: "computations/qbeta/qbeta-nine-strand-stinespring-volume.witness.json",
    status: "verified",
  },
  tags: [
    "beta-decay",
    "nine-strand",
    "pair-production",
    "kms-state",
    "stinespring-channel",
    "borromean",
    "kirchhoff",
    "schwinger",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated (owner card 2026-12-11, \"Apply all\"): item 5 now defines V_lo and V_hi (borromeanLeibnizLo3/Hi3, the three-pair rational bounds on 8G); item 7 states the unconditional reduction Q_beta(3H) = Q_beta(n) - Delta E_Coul and makes the value 2 Lambda L(q) - Delta E_Coul conditional on the energy-balance postulate C9-H (NineStrandEnergyBalance), as the Lean assumes.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Standing rule 2: the energy balance (C9-H, Lean instance NineStrandEnergyBalance mn mp me 0 dF, a hypothesis of the whole package) is now stated in the setting, and item 7's last equality names it. Rule 3: the rational q-window chain of item 5 moves to a remark; main made the same move independently (rem:nine-strand-conditional-discharge-comparison, Lean c9_lambda_scale_hierarchy_rat), so in the merge with main (2026-12-11) the drain branch's duplicate rem:nine-strand-scale-window was retired to fsh-guts and the pointer now names main's remark.",
    },
    {
      kind: "caveat",
      date: "2026-12-03",
      body:
        "Reductions, not discharges. The nine-strand Q_beta stays conditional on C9-F, C9-H and C9-Lambda. Statement 2 assumes the balance postulate `NineStrandEnergyBalance` and identifies the pre-split six-strand sector with the identity braid; with `E_Omega = 0` written in, that balance is C9-H itself (`bflp_torus_cut_partial_trace_commRing`, `nine_strand_conditional_discharge_package`). Statement 1 grades the quark sector by up-strand count and the lepton sector by lepton number; one grading for every sector gives `+654 %`. Statement 3 proves `W_L = V_0^2 V_1` is not an isometry for `q > 1`, so `Z_L = 1` is a Gram-trace normalisation. C9-Lambda (`WeylBalancedFiniteQDilogScale`) has no instance; the ruled tower `E_0` gives `+12.8 %`.",
      see: "https://github.com/litlfred/qou/issues/10846",
    },
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Issue #10846 (working nine-strand conjectures C9-F, C9-H, and C9-Lambda Gaussian commensurability + 15-strand tritium mirror-doublet reduction). All seven statements are proved (`0 sorry`, `[CommRing R]`, `[IsStrictOrderedRing S]`, `0` transcendental tokens outside `QOU/Transcendental/`) in `QOU/Nuclear/NineStrandConditionalDischarge.lean`. " +
        "1. C9-F & C9-H reduced (not discharged; see the 2026-12-03 caveat) without non-unitary Markov-trace contradiction: `partial_tau_boundary_weight_drop` (`PartialTauBoundaryWeightDrop`) proves `chi_{(2,1)}(Delta_3) = 0` on `(2,1)` and applies `OpenStrandTraceUniqueness.tracial_eq_smul_trace` to force the unweighted post-tau module trace (`K_lep = I`, `f_lep X = X.trace`) on colour-singlet leptons while confined quarks retain the non-tracial pre-tau ribbon weight `K_q = diag(q, q^-1)`, eliminating the 2-bit post-hoc closure choice in `C9-F`; `neutral_lepton_pair_kms_weight_eq_one` proves `kmsChargeWeight q (1 + (-1)) = 1` and `kWeight q 3 6 = 1`, while `bflp_torus_cut_partial_trace_commRing` (Balasubramanian-Fliss-Leigh-Parrikar 2017 torus-cut bipartition) proves `tr_B(K_A (x) U_B rho_0 U_B^T) = K_A` for every orthogonal/isometric boundary operator `U_B^T U_B = 1`, instantiating `LeptonClosure 1 1` and `NineStrandHopfQuantum` (`E_Omega = 0`) simultaneously. " +
        "2. C9-Lambda Gaussian commensurability & Weyl-balanced G_q^sinh parity (`0` circular I_9): `gaussian_torus_and_octahedral_commensurability_commRing` and `gaussian_eisenstein_quadratic_disjoint_rat` prove over `Q` that `S^3 \\ B_3` (`8 D_2(i) = 8G`) and the square Hopf torus `C / Z[i]` (`det = 1`) live over `Q(i)` (`Delta = -4`), quadratically disjoint from Eisenstein `Q(sqrt(-3))` (`Delta = -3`, `V_tet = 1.01494`). `weyl_balanced_gq_sinh_bar_even_commRing` proves `u <-> u^-1` bar-evenness of `G_q^sinh`. At `85 dps` on the proton pin (`qbeta-nine-strand-stinespring-volume.witness.json`), `2 sinh(tau/2)`-normalized `G_q^sinh = 0.91615417` gives `Q_{beta^-}(n) = 0.78156011 MeV` (`-0.0989%`, conditional on `WeylBalancedFiniteQDilogScale`), `m_n = 939.564648 MeV` (`-0.823 ppm`), and `Delta m_{np} = 1.292559 MeV` (`-598.0 ppm`), whereas unshifted `PExp` is refuted (`+4.45%` to `+10.04%`, modulus `+7.27%`/`+7.42%`). " +
        "3. Fifteen-strand `3H -> 3He + e^- + bar{nu}_e` mirror-doublet theorem (`fifteen_strand_tritium_qbeta_reduction`): under charge symmetry `chi_pp = chi_nn` on `K_3`, `Delta B_{strong+Tellegen} = 0` cancels identically, reducing `Q_{beta^-}(3H)` to `Q_{beta^-}(n) - Delta E_Coul(3He - 3H)` (`Q_{beta^-}(3H) = Q_{beta^-}(n) - (B(3H) - B(3He))` is kinematic, so the AME mirror split `0.763755 MeV`, giving `0.017805 MeV`, only restates the neutron row; scored on the production derived Coulomb at cell c = 1 `0.948167 MeV`: `-0.166607 MeV`, i.e. tritium predicted stable; with the owner-tapped cell c = q_0^2 (PR #11344) `0.769583 MeV`: `+0.011977 MeV`; `0.023730 MeV` [`+27.64%`] at `d_Bor` blob `0.75783 MeV`, and `0.046353 MeV` at `FccDiscretePoissonCoulomb` `0.735207 MeV` for `a_grid = lambda_bar_pi`; conditional on `StrongChargeSymmetryK3` (`chi_pp = chi_nn`), owner card 2026-12-04).",
    },
  ],
});
