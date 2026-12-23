import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borel-partial-resolution",
  of: "prop:borel-partial-resolution",
  title: "Proof of the explicit Borel dimensions for the Bring-natural number fields",
  uses: ["prop:borel-partial-resolution", "thm:borel-rank-theorem"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Superseded 2026-12-23, when Borel's formula became thm:borel-rank-theorem. Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declaration proves the signatures, the irreducibility and degree of the quintic field, and the resulting ranks $\\mathtt{borelRankPredicted}$ at $n = 2, 3$ along these lines, for the cyclotomic fields through Mathlib's count of their places; Borel's theorem itself is the quoted formula. $\\square$" },
    { kind: "note", date: "2026-12-14", body: "Superseded 2026-12-23, as above. Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «Borel's theorem is cited \\cite[§12.2]{borel1974}; Lean statement pending.»" },
  ],
});
