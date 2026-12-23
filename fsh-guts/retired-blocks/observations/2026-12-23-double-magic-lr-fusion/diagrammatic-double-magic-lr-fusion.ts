import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:diagrammatic-double-magic-lr-fusion",
  title:
    "Diagrammatic double-magic LR-fusion rigidity at $Z, N \\in \\mathfrak{M}$ (refuted for genuine LR coefficients)",
  lean: {
    ref: "qou:QOU.LRFusion.DoubleMagicConjecture",
    validation: "not_checked",
  },
  uses: [
    "conj:homological-shell-condensation",
    "conj:magic-numbers-from-q",
  ],
  computation: {
    engine: "python",
    script: "computations/lr_fusion_self_conj_test.py",
    witness:
      "computations/lr-fusion-self-conj-test.witness.json",
    status: "verified",
  },
  cites: [
    "ariki1996",
    "ram1991",
    "geckpfeiffer2000",
    "kassel1995",
    "macdonald1995",
    "fulton1997",
  ],
  tags: [
    "magic-numbers",
    "double-magic",
    "LR-fusion",
    "shell-closure",
    "self-conjugate-partitions",
    "littlewood-richardson",
    "open-problem",
  ],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **ALREADY-RETIRED (correct).** Title and remark record the refutation for genuine LR coefficients (row sum λ+μ always occurs); audit file docs/audits/2026-08-31-double-magic-conjecture-is-false.lean and `not_doubleMagicConjecture_two_two` back it. Checked: the argument is right. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation refutation & regression guard (`qou-x60n`, `qou-z9ws`): `2026-08-31-double-magic-conjecture-is-false.lean` proves `emptyComposite_not_isDoubleMagic` and `magic_sum_is_almost_never_magic`, guarding the removal of `magic_iff_double_magic` and the saturation condition on `IsDoubleMagic`.",
      see: "docs/audits/2026-08-31-double-magic-conjecture-is-false.lean",
    },
    { kind: "note", date: "2026-11-21", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh; Lean talk out of prose): The Lean carrier proves this (`not_doubleMagicConjecture`), with the conjugation symmetry kept as a hypothesis of the class because it is not yet formalised there." },
    { kind: "note", date: "2026-12-07", body: "Refutation now unconditional (bean `qou-k7ra` item 6): `not_lr_rigid` uses the second LR tableau, `c^{λ∪μ}_{λμ} ≥ 1` (`LittlewoodRichardson.lrCoeff_colSum_pos`), and `rowSum_ne_colSum`; `not_doubleMagicConjecture` no longer uses `lr_conj` or `nu_selfConjugate`. The remark was brought in step. LR commutativity and conjugation symmetry for `lrCoeff` remain unformalised." },
    { kind: "note", date: "2026-12-07", body: "LR commutativity and conjugation symmetry are now proved for `lrCoeff` (`LittlewoodRichardson.lrCoeff_comm`, `lrCoeff_transpose`, PR #13026). `lr_conj` is no longer a hypothesis field of `LRFusionData`; it is a theorem, used by `nu_selfConjugate`." },
  ],
});
