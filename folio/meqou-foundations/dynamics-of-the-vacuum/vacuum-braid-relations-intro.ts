import { prose } from "../../schema/builders";

export default prose({
  label: "sec:vacuum-braid-relations-intro",
  uses: ["prop:hecke-relations-from-braiding"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-13 algebraic nonlocality, contextuality, and spinor Yang-Baxter braiding (#22043): added strictly particle-free Vol 1 summary of Mermin +1 = -1 / M_3^2 = 4 vs 4, Peres-Mermin 3x3 row-vs-column parity and state-independent chi_KS = 6, and anticommuting skew-involution YBE R_12 R_23 R_12 = R_23 R_12 R_23 = 2(M_12 + M_23) with R^4 = -I, R^8 = +I, C = 1, and tau_3 = 1 (14 Lean theorems, dual-engine max_rel_err 2.86e-120, 0 fits, 0 fake retirements; empirical benchmarks Pan+2000, Opt. Express 2024 +3.85 sigma, Kirchmair+2009 +36.50 sigma documented in audit).",
      see: "docs/audits/2026-12-30-vol1234-wave13-d4-oklo-ghz-ftable-closures.md",
    },
  ],
});
