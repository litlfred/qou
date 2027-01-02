import { remark } from "../../schema/builders";

export default remark({
  label: "rem:calibration-inputs",
  title: "Calibration inputs and predictive content",
  interprets: "meqou-geometry-and-mass:def:mass-identity",
  // Earlier versions listed `conj:mass-endomorphism` in `uses[]`,
  // which transitively typed every block citing this remark as
  // downstream of an open conjecture (see
  // `docs/audits/conjecture-cones.md` "Methodology" footnote — case
  // (2) cleanup). The three-calibration discipline does **not**
  // depend on the closed-form mass endomorphism: it only needs the
  // categorical mass framework (`def:mass-identity`,
  // `prop:categorical-mass-markov`), both already provable. The
  // conjectural reference moves to prose only.
  uses: [
    "meqou-geometry-and-mass:prop:categorical-mass-markov",
    "meqou-foundations:def:categorical-action",
    "def:three-calibration-discipline",
    "meqou-foundations:def:f-bor-borromean-observable",
  ],
  tags: [
    "calibration",
    "mass",
    "prediction",
    "endomorphism",
    "substrate-parameter",
    "falsifiability",
    "fitted-input",
    "named-reading",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "The CAL-2 row, the equation solved for $q_0$ and the sentences that depend on them now use the proton ratio (owner card tap 2026-12-27 23:19:14Z, verbatim \"Fix both, merge when checks pass\", on \"Make both calibration pages say CAL 2 uses the proton?\"). The muon relation stays as the alternative pin on hold. The CODATA-2018 muon literal discussed in the 2026-09-05 note is gone from the table. No computed number changes." },
    { kind: "note", date: "2026-12-04", body: "Named reading (owner tap 2026-12-04 23:25Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMAYP92djTURCH7WfpE4ZMk4, \"Yes, as a named reading\"): the factor $a = 2$ in the proton pin is a theorem plus one named reading. Theorem: $\\mathrm{Vol}(M_V) = 2\\,\\mathrm{Vol}(4_1)$ for the mapping torus $M_V$ of the letter $V = \\sigma_1\\sigma_2^{-1}$ (algebraic half in Lean, `QOU/MassTheory/MappingTorusLetterVolume.lean`, PR #11608; $\\mathrm{Vol}(\\mathbb{H}^3/\\Gamma_V) = 2\\,\\mathrm{Vol}(4_1)$ with no hypothesis: `quotientVolume_ΓVℂ_proved`). Named reading: the pin's volume factor is the per-letter mapping-torus volume $\\mathrm{Vol}(M_V)$. No number changes; the $q^{-3}$ normaliser and the fitted $12$ are untouched." },
    { kind: "caveat", date: "2026-12-04", body: "Fitted input (owner ruling 2026-12-04, \"Label as fitted; derive later\"): the active proton pin $m_p/m_e = 2(\\mathrm{Vol}(4_1)/\\hbar_q^2)F_{\\mathrm{Bor}}(q) - 12$ carries the offset $12$ as a fitted input beside CAL-1/2/3; it is not derived (the factor $2$ and the $q^{-3}$ normaliser are asserted readings). $q_0$ keeps its value. Derivation is tracked in bean `qou-694w`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; see [rem:breit-wheeler-vertex](#rem:breit-wheeler-vertex)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([RJ canonical inner product](#meqou-geometry-and-mass:prop:rosso-jones-hecke-canonical-bilinear-form))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([symbolic Q-value](#prop:neutron-qvalue-symbolic))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([energy scale](#rem:energy-scale-planck))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Skein mass relation](#rem:skein-mass-relation))," },
    {
      kind: "caveat",
      date: "2026-09-05",
      body: "**Vintage: the CAL-2 row ($m_\\mu/m_e$) of the inputs table is CODATA 2018, not 2022** (measured 2026-09-05,\n`qou-i229`). $206.7682830 \\pm 0.0000045$ is the CODATA-**2018**\nmuon–electron mass ratio; CODATA 2022 gives $206.7682827 \\pm 0.0000046$, and\nthe substrate reads the latter from the NIST table\n(`qou_substrate.constants.MASS_RATIO_MU_E`) since 2026-08-15.\n`epistemic-status-of-calibrations` already records that this literal is 2018.\n\nThe **value is not changed here**: it is CAL-2 itself, so substituting it moves\n$q_0$ and every quantity derived from it, which is the tracked refresh in\n`qou-i229` and not a labelling fix. The discrepancy is $1.451$ ppb\n($0.065\\sigma$) — physically nothing, which is why it survived the 2026-08-15\ndrain that fixed the same literal across `computations/`.",
    },
    {
      kind: "caveat",
      date: "2026-05-25",
      body: "**Self-referential pattern in CAL-2.** The line *\"Muon mass: $m_\\mu = m_e \\times \\mathrm{Vol}(4_1)/\\hbar_q^2$ (first prediction, by construction matches calibration input)\"* is structurally tautological: CAL-2 **defines** $q_0$ as the unique real solution of $m_\\mu/m_e = \\mathrm{Vol}(4_1)/\\hbar_q^2$, so the formula matches CODATA by construction (cf. `figure-8-muon-mass-cross-check.lean:42` *\"equality by construction\"*). $\\mathrm{Vol}(4_1) = 2\\Lambda(\\pi/3)$ is genuine cohomology and $m_e(\\text{natural}) = \\mathrm{Li}_2(q^{-2})/\\hbar_q^2$ is a motivic dilog period in $q$, but the substrate $q_0$ itself remains un-derived (declined 2026-05-08; **reopened 2026-05-25**). Full analysis: [`2026-05-25-cal-2-cohomological-vs-calibration-critique.md`](../../../docs/audits/2026-05-25-cal-2-cohomological-vs-calibration-critique.md).",
      see: "https://github.com/litlfred/qou/pull/1246",
    },
    {
      kind: "caveat",
      date: "2026-05-25",
      body: "**CAL-3 parallel finding.** Sibling PR #1127 found $\\mathfrak{Q}_\\beta = |\\Delta(\\mathrm{net})| \\cdot \\mathfrak{E}_0$ is **postulated**, not derived from the canonical per-braid mass formula. The pattern of *\"calibration that's actually an open derivation\"* is not unique to CAL-2. Higher-order $\\mathfrak{Q}_\\beta$ rungs are being recast cohomologically as Khovanov-Rozansky strata in [`2026-05-18-qbeta-n5-cohomological-breakdown.md`](../../../docs/audits/2026-05-18-qbeta-n5-cohomological-breakdown.md). See also [`rem:epistemic-status-of-calibrations`](../../meqou-empirics/observations/epistemic-status-of-calibrations.md) for the unified accounting.",
      see: "https://github.com/litlfred/qou/pull/1127",
    },
  ],
});
