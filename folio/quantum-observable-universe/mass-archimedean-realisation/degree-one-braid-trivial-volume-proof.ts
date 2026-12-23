import { proof } from "../../schema/builders";

export default proof({
  label: "prf:degree-one-braid-trivial-volume",
  title: "Proof of Braid words of a degree-one element have non-hyperbolic closures",
  uses: ["lem:degree-one-braid-trivial-volume"],
  cites: ["martelli2016", "thurston1978"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling proves the first\nhalf of this argument:" },
  ],
});
