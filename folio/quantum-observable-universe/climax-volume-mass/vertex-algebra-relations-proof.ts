import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-algebra-relations",
  title: "Proof of observability as a relation on Hecke generators",
  uses: [
    "prop:vertex-algebra-relations",
  ],
  lean: { ref: "qou:QOU.VertexAlgebra.hecke_observability",
    validation: "not_checked",
  },
});
