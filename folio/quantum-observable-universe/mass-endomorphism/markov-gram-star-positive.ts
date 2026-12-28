import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-gram-star-positive",
  title:
    "The Markov--Gram star form is positive semidefinite; positivity reduces to $y_\\lambda \\ge 0$",
  lean: {
    ref: "qou:QOU.BraidKnot.ThreeStrandGram.star_form_every_item",
    validation: "not_checked",
  },
  uses: [
    "prop:frobenius-gram-matrix",
    "prop:h3-markov-wenzl-weights",
  ],
  proofs: ["prf:markov-gram-star-positive"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BraidKnot.ThreeStrandGram.star_form_every_item (BraidKnotOctonion/ThreeStrandStarForm.lean); before, it named markov_gram_star_positive only. The star is constructed on the Hecke tower as the anti-automorphism that fixes the generators, the matrix S is the table of its traces, the signature is given by five positive weights and one zero in independent coordinates, and the splitting over the blocks (3) and (2,1) is proved. Axioms propext, Classical.choice, Quot.sound at most. Issue #21366." },
    { kind: "note", date: "2026-12-11", body: "(Superseded 2026-12-28.) Statement restated to what the Lean proves (owner standing rule 2026-12-11, rules 2 and 4). The H3 part is now proved directly rather than through an unformalised orthogonal model: markov_gram_star_positive (QOU/MassTheory/Backing/MarkovGramStarPositive.lean) bundles starGram_psd_kernel, an exact completing-the-square certificate (starGram_sum_sq) over an ordered commutative ring at (q²+1)u = 1, z = q³u, h = q − q⁻¹, giving positive semidefiniteness and kernel = the antisymmetriser line, with star_trace_of_model, the block step with the model stated as a hypothesis. The Hoefsmit model existence and the decimal eigenvalues at q_0 are not formalised; the decimals moved to rem:frobenius-gram-matrix-spectra (the old text said the eigenvalue 0.752702 was threefold for the star form; it is fourfold). Old ref markov_star_nonneg proved only 0 ≤ y₁t₁ + y₂t₂. Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The contrast is drawn in\n[two pairings, two signatures](#rem:markov-gram-bilinear-vs-star), and n" },
  ],
  tags: [
    "markov-trace",
    "gram-matrix",
    "star-pairing",
    "hecke-algebra",
    "two-row-markov-trace",
    "trace-convention",
  ],
});
