import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:pauli-ladder-fermi-spacing",
  renamedFrom: ["conj:pauli-ladder-fermi-spacing"],
  title: "Pauli-ladder spacing at the radius-law Fermi energy",
  defines: ["pauli-ladder-correction"],
  tracking: ["qou-v0gn"],
  lean: { ref: "qou:QOU.Nuclear.PauliLadderFermiSpacing.FermiSpacing" },
  tags: ["nuclear-binding", "symmetry-energy", "beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Sentence on nucleons that move one to a site added, owner card tap 2027-01-02 14:28:31Z, option \"Yes, and add a sentence to each page\", on the card \"Open a math PR with two proofs that these choices can't be derived?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMN8ATVWX3bCp4bB7JV2qB5d). Lean `QOU.Nuclear.PackedNoFermiLadder.packed_not_fermi_ladder`; premises and limits in `docs/audits/2027-01-02-packed-sites-no-fermi-ladder.md`. No number changed." },
    { kind: "status", date: "2027-01-01", body: "Relabelled under the owner's rule of 2027-01-01 (card tap, option \"A Yes, one rule (Recommended)\"; docs/coordination/owner-rulings.md), applied here by the owner's card tap 17:48:30Z 2027-01-01, option \"Yes, sort all three\" (thread \"Derive the missing strong binding\"). Kind conjecture -> definition (a choice). The spacing is a choice: the axioms leave it free (docs/audits/2026-12-23-pauli-ladder-spacing-not-fixed.md). No number changed." },
        { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner, 2026-12-04, for consistency with the lattice the ladder corrects; it was $\\bar\\lambda_\\pi$ before)\" and \"that tension is tracked (bean `qou-fcct`)\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `FermiSpacing` and theorem `asymmetry_coefficient` in [`PauliLadderFermiSpacing.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/PauliLadderFermiSpacing.lean); the ladder identities are `sym_energy_even`, `delta3_even_centre` and `delta3_odd_centre` in [`PauliLadderSymmetry.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/PauliLadderSymmetry.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-v0gn: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
