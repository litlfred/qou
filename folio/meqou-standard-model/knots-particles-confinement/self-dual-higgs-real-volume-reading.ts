import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:self-dual-higgs-real-volume",
  label: "rem:self-dual-higgs-real-volume-reading",
  title: "Reading: the mass-mechanism knot $4_1$ has no decay face",
  uses: ["prop:self-dual-higgs-real-volume"],
  tags: ["figure-eight", "higgs", "complex-volume", "q-beta"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: title \"Reading: the self-dual Higgs knot has no decay face\"; \"[the self-dual Higgs proposition]\"; \"the bare Higgs knot contributes\"; \"of the lone Higgs knot,\"." },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Moved from the statement of prop:self-dual-higgs-real-volume on the owner's card of 2026-12-07 (\"Fix the derivation, then prove\"): the decay-face and saddle sentences are a reading, not part of the proved result.",
    },
  ],
});
