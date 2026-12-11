import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-algebra-jet-relations",
  title: "Proof of observability at every level of the jet bundle",
  uses: [
    "prop:vertex-algebra-jet-relations",
    "prop:vertex-algebra-relations",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "J-5 is imposed level by level: centrality does not propagate from level 0, because the jet embedding does not preserve the centre." },
  ],
  lean: { ref: "qou:QOU.VertexAlgebra.JetRelations.jet_observability",
    validation: "not_checked",
  },
});
