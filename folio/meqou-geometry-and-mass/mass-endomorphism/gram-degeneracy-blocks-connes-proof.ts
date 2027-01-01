import { proof } from "../../schema/builders";

export default proof({
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link replaced by its content; original wording: \"Read as a contrapositive, it is [the corollary](#cor:finite-connes-forces-trivial-kernel): if the distance is finite, …\". The corollary now links back to the obstruction." },
  ],
  label: "prf:gram-degeneracy-blocks-connes",
  title: "Proof that a Lipschitz seminorm with a separating kernel has no finite Connes supremum",
  uses: [
    "prop:gram-degeneracy-blocks-connes",
    "prop:markov-gram-star-positive",
    "cor:finite-connes-forces-trivial-kernel",
  ],
  cites: ["rieffel1999"],
});
