import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-adelic-split",
  title: "The adelic split of ζ: the q-tower at the finite places, one cut at the real place",
  interprets: "conj:classical-riemann-hypothesis",
  lean: {
    ref: "qou:QOU.Transcendental.Zeta.ArchimedeanExpCut.dpCut_contains_of_hasSum",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body: "Proved modules backing this remark: ZetaFiniteAdelic.FiniteAdelicZetaData (finiteAdelicZetaData, euler_quotient), QOU.Transcendental.Zeta.PadicZetaKummer, QOU.Core.LawvereCut, QOU.Core.BracketCut, QOU.Transcendental.Zeta.ArchimedeanExpCut (dpCut_contains_of_hasSum, located_dpCut, exp_mem_dpCut), QOU.Transcendental.Zeta.ArchimedeanGammaCut (logGamma_mem_gammaCut, located_gammaCut), and MathlibExt.BostConnesHecke (PR #11424).",
    },
  ],
  uses: ["conj:classical-riemann-hypothesis", "rem:rh-kummer-padic-lim1"],
  cites: ["tate1967", "washington1997", "bost-connes1995"],
  tags: ["riemann-hypothesis", "adeles", "transcendental-strangulation", "located-cut", "divided-powers"],
});
