import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-plancherel-asymptotic-skeleton",
  renamedFrom: ["conj:q-plancherel-asymptotic-skeleton", "prop:q-plancherel-asymptotic-skeleton"],
  title: "The limit shape of the $q$-Plancherel measure $\\mathbb{M}_{n,q}$ for $q \\neq 1$",
  lean: { ref: "qou:QOU.QPlancherelProcess.limit_shape", validation: "leanok" },
  proofs: ["prf:q-plancherel-asymptotic-skeleton"],
  tracking: ["qou-qpl2"],
  cites: [
    "vershik-kerov1977",
    "biane1998",
    "feray-meliot2012",
    "dolega-feray2014",
    "dolega-sniady2018",
    "biane2000",
    "vershik-kerov1977-plancherel",
  ],
  tags: [
    "causal-fermion-systems",
    "plancherel",
    "asymptotic-plancherel",
    "kerov-vershik",
    "wedderburn-weight",
    "thoma-simplex",
  ],
  uses: ["meqou-standard-model:prop:molien-weight-probability", "meqou-geometry-and-mass:prop:q-plancherel-measure-conjugation-identities", "meqou-geometry-and-mass:thm:q-plancherel-row-column-concentration"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". Kind conjecture -> theorem. Clause 3 is proved with the space and the maps fixed (product space, rescaled rows or columns); with both left free the clause was empty (QOU.Foundations.OnePointLimitSpace). Clause 1 is classical and cited; clause 2 is thm:q-plancherel-row-column-concentration and [feray-meliot2012] Theorem 2. The phrase on a measure on pi_GNS(H_infinity(q)) was not a defined statement and is removed. Bean qou-qpl2. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    { kind: "status", date: "2026-12-26", body: "The conjugation symmetry and the fake-degree form, checked here by computer for n ≤ 9, are proved for every n in prop:q-plancherel-identities. The law of large numbers of clause 2, cited here from Féray–Méliot, is proved with a rate in thm:q-plancherel-row-law; the Gaussian fluctuations stay cited. The two Lean modules this block pointed at (`QOU.Observations.QPlancherelAsymptoticSkeleton`, `QOU.Transcendental.QPlancherelSqrtBridge`) proved only that a sequence with an assumed bound tends to 0; the bound occurs in no source. They are in the Recycle Bin." },
    { kind: "note", date: "2026-12-23", body: "Construction history and process wording removed from the prose (bean qsb4). Former heading: \"Which weight this is, and why it changed\". Former sentences: \"So this proposition is not being restated over a new object; it is being restated over the existing fake-degree measure\"; \"each verified independently over all partitions of n ≤ 10 in the same probe. Without them the identity would be an agreement at 96 sample points; with them it is a derivation.\"; \"that family is still in production. Restating this block does not migrate …\". The two hook/content identities are Macdonald, Symmetric Functions and Hall Polynomials, I.1, Examples 2 and 3." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Molien fake-degree weight is that of `QOU.MathlibExt.MolienFakeDegreeGeneralN.molienSum`; exact-rational verification for $n = 1,\\dots,9$ ([`probes/molien_feray_meliot_bridge_probe.py`](../../../computations/probes/molien_feray_meliot_bridge_probe.py)); `molienSum_eq_qFactorial` (Lean) says $\\sum_\\lambda f^\\lambda q^{-\\kappa_\\lambda}\\dim_q(\\lambda) = [n]_q!$, and" },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body: "Owner ruling 2026-09-05, re-affirmed 2026-09-08 and 2026-11-15: the canonical Phi_k weight is Molien $f^\\lambda q^{-\\kappa_\\lambda}\\dim_q(\\lambda)/[n]_q!$; $d_q^2/D^2$ is a labelled comparison arm (bean qou-oots). Prose previously called the choice open.",
    },
    {
      kind: "note",
      body: "Two citation defects were found in the course of this and are only partly repaired. The block cited `feray2010`, which is Féray, *Stanley's formula for characters of the symmetric group* (Ann. Comb. 13(4)) — a different paper by one of the two authors, not the $q$-Plancherel one. That is corrected here to `feray-meliot2012`. Separately, the previous text stated clause 2 as a variance bound $O(1/\\sqrt{n-3})$; that expression does not occur anywhere in [`feray-meliot2012`] (all 27 sections searched), whose fluctuation result is a central limit theorem at scale $\\sqrt{n}$. Clause 2 is restated above as what that paper proves. Where the $O(1/\\sqrt{n-3})$ form came from is not established — a Féray–Śniady-style character upper bound is the plausible family and the corpus holds one (`arxiv-math-0701051v4`), but it has not been checked there, and the honest status is \"unsourced\" rather than \"wrong\".",
    },
    {
      kind: "note",
      date: "2026-11-27",
      body:
        "(Superseded 2026-12-26.) **Base-ring note superseded (bean qou-e1uf, epic qou-dk7p).** The Lean module " +
        "`lean/QOU/Observations/QPlancherelAsymptoticSkeleton.lean` no longer uses " +
        "`Real.sqrt`: the majorant is carried squared, $v_n^2 (n-3) \\le 1$, over any " +
        "Archimedean ordered field, and the conclusion is located-cut convergence " +
        "(`QOU.Core.CutLimit.ConvergesTo`). The $\\mathbb{R}$ / `Real.sqrt` / `Tendsto` " +
        "form is `QOU.Transcendental.QPlancherelSqrtBridge`, behind the transcendental " +
        "boundary. The 2026-08-07 note below records the earlier encoding.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "(Superseded 2026-12-26.) **§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`lean/QOU/Observations/QPlancherelAsymptoticSkeleton.lean` uses " +
        "`Real.sqrt`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
