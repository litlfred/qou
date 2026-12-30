import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:grothendieck-period-proton-pin-bridge",
  of: "thm:grothendieck-period-proton-pin-bridge",
  title: "Proof of the transcendence transfer and the conditional period discharge",
  uses: ["thm:grothendieck-period-proton-pin-bridge", "prop:habiro-tail-archimedean-action"],
  cites: ["lindemann1882", "kontsevich-zagier2001"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Lindemann's theorem is now proved in Lean (`Complex.transcendental_exp`, `Real.transcendental_pi`; bean qou-hlr1), so the transcendence-degree clause of part 2 no longer takes the transcendence of $\\pi$ as a hypothesis, and the proof recalls the argument. This supersedes the wording of the notes of 2026-12-09 and 2026-12-14 on that hypothesis." },
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Parts 1 and 2 are proved in Lean without `sorry`, with $\\pi$'s transcendence as an explicit hypothesis where it is used. For the pure Tate case the Lean enters the three periods by their classical values $\\pi^2/5$, $\\pi^2/6$ and $4\\pi^3/125$, so it checks the collapse of the generated algebra to $\\mathbb{Q}[\\pi]$ and its transcendence degree; the three evaluations themselves are the cited results named above, not part of this formal check. In part 3 the period conjecture and Schanuel's conjecture are hypothesis classes with no instance, and the four reals are arbitrary symbols constrained only by the period class, so the Lean theorem is conditional exactly as the statement is. $\\square$" },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «by Lindemann's theorem, cited \\cite{lindemann1882}; Lean statement pending.»" },
  ],
});
