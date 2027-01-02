import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lqg-adm-ashtekar-comparison",
  title:
    "QOU as the categorical resolution of ADM, Ashtekar, and Smolin--Rovelli",
  tags: [
    "loop-quantum-gravity",
    "adm",
    "ashtekar",
    "spin-network",
    "spin-foam",
    "kodama-state",
    "wheeler-dewitt",
    "barbero-immirzi",
    "comparison",
  ],
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-dirac-operator",
    "meqou-foundations:rem:rieffel-metric-quotient-faithfulness",
    "meqou-foundations:def:categorical-instanton",
    "meqou-foundations:prop:reeb-u1-chart-swap",
    "meqou-foundations:def:contact-affine-chart",
    "meqou-foundations:prop:categorical-reeb-exists",
    "meqou-foundations:ex:categorical-reeb-brings",
    "meqou-foundations:def:frobenius-hopf-aether",
    "meqou-foundations:def:adelic-base-ring",
    "meqou-foundations:prop:crossing-energy-gap",
    "meqou-annexes:conj:os-reflection-positivity-from-reeb",
  ],
  cites: [
    "ashtekar1986",
    "barbour-bertotti1982",
    "earman1989",
    "leibniz-clarke1717",
    "rovelli1995",
    "rovelli1996",
    "rovelli2004",
    "thiemann2007",
  ],
  interprets: "meqou-foundations:def:categorical-dirac-operator",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-13 F14, F26, and F30 audit (#22050): added exact F14 gravity-cell contraction S_cell = q^-1 hbar_q^2 = q^-2 K_{W,W*} (1/S_cell = 113.065 at q_0), honest F26 O(2.61) (0.417 dex) Planck-clock dilation boundary keeping G_N explicitly OPEN, and F30 8-species native replacement ledger (5/8 sub-1 percent, M_B/M_D 2.15-2.28 percent giving native f_B +0.48 percent and f_D -2.07 percent vs FLAG 2024, Q_alpha 11.7 percent open). Backed by QOU.Gravity.F14F26GravityCellAndF30NativeHadronClosureBridge and 120-dps dual-engine witness f14-f26-gravity-cell-and-f30-native-hadron-closure.witness.json (max_rel_diff 3.41e-119, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave13-d4-oklo-ghz-ftable-closures.md",
    },
  ],
});
