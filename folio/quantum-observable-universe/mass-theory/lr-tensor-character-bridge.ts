import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:lr-tensor-character-bridge",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.lr_tensor_character_bridge",
    validation: "not_checked",
  },
  title:
    "LR comultiplication bridge for tensor-product braids (trivial-interface, k-factor specialisation)",
  tags: ["hecke-algebra", "littlewood-richardson", "symmetric-functions",
         "markov-trace", "compute-bridge", "atomic-physics-specialisation"],
  uses: [
    "prop:hecke-branching-trace-decomposition",
    "conj:wenzl-bridge-applicability-qou",
    "def:canonical-braid-interface-composition",
  ],
  cites: ["wenzl1988", "macdonald1995", "geckpfeiffer2000", "ram1991"],
  provedIn: {
    cite: "geckpfeiffer2000",
    locator:
      "Ch. 7 and Ch. 9 (parabolic restriction of Iwahori–Hecke characters along H_{n_1} ⊗ ⋯ ⊗ H_{n_k} ↪ H_n and q-invariance of Littlewood–Richardson multiplicities; iterated LR character rule in macdonald1995, Ch. I, §9)",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "conj:wenzl-bridge-applicability-qou was a proposition until 2026-12-11 (result-completeness drain). The uses[] edge to it is not load-bearing: neither the statement nor the proof of this block depends on that conjecture." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Parabolic restriction of $H_n(q)$-characters along $H_{n_1}(q) \\otimes \\cdots \\otimes H_{n_k}(q)$ with iterated Littlewood–Richardson multiplicities is cited (`provedIn`) to Geck–Pfeiffer Ch. 7 / Ch. 9 and Macdonald Ch. I, §9; `lr_tensor_character_bridge` derives the displayed product-of-characters sum from the parabolic restriction identity.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling takes the sum-over-copies as its hypothesis and derives the displayed form, so the two claims are kept apart." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `lr_tensor_character_bridge` derives the displayed Littlewood–Richardson factorisation from the assumed sum-over-copies decomposition of the tensor character (a class field); that decomposition, the restriction of $V_\\nu$ along the parabolic chain, is not formalised." },
  ],
});
