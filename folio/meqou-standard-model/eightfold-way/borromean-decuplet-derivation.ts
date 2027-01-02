import { proposition } from "../../schema/builders";

/**
 * Borromean decuplet derivation.
 *
 * Connects the Schur-Weyl decuplet (symmetric partition (3) at N=3)
 * to the Borromean baryon structure from Chapter 9. The fully symmetric
 * channel of 3⊗3⊗3 gives the 10-dimensional decuplet, realized
 * topologically by three quark-unknots in the Borromean link.
 *
 * ANTI-FITTING: conditional on N=3 (the chapter's central open problem).
 * At N=2, the symmetric channel gives only a quadruplet.
 */
export default proposition({
  label: "prop:borromean-decuplet",
  title: "The baryon decuplet as symmetric Borromean channel",
  uses: [
    "meqou-foundations:prop:three-fold-quantum-schur-weyl-channels",
    "def:borromean-baryon",
  ],
  cites: ["greenberg1964", "han-nambu1965"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_baryon_triality_n6_cocasimir_probe.py",
    witness:
      "computations/eightfold_way/eightfold-baryon-triality-n6-cocasimir.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QuantumWeight.QWt.decuplet_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21251." },
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge Y renamed Y_s." },
    { kind: "note", date: "2026-12-07", body: "Statement fix (review ew.json, verdict disagree): the headline said the decuplet 'is realized by the Borromean baryon', which the body itself denies as a selection and no Lean carries; it now states the proved content (symmetric channel of dimension 10 with distinct decuplet weights at $\\dim V = 3$, 4 at $\\dim V = 2$) and calls the Borromean baryon a consistent carrier, not a selector. `lean.ref` repointed from `RowCapObstruction.eightfold_channels_at_three` (binomial arithmetic on definitions encoding the answer) to `HyperbolicMesonClaspAndDiquarkSplit.quantum_cube_3x3x3_and_decuplet_10` (finrank of degree-3 forms, quantum-dimension identity, Ocneanu normalisation). Added the $[3]_q \\neq 0$ hypothesis for the Ocneanu normalisation and relabelled the $q_0$ numbers as quantum dimensions, not weights. Proof now says the Hecke symmetriser step is not formalised." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: triple since the 2026-12-05 owner ruling, so" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , whose weight\ndiagram and its degeneracy are treated in\n[the octet proposition](#prop:baryon-octet-decomposition)" },
    {
      kind: "note",
      date: "2026-11-23",
      body: "Vector-space and quantum `W₃^{⊗3}` wiring (`qou-8fw2`, `qou-8fl1`, `qou-3oi0`): `QOU.EightfoldWay.SymmetricChannelDimension` (`finrank_homogeneousSubmodule`, `decuplet_dim = 10`, `quadruplet_dim = 4`, `decuplet_ne_quadruplet`) and `QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit.quantum_cube_3x3x3_and_decuplet_10` (`(q² + q⁻²)[5]_q + 2 [2]_q [4]_q + 1 = [3]_q³` and rank-3 Ocneanu weight normalization at `z₃ = q³/[3]_q`) are now wired in `QOU.lean` alongside `RowCapObstruction.eightfold_channels_at_three`.",
    },
  ],
  // Lean backs the DIMENSION and quantum-dimension claims: Sym³ of a
  // 3-dimensional space has finrank 10 and of a 2-dimensional one 4 (stars
  // and bars, not a table), the q = 1 values (10, 8, 1), the identity
  // dim_q 10 + 2 dim_q 8 + 1 = [3]_q³ for q ≠ 0, and the Ocneanu
  // normalisation when [3]_q ≠ 0. It does NOT formalise the Borromean
  // realisation (a consistent carrier only, as the statement says), the
  // Hecke-symmetriser computation, nor quantum Schur-Weyl duality itself.
  lean: { ref: "qou:QuantumWeight.QWt.decuplet_every_item" },
});
