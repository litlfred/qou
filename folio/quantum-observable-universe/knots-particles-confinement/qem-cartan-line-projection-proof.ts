import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qem-cartan-line-projection",
  of: "thm:qem-cartan-line-projection",
  title: "Proof of the electroweak Cartan-line projection theorem",
  uses: ["thm:qem-cartan-line-projection", "def:electrical-network"],
  lean: { ref: "qou:MathlibExt.Electrical.qem_values_and_anomaly_neutrality" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `MathlibExt/Electrical/CartanMaxwellContinuumLimit.lean`: Item 1 (`trace_weakT3Mat`, `weakT3Mat_sq`), Item 2 (`card_genWeyl`, `sum_genWeyl`, `qem_values_and_anomaly_neutrality`), Item 3 (`ewTensorId_mul_idTensorColour`, `idTensorColour_mul_ewTensorId`, `qem_colour_blind_and_trace_orthogonal`), Item 4 (`abelian_cartan_curvature_kills_commutator`).",
    },
  ],
});
