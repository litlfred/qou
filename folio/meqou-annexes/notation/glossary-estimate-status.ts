import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-estimate-status",
  title: "Status of a model estimate",
  tags: ["glossary", "observations", "terminology", "estimate-status"],
  defines: [
    "estimate-status-calibration",
    "estimate-status-derived",
    "estimate-status-conditional",
    "estimate-status-identification",
    "estimate-status-selected",
    "estimate-status-sm-axioms",
    "estimate-status-external-formula",
    "estimate-status-unclassified",
    "estimate-status-by-construction",
    "estimate-status-within-1-sigma",
    "estimate-status-within-3-sigma",
    "estimate-status-discrepant",
    "estimate-status-not-compared",
    "estimate-status-open",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2027-01-01",
      body: "Owner ruling 2027-01-01 18:05Z, verbatim: \"selected from SM axioms should indicated SM axioms, not selected.\" Card tap 19:55Z, \"Relabel all 8, open the PR\": a value whose choices are fixed by the axioms of def:standard-model is labelled SM axioms and names them. This term is not yet a concept of the `estimate-status` SKOS scheme of folio-assistant-sci; adding it there is open.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body: "Owner card 2026-12-30, option tapped \"1 External formula (Recommended)\": a status for a literature formula evaluated at model inputs, after the owner's \"imported formulas need to be tracked and derived\". This term is not yet a concept of the `estimate-status` SKOS scheme of folio-assistant-sci; adding it there is open.",
    },
    {
      kind: "note",
      date: "2026-11-29",
      body: "Owner card \"Two axes\" (2026-11-29): an estimate's status has two axes. Each term here is a concept of the `estimate-status` SKOS scheme of folio-assistant-sci (`glossary/estimate-status.glossary.json`, PR litlfred/folio-assistant-sci#255), with IRI `https://litlfred.github.io/folio-assistant-sci/v0/ns/glossary/estimate-status/<concept>`; the slugs here prefix the concept with `estimate-status-`. The labels are produced by `computations/scorecard_epistemic_status.py`, and the agreement rule is the `Decision_Agreement` table of that repository's `schemas/estimate-status.dmn`.",
    },
  ],
});
