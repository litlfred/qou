import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:jet-prolongation",
  label: "rem:jet-planck-particle-spectrum",
  title: "Particle spectrum per Planck step",
  tags: [
    "jet-bundle",
    "planck-time",
    "particle-spectrum",
    "crossing-number",
    "big-bang",
    "chiral-cubic",
    "information-theory",
  ],
  uses: [
    "rem:jet-planck-steps",
    "ex:photon-wavefront",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: \"and the **Higgs** period-coupling mechanism ($H = H^{\\sigma}$)\"." },
    { kind: "refined-framing", date: "2026-11-20", body: "Owner ruling 2026-11-20 (option B of `docs/audits/2026-11-20-up-quark-electron-knot-clash.md`): a quark is an unknot strand of the pure Borromean braid $\\mathcal{B}_3$ (`def:up-quark`); $T_{2,3}$ and $T_{2,3}^{\\sigma}$ are the lepton partners of $\\mathfrak{u}$ and $\\mathfrak{d}$, not their knot types. The identification in this block was reworded on that date; its mathematics was not changed. Assumed: the up and down quarks appear at Planck step 3 because they were taken to be the trefoil pair (crossing number 3). Needs re-scoping: the jet step at which the quarks themselves appear, now that each is an unknot strand carrying one crossing letter. Still valid: the electron and positron at step 3, and the Borromean baryon at step 4 as stated for the three-component link." },
  ],
});
