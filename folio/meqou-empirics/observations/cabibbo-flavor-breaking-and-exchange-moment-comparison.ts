import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cabibbo-flavor-breaking-and-exchange-moment-comparison",
  title:
    "Zero-parameter $\\mathrm{SU}(3)_F$ Ademollo--Gatto Cabibbo enhancement, downstream superallowed $\\mathcal{F}t$, and two-body Siegert--Miyazawa resolution of the $\\mu_p/\\mu_n$ versus $g_A^{(0)}$ tension",
  interprets: "meqou-standard-model:prop:cabibbo-flavor-breaking-and-exchange-moment",
  uses: [
    "meqou-standard-model:prop:cabibbo-flavor-breaking-and-exchange-moment",
    "meqou-standard-model:prop:meson-octet-decomposition",
    "meqou-standard-model:prop:magnetic-axial-joint-closure",
    "meqou-standard-model:rem:magnetic-axial-g-tension",
    "meqou-standard-model:prop:borromean-diquark-quadrupole-split",
  ],
  cites: [
    "ademollo-gatto1964",
    "cabibbo1963",
    "gellmannoakesrenner1968",
    "siegert1937",
    "miyazawa1951",
    "hardy-towner2020",
    "flag2024",
    "pdg2024",
    "codata2022",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/cabibbo_flavor_breaking_and_exchange_moment_probe.py",
    witness:
      "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "cabibbo",
    "ademollo-gatto",
    "su3-flavor",
    "magnetic-moment",
    "exchange-current",
    "beta-decay",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "85-dps proton-anchored comparison witness (`computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64) packaging the conditional hypothesis classes `WeakAxialDepletionClass` and `CabibboFlavorBreakingAndExchangeMomentClass` (`QOU/StandardModel/CabibboFlavorBreakingAndExchangeMagneticMoment.lean` and `ident:cabibbo-flavor-breaking-and-exchange-moment`) for bean `qou-ac7c`: zero-parameter Ademollo-Gatto `q`-octet Cayley dressing shifts `|V_us|` from `0.20357` (`-9.245%`, `-24.40σ`) to `0.22225` (`-0.920%`, `-2.43σ`, `10.05x` reduction) and `|V_ud|` from `0.97906` (`+0.547%`) to `0.97499` (`+0.129%`, `4.23x` reduction), improving inner-radiative superallowed `Ft` from `3038.50 s` (`-1.10%`) to `3063.92 s` (`-0.27%`, `4.05x` reduction); simultaneously, the two-body `(2,1)`-depleted Miyazawa pion-range current shifts `mu_p/mu_n` from `-1.49292` (`-2.262%`) to `-1.46127` (`-0.0937%`, `24.15x` reduction vs CODATA 2022, with pure-`q` `H_3(q)` diquark pole companion `-1.46238` at `-0.1703%`) while leaving `g_A^(0)(q_0) = 1.25450` (`-0.673%` vs FLAG 2024) strictly invariant.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-8 integration of PR #21968 (QOU.StandardModel.KaonKl3AdemolloGattoAndFirstRowUnitarityBridge; " +
        "witness kaon-kl3-ademollo-gatto-and-first-row-unitarity.witness.json): exact O(delta^2) " +
        "Ademollo-Gatto cancellation (1-loop f_+(0) = 0.9771), Callan-Treiman (+0.86 sigma), and " +
        "#21826 Gorchtein Q_1 delta_NS reducing 0+->0+ + K_l2 tension to -0.71 sigma while isolating " +
        "the +2.56 sigma internal K_l2 - K_l3 discrepancy.",
    },
  ],
});
