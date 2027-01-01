import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weak-vertex-left-projector-scope",
  title: "Scope of the weak vertex insertion: the knot level and the origin of the vertex",
  interprets: "meqou-standard-model:prop:weak-vertex-left-projector",
  uses: ["meqou-standard-model:prop:weak-vertex-left-projector", "meqou-standard-model:rem:force-knot-identification"],
  tags: ["weak", "chirality", "left-line", "markov-trace", "conditional-identification"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"they are not formalised in Lean\" (the knot-level values)." },
    { kind: "status", date: "2026-12-11", body: "Moved here from `prop:weak-vertex-left-projector` under the result-completeness standing rule (3): the knot-level trace values, the trace characterisation and the provenance of $W$ are exact symbolic computations (`computations/probes/weak_knot_left_line_split_probe.py`) without a Lean proof. The percentage at $q_0$ is a numerical evaluation, not part of any proof." },
  ],
});
