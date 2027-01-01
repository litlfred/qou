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
    { kind: "status", date: "2026-12-11", body: "Lead B5 (merged-PR review, routed by Carl): can s -> 1-s be reached with one archimedean step? No: two. theta-inversion (T2, zeta-specific, theta_inversion in QOU.Transcendental.Zeta.ThetaInversion) and the zeta-independent Mellin transfer for self-dual pairs (T3, Mathlib WeakFEPair.functional_equation0, used once in QOU.Transcendental.Zeta.MellinSelfDual); the rest is algebra (QOU.Core.OneSubSymmetry over any ring; bridge to Mathlib's completedRiemannZeta in Bridges/Periods/ZetaFunctionalEquationTheta). Paragraph on s -> 1-s rewritten. Sorry-free, no axioms. RH stays open." },
    { kind: "status", date: "2026-12-04", body: "Owner question (thread \"Map algebraic routes into RH\", 2026-12-04): do we need analysis for analytic continuation, and exactly where? Owner picked all three follow-ups; this is the analysis-boundary one. The analytic inputs are the fields of ContinuationInputs; standardInputs fills them from Mathlib. Sorry-free." },
    { kind: "status", date: "2026-12-07", body: "Field (H1) restated as Sondow's bound (fundamental theorem of calculus, QOU.Transcendental.Zeta.SondowBound) plus Euler's transform (H1′, QOU.Transcendental.Core.EulerTransform); the Γ/Mellin strip bound is no longer an input to convergence, the Dirichlet-region identity or the continuation. Prose updated to match the Lean. Bean qou-rhs1; issue #12458." },
    { kind: "status", date: "2026-12-04", body: "Owner card \"Add the T1–T2 links\" (standing rule, all three) and owner ruling \"prove theorems in lean here .... formalize conjectures\". Added the T1–T2 paragraph: Mellin (theorem), Rohrlich–Lang (named conjecture RohrlichLangConjecture, never assumed), Gross–Koblitz (quadratic case up to sign proved in MathlibExt.MoritaGamma; general formula a cited class)." },
    { kind: "status", date: "2026-12-04", body: "Owner \"keep going\". Gauss multiplication formula proved for all n ≥ 1 (QOU.Transcendental.Zeta.GammaMultiplication.gauss_multiplication; Bohr–Mollerup + identity theorem; constant from ∏(1−ζ^k) = n in MathlibExt.RootsOfUnityProduct). GaussMultiplicationFormula is now a theorem, and isAlgebraic_gammaMonomialValue_of_standardGen covers all four generators. No sorry; axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-04", body: "Owner card \"Cite known cases\" for Rohrlich–Lang. QOU.Transcendental.Zeta.GammaKnownCases: cited classes ChudnovskyOneThird/OneFourth, NesterenkoQuarter/Third, GrinspanFifths, WolfartWustholzBeta (ABP 2004 docstring only). Proved from them: Rohrlich–Lang for denominators 1, 2, 3, 4, 6 (rohrlichLangDenominator_of_mem) and on Beta monomials (rohrlichLang_betaMonomial). Gap: denominators 5 and 12 need joint independence that is open. No sorry; axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-04", body: "Owner picked both archimedean reductions (Carlson and Tate local factors). Carlson paragraph added: CarlsonReduction.lean, with CarlsonTheorem cited and ZetaCarlsonType named. The naive form (zeta(-s) of exponential type) is false: not_exp_type_zeta_neg." },
    { kind: "status", date: "2026-12-04", body: "Carlson's theorem is now proved (CarlsonTheorem.lean, from Mathlib Phragmen-Lindelof), so CarlsonTheorem is a theorem, not a cited class. ZetaCarlsonType stays named: it needs a vertical-line growth bound for zeta on Re s >= 1, which Mathlib lacks." },
    { kind: "status", date: "2026-12-04", body: "ZetaCarlsonType is now proved (ZetaGrowth.lean, zetaCarlsonType, type pi/2 + 1): Abel summation bound for zeta on Re w >= 1 (Mathlib LSeries_eq_mul_integral') plus the functional equation; the disc |s| <= 1 by compactness. The Carlson reduction is unconditional: zeta_neg_eq_of_interpolation'. Sorry-free, no axioms. RH stays open." },
    { kind: "status", date: "2026-12-23", body: "Gross–Koblitz formula proved in Lean (MoritaGamma.gaussSum_eq_of_normed, QOU/Transcendental/MathlibExt/GrossKoblitz/GaussSumEqOfNormed.lean, over every complete ultrametric field over ℚ_p), replacing the cited class GrossKoblitz; owner ruling \"Do all formalization that is necessary\" (2026-12-22). Proof by Dwork's exponential." },
  ],
  cites: ["hasse1930", "sondow1994", "lang1978-distributions", "kontsevich-zagier2001", "gross-koblitz1979", "chudnovsky1984-contributions", "nesterenko1996", "wolfart-wustholz1985", "grinspan2002", "waldschmidt2006-periods", "waldschmidt2004-open-diophantine", "anderson-brownawell-papanikolas2004", "carlson1914", "boas1954", "tate1967"],
  tags: ["riemann-hypothesis", "analytic-continuation", "hasse-series", "non-analytic"],
});
