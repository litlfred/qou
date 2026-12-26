import { definition } from "../../schema/builders";

export default definition({
  label: "def:ugb-hadic-setting",
  title: "Definition (h-adic lift of a monomial algebra)",
  lean: { ref: "ugb:UGB.Adic.HAdicData", validation: "leanok" },
  tags: ["groebner-basis", "h-adic", "completion", "deformation"],
  meta: {
    formalStatus: "states-definition",
  },
  uses: ["def:admissible-system", "def:monomial-basis", "def:unital"],
  cites: ["chenaviercluzeaumussonleymarie2024"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "Not part of the source paper (Leitner & Pawloski). Added for the h-adic extension of Theorems 2 and 8, statement approved on the owner's card of 2026-12-23 (\"Approve all four steps\"); bean qou-mcgr. Lean: `UGB/UnitalGroebner/Adic/NormalWords.lean` (`HAdicData`, `idealSpan`, `closedIdeal`) and `Adic/ClosedIdeal.lean` (the closure is the smallest closed two-sided ideal containing $\\mathcal{G}$).",
    },
  ],
});
