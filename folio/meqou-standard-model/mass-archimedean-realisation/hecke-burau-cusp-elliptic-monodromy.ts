import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-burau-cusp-elliptic-monodromy",
  lean: {
    ref: "qou:QOU.GaussManin.HeckeBurauCusp.hecke_burau_every_item",
    validation: "validated",
  },
  title: "At $q^2 = -1$ the Hecke fundamental representation of $B_3$ is the elliptic Picard--Lefschetz monodromy",
  uses: ["conj:hecke-monodromy-step-two"],
  proofs: ["prf:hecke-burau-cusp-elliptic-monodromy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.GaussManin.HeckeBurauCusp.hecke_burau_every_item (QOU/GaussManin/HeckeBurauEveryItem.lean); before, it named item 3 for b_0 only. The entries of the two operators are part of the statement. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
  ],
});
