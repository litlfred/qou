import { prose } from "../../schema/builders";

export default prose({
  label: "particle-knot-catalogue",
  title: "The particle catalogue",
  tags: ["knot-particle-dictionary", "photon", "reference-table"],
  uses: ["fundamental-knots-operator-basis"],
  authorNotes: [
    { kind: "note", date: "2026-12-19", body: "Split from fundamental-knots-operator-basis (reorg step 5, Carl's tap 2026-12-19 01:38Z 'Split: notation I, particles II'). The table and reading paragraph are unchanged; the last paragraph records the particle-chapter names gamma and e^- for the Vol I basis words 1 and Delta." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21): the electron row now gives the word sigma_0 sigma_1 sigma_0 in B_3, whose closure is the Hopf link, with the trefoil sigma_1^3 kept as backup. Wording only; no number moved." },
  ],
});
