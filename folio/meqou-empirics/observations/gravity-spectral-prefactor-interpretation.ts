import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:gravity-spectral-prefactor",
  label: "rem:gravity-spectral-prefactor-interpretation",
  title: "Newton's $G$ as the macroscopic-stratum signature of the mass functional",
  tags: [
    "gravity",
    "newton-constant",
    "universal-residue",
    "plancherel",
    "macroscopic-stratum",
    "interpretation",
  ],
  uses: ["meqou-standard-model:prop:gravity-spectral-prefactor"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-11 integration of PR #22010 (QOU.Gravity.GravitationalRedshiftShapiroBridge; " +
        "witness gravitational-redshift-and-shapiro-delay.witness.json): Pound-Rebka / GP-A / " +
        "Galileo 5-6 (380.70 ns eccentric-orbit clock modulation), Cassini 2x2 X/Ka corona plasma " +
        "cancellation (6.84e-121), Brans-Dicke omega_BD > 4.0e4, and exterior 10^-88 LPI lock; " +
        "F26 (G_N) remains explicitly open.",
    },
  ],
});
