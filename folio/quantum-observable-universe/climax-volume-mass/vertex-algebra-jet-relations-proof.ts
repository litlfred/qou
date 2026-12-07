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
    { kind: "note", date: "2026-12-07", body: "J-5 is imposed level by level: centrality does not propagate from level 0, because the jet embedding does not preserve the centre." },
  ],
  lean: { ref: "qou:QOU.VertexAlgebra.JetRelations.euler_level_stable",
    validation: "not_checked",
  },
});
