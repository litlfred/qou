import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:specht-module-recognition",
  title: "Recognising a Specht module when $n!$ is invertible",
  proofs: ["prf:specht-module-recognition"],
  lean: { ref: "qou:QOU.BraidKnot.SpechtHook.specht_recognition_every_item", validation: "leanok" },
  uses: [],
  tags: ["specht-module", "symmetric-group", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BraidKnot.SpechtHook.specht_recognition_every_item (HeckeTemperleyLieb/SpechtRecognitionEveryItem.lean); before, it named iso_specht_of_signVec_ring only. New in Lean: the reading of hypotheses (1) and (3) over a field; S^(2,1) as the vectors of sum zero and its dual as R^3/R(1,1,1) over every commutative ring; both satisfy the hypotheses if 6 is not a zero divisor, and they are isomorphic exactly when 3 is invertible, so not over the integers. Axioms propext, Classical.choice, Quot.sound at most. Issue #21386." },
    { kind: "status", date: "2026-12-23", body: "(Superseded 2026-12-28.) Added under the owner's rule of 2026-12-23 07:17:13Z, \"If a proof is over a field, reprove COMMRING r\". It replaces an argument through complete reducibility over a field of characteristic 0. Lean: `HeckeTemperleyLieb/SpechtRecognition.lean`; the version for free modules is `iso_specht_of_signVec_free`, the one over a field `iso_specht_of_signVec`. `#print axioms` shows only propext, Classical.choice, Quot.sound. The remark on $\\mathbb{Z}$ is not in Lean." },
  ],
});
