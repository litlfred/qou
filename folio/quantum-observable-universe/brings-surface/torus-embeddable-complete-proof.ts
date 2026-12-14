import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-embeddable-complete",
  title: "Proof of Completeness of torus knots embeddable in the Bring's surface",
  of: "prop:torus-embeddable-complete",
  uses: ["prop:torus-embeddable-complete"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): In Lean the equivalence is `torus_embeddable_iff`, with `torusKnotEmbeddable` defined as the genus bound; the forward direction is a finite case check (`interval_cases`) over the box and the reverse direction evaluates the genus on the six pairs." },
  ],
});
