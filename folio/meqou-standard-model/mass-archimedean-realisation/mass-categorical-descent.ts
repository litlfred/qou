import { proposition } from "../../schema/builders";

/**
 * Descent of trace readouts: every readout built from traces factors through
 * the cocentre, the additive descent split is derived, and its transient part
 * vanishes exactly for traces (bean qou-oq5r, route b).
 */
export default proposition({
  label: "prop:mass-categorical-descent",
  title:
    "Trace readouts of mass descend to the cocentre",
  proofs: ["prf:mass-categorical-descent"],
  tags: [
    "mass",
    "descent-decomposition",
    "cocentre",
    "trace",
    "casimir",
    "wedderburn",
  ],
  lean: { ref: "qou:QOU.MassTheory.DescentReadout.mass_categorical_descent_every_item" },
  uses: ["thm:centre-cocentre-descent", "thm:wedderburn-mass-formula"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.MassTheory.DescentReadout.mass_categorical_descent_every_item (QOU/MassTheory/MassCategoricalDescentEveryItem.lean). The central projection of item 3 is constructed from the splitting A = Z(A) + [A, A] (exists_split). Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-15", body: "Owner card 2026-12-15 (cmsg_01H9cBvdoT3vcjHkS7QAyTqgEMr1Si6RGNPdTZGP47rRiM), option A \"Restate as a proved proposition\", after the 04:50:55Z card \"Build the real formalisation\" (bean qou-oq5r, route b). Was conj:mass-categorical-descent. Restated on the proved Lean of PR #14577: items 1-3 QOU/MassTheory/MassDescentReadout.lean, item 4 QOU/MassTheory/MassDescentAtomReadout.lean. The earlier liquid-drop split (surface, Coulomb, exchange and shell terms in the commutator part) is refuted for every trace readout by item 3 and kept only as a comparison paragraph; the old wording is in fsh-guts at retired-blocks/mass-theory/. The split-semisimple Hecke splitting used in item 3 is cited (Dipper-James 1986; Geck-Pfeiffer 2000). The old Lean carrier QOU/Confinement/mass_categorical_descent.lean is no longer the reference." },
    { kind: "status", date: "2026-11-16", body: "Restated (issue #8094) as a conjecture about a mass element and a functional, on top of the proved thm:centre-cocentre-descent. The clause 'the descended component resides in the centre' was false for the descent idempotent of def:descent-involution and is removed; the liquid-drop pairing is now a marked comparison paragraph." },
    { kind: "status", date: "2026-11-16", body: "Demoted from proposition on owner ruling 2026-11-16 (card \"Demote all six\"): the claim is not proved from established results, so it is stated as a conjecture. Label renamed conj:mass-categorical-descent -> conj:mass-categorical-descent." },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "The statement asserted, as facts, that the descended components are the volume, pairing and Wigner terms of the liquid-drop model and the transient components the surface, Coulomb, exchange and shell terms. The proof sketch supports neither; it only splits the mass into a central part and a remainder, which holds by definition. Those identifications are now marked conjectural, and the Wigner term is flagged as an empirical import. Wedderburn–Artin was stated over a general ring $R$; it needs a field where $H_n$ is split semisimple. Queued for the weak-proofs pass: demote to a conjecture, since the block's content beyond the definitional split is unproved.",
    },
    {
      kind: "status",
      date: "2026-08-14",
      body:
        "**Lean carrier: route-(b) channel structure landed — file sorry-free " +
        "(beans `qou-oq5r`/`qou-e2fi`, owner-selected full formalization).** " +
        "The flat `B = B_desc + B_trans` over free data fields was refutable " +
        "as written (its own refutation theorem) and had no honest conditional " +
        "fix. Now `MassDescentChannels` carries the Wedderburn channel " +
        "structure (finite channel type, per-channel contributions, decidable " +
        "centre predicate) and the additive identity is *derived* " +
        "(`descent_decomposition`: the splitting of a finite sum along the " +
        "centre predicate). Open physics, honestly confined to the absent " +
        "corpus instance: `Channel = {λ ⊢ n} + divisor sites`, " +
        "`contrib λ = m_e·y_λ χ^λ Δ_λ`, centrality = Casimir membership, and " +
        "the identification of `B_total` with the physical binding. " +
        "Verified lean-direct exit 0.",
    },
  ],

});
