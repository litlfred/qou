import { remark } from "../../schema/builders";

/**
 * The Milnor fibres of the torus knots T(2, 2g+1), g <= 3, embed on Bring's
 * surface by the corpus's own genus criterion, and their complements carry the
 * same global PSL(2,R) frame as the Bring cone link. The canonical closure is a
 * connected sum of hyperbolic nucleon links, not of such torus knots. Keeps the proved
 * embeddability (Lean, `decide`) apart from the real-form question that the
 * cone-link Reeb triad raises.
 */
export default remark({
  interprets: "conj:canonical-closure-torus-chain",
  label: "rem:torus-chain-pages-on-bring",
  title:
    "The pages of the torus knots $T(2, 2g+1)$ embed on Bring's surface, and their complements carry the Bring frame",
  lean: {
    ref: "qou:QOU.Mass.TorusKnotPages.pages_embed_on_bring",
    sorryFree: true,
    validation: "not_checked",
  },
  uses: [
    "conj:canonical-closure-torus-chain",
    "meqou-geometry-and-mass:prop:cohomological-embedding",
    "meqou-foundations:def:brings-surface",
  ],
  cites: ["milnor1950"],
  tags: [
    "mass-theory",
    "brings-surface",
    "torus-knots",
    "open-book",
    "reeb-flow",
    "lean-formalised",
    "draft",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation regression guard (`qou-x60n`): `2026-08-23-trivial-global-instance-probe.lean` guards against silent `PUnit` instance synthesis for `IwahoriHeckeAlgebra` in the upstream import closure.",
      see: "docs/audits/2026-08-23-trivial-global-instance-probe.lean",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (`pages_embed_on_bring`, machine-checked)." },
  ],
});
