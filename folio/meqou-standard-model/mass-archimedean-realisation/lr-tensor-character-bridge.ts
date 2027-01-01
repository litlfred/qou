import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:lr-tensor-character-bridge",
  lean: {
    ref: "qou:QOU.SchurWeyl.CharTableRing.char_parabolic",
    validation: "leanok",
  },
  title:
    "LR comultiplication bridge for tensor-product braids (trivial-interface, k-factor specialisation)",
  tags: ["hecke-algebra", "littlewood-richardson", "symmetric-functions",
         "markov-trace", "compute-bridge", "atomic-physics-specialisation"],
  uses: [
    "meqou-geometry-and-mass:cor:hecke-parabolic-tensor-character-factorisation", "prop:lr-coefficient-hecke",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
    "meqou-foundations:prop:hecke-separable-quantum-integers",
    "meqou-geometry-and-mass:prop:hecke-branching-trace-decomposition",
    "prop:wenzl-bridge-applicability-qou",
    "def:canonical-braid-interface-composition",
  ],
  cites: ["wenzl1988", "macdonald1995", "geckpfeiffer2000", "ram1991"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated over a commutative ring in which q and [1]_q, ..., [n]_q are units (it was over a field, with q not a root of unity). Lean: `char_parabolic` in `BraidKnotOctonion/HeckeCharacterPairQuantumIntegers.lean`; `char_pair` is the case of two blocks, where the coefficients are the numbers of Littlewood–Richardson tableaux. The field statement `hecke_char_parabolic` is used in the proof. Bean qou-aq30." },
    { kind: "status", date: "2026-12-22", body: "Proved here, where it was cited to Geck–Pfeiffer before. `lean.ref` now points at `QOU.SchurWeyl.HeckeParabolic.hecke_char_parabolic` (`BraidKnotOctonion/HeckeParabolicCharacter.lean`): over any field, for $q \\neq 0$ not a root of unity, any number of factors on blocks of strands with no strand in common, with $c^\\nu_{\\lambda_1, \\ldots, \\lambda_k}$ the dimension of the image in $V_\\nu$ of one diagonal matrix unit from each factor. `hecke_char_parabolic_consecutive` is the case of blocks filling all $n$ strands, and `hecke_char_parabolic_unique` shows that the identity determines the coefficients. Axioms: propext, Classical.choice, Quot.sound. The statement now says that $q$ is not a root of unity and that $c$ is the multiplicity. That $c$ counts Littlewood–Richardson tableaux stays with prop:lr-coefficient-hecke. This supersedes the notes below, including the assumed sum over copies in the sibling `.lean`. Bean qou-dk0e." },
    { kind: "note", date: "2026-12-11", body: "conj:wenzl-bridge-applicability-qou was a proposition until 2026-12-11 (result-completeness drain). The uses[] edge to it is not load-bearing: neither the statement nor the proof of this block depends on that conjecture." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Parabolic restriction of $H_n(q)$-characters along $H_{n_1}(q) \\otimes \\cdots \\otimes H_{n_k}(q)$ with iterated Littlewood–Richardson multiplicities is cited (`provedIn`) to Geck–Pfeiffer Ch. 7 / Ch. 9 and Macdonald Ch. I, §9; `QOU.SchurWeyl.CharTableRing.char_parabolic` proves the displayed product-of-characters sum from the parabolic restriction identity.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling takes the sum-over-copies as its hypothesis and derives the displayed form, so the two claims are kept apart." },
    { kind: "caveat", date: "2026-11-29", body: "Superseded 2026-12-29: the block now cites `char_parabolic`, which is proved and uses no such class field. The earlier note read: the Lean declaration `lr_tensor_character_bridge` derives the displayed Littlewood–Richardson factorisation from the assumed sum-over-copies decomposition of the tensor character (a class field); that decomposition, the restriction of $V_\\nu$ along the parabolic chain, is not formalised." },
  ],
});
