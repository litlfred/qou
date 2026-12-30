import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-algebra-jet-relations",
  title: "Proof of descent idempotence and observability on the jet bundle",
  uses: [
    "prop:vertex-algebra-jet-relations",
    "prop:vertex-algebra-relations",
  ],
  lean: { ref: "qou:QOU.VertexAlgebra.JetRelations.vertex_algebra_jet_relations_proved",
    validation: "not_checked",
  },
});
