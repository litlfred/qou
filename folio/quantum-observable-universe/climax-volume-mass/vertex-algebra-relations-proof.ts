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
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer at the end of the proof (reading order): \"; see QUO-3a in [the catalogue](#rem:vertex-algebra-relations-catalogue)\"" },
  ],
});
