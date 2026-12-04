import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-where-analysis-enters",
  title: "Where analysis enters the continuation of the zeta function",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
  ],
  lean: {
    ref: "qou:QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationInputs.continuation",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner question (thread \"Map algebraic routes into RH\", 2026-12-04): do we need analysis for analytic continuation, and exactly where? Owner picked all three follow-ups; this is the analysis-boundary one. The analytic inputs are the fields of ContinuationInputs; standardInputs fills them from Mathlib. Sorry-free." },
    { kind: "status", date: "2026-12-04", body: "Owner card \"Add the T1–T2 links\" (standing rule, all three) and owner ruling \"prove theorems in lean here .... formalize conjectures\". Added the T1–T2 paragraph: Mellin (theorem), Rohrlich–Lang (named conjecture RohrlichLangConjecture, never assumed), Gross–Koblitz (quadratic case up to sign proved in MathlibExt.MoritaGamma; general formula a cited class)." },
    { kind: "status", date: "2026-12-04", body: "Owner \"keep going\". Gauss multiplication formula proved for all n ≥ 1 (QOU.Transcendental.Zeta.GammaMultiplication.gauss_multiplication; Bohr–Mollerup + identity theorem; constant from ∏(1−ζ^k) = n in MathlibExt.RootsOfUnityProduct). GaussMultiplicationFormula is now a theorem, and isAlgebraic_gammaMonomialValue_of_standardGen covers all four generators. No sorry; axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-04", body: "Owner card \"Cite known cases\" for Rohrlich–Lang. QOU.Transcendental.Zeta.GammaKnownCases: cited classes ChudnovskyOneThird/OneFourth, NesterenkoQuarter/Third, GrinspanFifths, WolfartWustholzBeta (ABP 2004 docstring only). Proved from them: Rohrlich–Lang for denominators 1, 2, 3, 4, 6 (rohrlichLangDenominator_of_mem) and on Beta monomials (rohrlichLang_betaMonomial). Gap: denominators 5 and 12 need joint independence that is open. No sorry; axioms propext, Classical.choice, Quot.sound." },
  ],
  cites: ["hasse1930", "sondow1994", "lang1978-distributions", "kontsevich-zagier2001", "gross-koblitz1979", "chudnovsky1984-contributions", "nesterenko1996", "wolfart-wustholz1985", "grinspan2002", "waldschmidt2006-periods", "waldschmidt2004-open-diophantine", "anderson-brownawell-papanikolas2004"],
  tags: ["riemann-hypothesis", "analytic-continuation", "hasse-series", "non-analytic"],
});
