import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-closure-torus-chain",
  title: "The bridge number of the canonical closure, by counting meridians",
  uses: [
    "prop:canonical-closure-torus-chain",
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:canonical-closure-nucleon-chain",
    "prop:canonical-closure-bridge-upper-bound",
    "meqou-geometry-and-mass:prop:milnor-total-curvature-bridge-number",
  ],
  cites: ["milnor1950", "birman1974", "blair-kjuchukova-velazquez-villanueva2020"],
  citedSteps: [{ cite: "birman1974" }, { cite: "blair-kjuchukova-velazquez-villanueva2020" }],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Rewritten again: the count of meridians now holds on both branches (prop:canonical-closure-nucleon-chain, part 3), so the double branched cover, Wada's theorem and the references for them are no longer needed. Cited: the Wirtinger number is the bridge number, and the classical inequality of Step 1 (bean qou-gk72). No number changed." },
    { kind: "status", date: "2027-01-02", body: "Grushko's theorem is now in Lean (QOU/MassTheory/GrushkoFolding.lean, by folding graphs), and so is the count for the whole word (QOU.MassTheory.NuclearWordColourRank.exists_coloring_of_rank). Still cited or argued in the text: the topology of the cover, Wada's theorem, the upper bound (bean qou-gk72)." },
    { kind: "status", date: "2027-01-02", body: "Rewritten with the double branched cover in place of the count of meridians; the four missing points of the old argument are no longer needed (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    { kind: "status", date: "2027-01-01", body: "Step 2 (the upper bound) moved to prf:canonical-closure-bridge-upper-bound when prop:canonical-closure-bridge-upper-bound was split out (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\")." },
    { kind: "status", date: "2026-12-27", body: "Rewritten (`qou-72du`): the chain and the count of meridians are now prop:canonical-closure-nucleon-chain, so the lower bound on the bridge number no longer needs the identification of the nucleon links or additivity of the bridge number, except for protons on the $\\sigma^{-1}$ branch." },
    { kind: "status", date: "2026-12-26", body: "Step 3 no longer rests on a citation: the shared-strand decomposition is `QOU.MathlibExt.PL.GeomBraid.closed_braid_connected_sum`, for links in space. Steps 4 to 6 are unchanged." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The Lean of the [component count](#prop:canonical-nuclear-word-components) records this shape (`block_support`, `signedWord_gens`).\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"Steps 1 and 2 are proved in Lean. Steps 3 to 6 rest on inputs that are not proved here, which is why the result is a conjecture (bean qou-72du): the\". Steps 1–2 are checked in Lean. Tracking: bean qou-72du." },
  ],
});
