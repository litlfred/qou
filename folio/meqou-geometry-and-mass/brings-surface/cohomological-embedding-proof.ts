import { proof } from "../../schema/builders";

export default proof({
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer at step (iii), reversed (the remark now links back to this proof); original wording: \"This is the argument of [the torus-evaluation block rank](#rem:torus-evaluation-block-rank).\"" },
  ],
  label: "prf:cohomological-embedding",
  title: "Proof of the cohomological embedding",
  uses: [
    "prop:cohomological-embedding",
    "meqou-foundations:prop:positive-braid-genus",
    "rem:torus-evaluation-block-rank",
  ],
});
