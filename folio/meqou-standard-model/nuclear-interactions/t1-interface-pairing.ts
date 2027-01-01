import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the "Pauli + pairing" conditional composite beta-minus row of the accuracy
 * scorecard (owner, 2026-12-05, card "Make the T=1 interface pairing a Conditional beta- row?":
 * "A: Yes, as a Conditional row"). Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:t1-interface-pairing",
  title: "Like-pair pairing from the isospin-triplet interface",
  lean: { ref: "qou:QOU.Nuclear.T1InterfacePairing.PairBonus" },
  uses: ["prop:isospin-singlet-binds-more", "conj:decay-energy-scale", "conj:pauli-ladder-fermi-spacing"],
  tags: ["nuclear-binding", "pairing", "beta-decay"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): link label prop:isospin-singlet-binds-more | link label conj:decay-energy-scale | link label conj:pauli-ladder-fermi-spacing | Lean: class `PairBonus` and theorems `qbeta_shift_oddOdd`, `qbeta_shift_evenEven`, `qbeta_shift_oddA_n`, `qbeta_shift_oddA_z` in [`T1InterfacePairing.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/T1InterfacePairing.lean). The class carries no value of $P$ and uses no measured value." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-nvoq: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
