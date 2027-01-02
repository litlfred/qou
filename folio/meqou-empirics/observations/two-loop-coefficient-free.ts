import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-loop-coefficient-free",
  title: "The two-loop coefficient of the fine-structure fixed point is free",
  lean: { ref: "qou:QOU.Archimedean.FormCTwoLoopIndependence.two_loop_coefficient_free" },
  uses: ["def:alpha-em-two-loop-bloch-schwinger", "def:em-coupling-form-b-additive"],
  proofs: ["prf:two-loop-coefficient-free"],
  tags: ["alpha-em", "two-loop", "independence"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Revised after the independent reviewer's first read (no verdict recorded here): lean.ref moved from independent (Part 2 only) to the bundled theorem QOU.Archimedean.FormCTwoLoopIndependence.two_loop_coefficient_free (existsUnique_window, coeff_injective, independent, twoLoop_coeff_existsUnique); Part 3 now says that T, H, h are any elements of the ring; H_q = (q + 1/q)/(8 pi) is defined in the statement; the uniqueness step of Part 1 is now the factorisation of the difference of two roots." },
    { kind: "status", date: "2027-01-02", body: "New proposition, split out of conj:alpha-em-two-loop-bloch-schwinger when that block became the definition def:alpha-em-two-loop-bloch-schwinger. Owner card tap by Carl 2027-01-02 10:12:37Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHGnuBXVTqwL2qwgwE7APT2), option verbatim \"Relabel all three, choices as clauses\" on \"The three α conjectures are a reading and two choices; relabel them?\"; consequence on the card: \"IR zero mode becomes a remark; Bring zero mode joins the Form B definition; two-loop becomes the Form C definition with c₂ as its choice. Count and numbers unchanged. One PR.\" The statement and its real-variable Lean were already on main (QOU.Archimedean.FormCTwoLoopIndependence: independent, coeff_injective, existsUnique_window, formCInWindow_existsUnique; audit docs/audits/2026-12-23-two-loop-alpha-independence.md); the ring-first core is new (QOU.Electromagnetism.ZeroModeReadingFree: twoLoop_coeff_unique, twoLoop_coeff_existsUnique). The narrative-Lean agreement is unreviewed and needs an independent reviewer. Bean qou-3l2l. No number changes." },
  ],
});
