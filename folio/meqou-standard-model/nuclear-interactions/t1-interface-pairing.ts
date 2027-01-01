import { definition } from "../../schema/builders";

/**
 * The pairing term behind the "Pauli + pairing" composite beta-minus row of the accuracy
 * scorecard (owner, 2026-12-05, card "Make the T=1 interface pairing a Conditional beta- row?":
 * "A: Yes, as a Conditional row"). Stated in Lean as a class with no instance.
 */
export default definition({
  label: "def:t1-interface-pairing",
  renamedFrom: ["conj:t1-interface-pairing"],
  title: "Like-pair pairing term",
  lean: { ref: "qou:QOU.Nuclear.T1InterfacePairing.PairBonus" },
  uses: ["conj:pauli-ladder-fermi-spacing"],
  tags: ["nuclear-binding", "pairing", "beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), under the one-rule relabelling of the same day. The block was split: the pairing term is this definition; the exact beta-minus shift counts are prop:t1-pairing-qbeta-shifts; the reading of P as the triplet interface on the scale U-1 is rem:t1-interface-pairing-reading. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `PairBonus` in [`T1InterfacePairing.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/T1InterfacePairing.lean). The class carries no value of $P$ and uses no measured value." },
  ],
});
