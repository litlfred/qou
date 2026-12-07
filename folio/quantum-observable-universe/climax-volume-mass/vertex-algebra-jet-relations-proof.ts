import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-algebra-jet-relations",
  title: "Proof of QU/QUO and cohomological relations on the jet bundle",
  uses: [
    "prop:vertex-algebra-jet-relations",
    "prop:vertex-algebra-relations",
    "rem:prolongation-categorical",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Moved from an inline `## Proof` section of the statement block (owner card, group B statement fixes). J-5 restated to 'w is central in H^(n)(q)', imposed level by level; the earlier propagation argument from level 0 is withdrawn because the centre is not preserved by the jet embedding." },
  ],
  lean: { ref: "qou:QOU.VertexAlgebra.JetRelations.euler_level_stable",
    validation: "not_checked",
  },
});
