import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-algebra-relations",
  title: "Proof of observability and skein balance on Hecke generators",
  uses: [
    "prop:vertex-algebra-relations",
  ],
  lean: { ref: "qou:QOU.VertexAlgebra.vertex_algebra_relations_proved",
    validation: "not_checked",
  },
});
