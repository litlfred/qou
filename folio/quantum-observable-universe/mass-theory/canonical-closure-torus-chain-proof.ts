import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-closure-torus-chain",
  title: "Argument that the canonical closure is a chain of $A$ three-bridge nucleon links",
  uses: [
    "conj:canonical-closure-torus-chain",
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:canonical-nuclear-word-components",
    "prop:closed-braid-connected-sum",
    "prop:milnor-total-curvature-bridge",
  ],
  cites: ["birman1974", "milnor1950"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The Lean of the [component count](#prop:canonical-nuclear-word-components) records this shape (`block_support`, `signedWord_gens`).\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"Steps 1 and 2 are proved in Lean. Steps 3 to 6 rest on inputs that are not proved here, which is why the result is a conjecture (bean qou-72du): the\". Steps 1–2 are checked in Lean. Tracking: bean qou-72du." },
  ],
});
