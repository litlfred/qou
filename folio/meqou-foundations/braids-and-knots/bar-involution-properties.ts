import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bar-involution-properties",
  interprets: "def:bar-involution",
  title:
    "Bar-involution: the $P_{\\mathrm{avg}}$ / $P_{\\mathrm{skew}}$ canonical projections and the QOU bar-type classification",
  uses: [
    "def:bar-involution",
    "def:categorical-q-reeb-flow",
  ],
  tags: [
    "lean-infrastructure",
    "bar-invariance",
    "categorical-action",
    "notation",
    "classification",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 General Tower Pillar T5 integration (PR #22124; top-down exhaustion over [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R], 15 Lean theorems, zero 3+1D assumptions up front): complete Cl(1,d) and Bott mod-8 spinor reality/chirality classification across d = 1..9, odd-vs-even anomaly polygon opposite-weight trace dichotomy, Alvarez-Gaume-Witten pure gravitational anomaly parity 4 | (D+2) iff D mod 4 = 2, and unique selection of d = 3 (D = 4).",
    },
  ],
});
