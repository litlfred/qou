import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cpt-d6-d7-d8-closure",
  renamedFrom: ["conj:cpt-d6-d7-d8-closure"],
  proofs: ["prf:cpt-d6-d7-d8-closure"],
  title:
    "qCPT: charge conjugation, parity and time reversal preserve the Markov trace with q exchanged for its inverse",
  lean: {
    ref: "qou:QOU.IwahoriHecke.MarkovTraceSymmetries.cpt_every_item",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:def:bar-involution",
  ],
  cites: [
    "wigner1937",
    "jones1987",
    "kassel1995",
  ],
  tags: [
    "cpt-closure",
    "discrete-symmetry",
    "duality-d6-d7-d8",
    "markov-trace",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.IwahoriHecke.MarkovTraceSymmetries.cpt_every_item (HeckeTemperleyLieb/MarkovTraceCptEveryItem.lean); before, it named normalised_qcpt_law only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-15", body: "Restated as the proved qCPT law and promoted to a proposition. Owner card tap 17:31:11Z 2026-12-15, verbatim option \"Restate CPT and parity as proved laws\" on \"Restate CPT and parity as the proved laws with q to 1/q?\" (thread \"Fix false or vacuous braid conjectures\"; docs/coordination/owner-rulings.md). The former statement, that C·P·T preserves the Markov trace at fixed q, is false (Lean `cpt_not_trace_preserving`); its refutation and the a = 0 check stay in `QOU.ParticleInteractions` (cpt-d6-d7-d8-closure.lean). C acts on flavour labels and not on crossings, which is a reading. Lean: `QOU.IwahoriHecke.MarkovTraceSymmetries.qcpt_law` and `normalised_qcpt_law`, both with only the standard axioms." },
    { kind: "deprecated", date: "2026-11-27", body: "**Refuted in the stated form; superseded by the qCPT law.** On a braid word the composite $C\\cdot P\\cdot T$ is braid inversion $\\beta \\mapsto \\beta^{-1}$, which does not preserve the Markov trace (Lean `QOU.IwahoriHecke.MarkovTraceSymmetries.cpt_not_trace_preserving`). The replacement is the proved qCPT law: the trace at $(q, z)$ of $\\mathrm{CPT}(\\beta)$ equals the trace at $(q^{-1}, z - (q - q^{-1}))$ of $\\beta$ (Lean `QOU.IwahoriHecke.MarkovTraceSymmetries.qcpt_law`, in `lean/HeckeTemperleyLieb/MarkovTraceSymmetries.lean`). See this block's Status section. The label is kept for graph stability. Bean `qou-za1a`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The conjecture is class-axiomatised over the closed-braid space $B$, the trace $\\mathrm{tr}$ and the CPT action $\\mathrm{cpt}$ it concerns. Downstream blocks that require CPT closure as an explicit hypothesis take `[CPTClosure R B tr cpt]` as a class hypothesis, where $R$ is the coefficient ring of the trace." },
  ],
});
