import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electroweak-unitarity-triangle-comparison",
  title:
    "Rational $3 \\times 3$ skew-Cayley CKM unitarity, sub-$0.3\\sigma$ correlated superallowed $\\mathcal{F}t^\\star$, free-neutron $\\tau_n^\\star$, and scheme-separated two-coupling Georgi--Quinn--Weinberg running",
  interprets: "meqou-standard-model:thm:electroweak-unitarity-triangle-and-weinberg-rg",
  uses: [
    "meqou-standard-model:thm:electroweak-unitarity-triangle-and-weinberg-rg",
    "meqou-standard-model:prop:meson-octet-decomposition",
    "meqou-standard-model:prop:magnetic-axial-joint-closure",
    "meqou-standard-model:rem:magnetic-axial-g-tension",
    "meqou-standard-model:conj:weinberg-angle-categorical",
  ],
  cites: [
    "kobayashi-maskawa1973",
    "gellmannoakesrenner1968",
    "georgi-quinn-weinberg1974",
    "sirlin1980",
    "marciano-sirlin2006",
    "hardy-towner2020",
    "flag2024",
    "pdg2024",
    "cirigliano-et-al2022",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/electroweak_unitarity_triangle_probe.py",
    witness:
      "computations/standard_model/electroweak-unitarity-triangle.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "ckm-unitarity",
    "cayley-transform",
    "weinberg-angle",
    "renormalization-group",
    "beta-decay",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-anchored comparison witness (`computations/standard_model/electroweak-unitarity-triangle.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64) packaging the conditional hypothesis `ElectroweakTriangleAndWeinbergRGClass` (`QOU/StandardModel/ElectroweakTriangleAndWeinbergRG.lean` and `ident:electroweak-unitarity-triangle-and-weinberg-rg`) for Wave-4 Phase 1A bean `qou-w4e2` (`RT-02` & `RT-03`): full `3 x 3` rational skew-Cayley CKM unitarity with nearest-neighbor Artin cascade `(a^*, 0, c^*)` gives `|V_ud^*| = 0.974365` (`+0.0652%`), `|V_us^*| = 0.224920` (`+0.2721%`, `+0.718 sigma`, `33.96x` reduction vs bare), `|V_cb^*| = 0.042660` (`+1.089%` vs inclusive PDG 2024), and `|V_ub^*| = 0.004862`; coupling `|V_ud^*|` with the zero-fit inner gamma-W box `Delta_R^V(q_0) = 0.023138` moves superallowed `Ft^*` from `3043.05 s` (`-0.951%`) to `3072.445 s` (`+0.0057%`, `+0.243 sigma`, `166.7x` reduction) and correlated `q`-CG free-neutron `tau_n^*` to `882.65 s` (`+0.484%`), while projective two-coupling Georgi-Quinn-Weinberg running eliminates external `alpha_EM(M_Z)` and strictly separates on-shell `0.223474` (`+0.122%`) from MS-bar `sin^2 theta_W(M_Z)` (`0.23239` Route A, `[0.22710, 0.23531]` Route B, logging the exact 1-loop minimal-SM desert `alpha_s(M_Z) < 1/13` undershoot).",
    },
  ],
});
