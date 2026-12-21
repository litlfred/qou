import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-ilp-crystal-limit",
  of: "prop:q-ilp-crystal-limit",
  title: "Proof of the crystal limit of the q-ILP partition function",
  uses: ["prop:q-ilp-crystal-limit"],
  lean: { ref: "qou:QOU.PreTranscription.ConfinementConeILP.partitionFn_ground_state" },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean, sorry-free: coefficient of a finite sum of monomials (`coeff_partitionFn`), vanishing below the minimum, then `natTrailingDegree` squeezed between `natTrailingDegree_le_of_ne_zero` and `le_natTrailingDegree`." },
  ],
});
