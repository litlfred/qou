import { prose } from "../../schema/builders";

export default prose({
  label: "particle-knot-catalogue",
  title: "The particle catalogue",
  tags: ["knot-particle-dictionary", "photon", "reference-table"],
  uses: ["meqou-foundations:fundamental-knots-operator-basis"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: \"| :refterm[Higgs field]{#higgs-field} $\\Phi$ (open) |\"." },
    { kind: "note", date: "2026-12-19", body: "Split from fundamental-knots-operator-basis (reorg step 5, Carl's tap 2026-12-19 01:38Z 'Split: notation I, particles II'). The table and reading paragraph are unchanged; the last paragraph records the particle-chapter names gamma and e^- for the Vol I basis words 1 and Delta." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21): the electron row now gives the word sigma_0 sigma_1 sigma_0 in B_3, whose closure is the Hopf link, with the trefoil sigma_1^3 kept as backup. Wording only; no number moved." },
  ],
});
