import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jet-sw-tau-decomposition",
  title: "Proof of the jet decomposition of the Archimedean realisation",
  uses: [
    "prop:jet-sw-tau-decomposition",
    "prop:mi-sw-abelianisation",
    "prop:sw-period-residue-sum",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean witness [`QOU.Brings.jet_sw_tau_decomposition`](#prop:jet-sw-tau-decomposition) packages the exhaustiveness and additivity as the structure hypothesis and extracts the graded-sum identity." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration has exactly this shape: given a linear $\\tau$, a decomposition of the integral into finitely many jet pieces, and the hypothesis that $\\tau$ of each piece is the enclosed residue sum, it derives the graded sum and the interchange of the two sums (`jet_sw_tau_linear_residue_expansion`). Linearity enters through `map_sum`; hypothesis 1 and hypothesis 2, the latter already in the residue form of the third step, are fields of the Lean structure, as they are hypotheses of the statement; the infinite-tower case is not formalised." },
  ],
});
