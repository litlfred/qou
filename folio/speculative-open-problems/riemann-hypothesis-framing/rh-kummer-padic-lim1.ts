import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-kummer-padic-lim1",
  title: "Kummer congruences and the integral lim¹ room",
  interprets: "conj:classical-riemann-hypothesis",
  lean: {
    ref: "qou:QOU.Transcendental.Zeta.PadicZetaKummer.uniformContinuous_padicZeta",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body: "Proved modules backing this remark: MathlibExt.QuantumModularTower, MathlibExt.TowerMittagLeffler (PR #11484: rational lim¹ vanishes by finite-dimensional Mittag-Leffler), KummerTower.kummer_compatible, MathlibExt.KummerLevels, rational_limit_iff_shift, MathlibExt.KummerAdams.kummerCongruence, MathlibExt.PadicZetaKummer.padicNorm_zetaReg_weight_sub_le, QOU.Transcendental.Zeta.PadicZetaKummer (uniformContinuous_padicZeta, padicZeta_natCast, padicZeta_unique, zetaReg_eq_riemannZeta), and QOU.Transcendental.Zeta.HasseConvergence.",
    },
  ],
  uses: ["conj:classical-riemann-hypothesis"],
  cites: ["washington1997", "calegari2005", "beukers2008"],
  tags: ["riemann-hypothesis", "p-adic", "lim1", "kummer"],
});
