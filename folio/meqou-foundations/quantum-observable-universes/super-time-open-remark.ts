import { remark } from "../../schema/builders";

export default remark({
  label: "rem:super-time-open",
  title: "What super time leaves open",
  interprets: "def:super-time",
  uses: [
    "def:super-time",
    "prop:super-time-square",
    "prop:super-time-meeting",
    "prop:priced-least-action",
    "prop:alternating-word-degree",
    "prop:least-action-principle",
    "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
    "prop:q-kostant-square-casimir",
    "prop:q-kostant-relation-quantum-group",
    "prop:oq-su2-particle-calculus",
    "thm:comodule-universe",
    "def:fixed-strand-q-ilp",
    "prop:braiding-dirac-twist-defect",
  ],
  cites: ["kostant1999"],
  tags: ["time", "dirac", "least-action", "selection-rule"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "17:41Z time-terminology cleanup: replaced prose 'super time' with 'Dirac clock generator' / 'Reeb clock' while preserving label rem:super-time-open, title, and all #def:super-time / #prop:super-time-square link anchors intact.",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
    {
      kind: "note",
      date: "2027-01-02",
      body: "Owner card tap 2027-01-02 16:14:37Z (\"Yes, say it and open\"): item 2 is limited to states without exchange. The two bounds at q = 1 are `apart_least` and `two_swaps_cheaper_iff` in QOU/Nuclear/ExchangeOrderPrice.lean. Old wording: fsh-guts retired-blocks/q-ilp-order-is-a-choice-2027-01-02.",
      see: "docs/audits/2027-01-02-q-ilp-order-of-comparison.md",
    },
  ],
});
