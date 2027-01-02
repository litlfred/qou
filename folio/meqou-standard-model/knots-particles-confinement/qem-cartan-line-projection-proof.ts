import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qem-cartan-line-projection",
  of: "thm:qem-cartan-line-projection",
  title: "Proof of the electroweak Cartan-line projection theorem",
  uses: ["thm:qem-cartan-line-projection", "meqou-foundations:def:electrical-network"],
  lean: { ref: "qou:MathlibExt.Electrical.qem_values_and_anomaly_neutrality" },
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Item 2 recomputed with the halved hypercharges (-1/2, -1/2, -1, 1/6, 1/6, 2/3, -1/3); the old text evaluated T_3 + Y/2 on (-1, -1, -2, 1/3, 1/3, 4/3, -2/3). Cubic anomaly sides are now -2/9 each (were -16/9)." },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `MathlibExt/Electrical/CartanMaxwellContinuumLimit.lean`: Item 1 (`trace_weakT3Mat`, `weakT3Mat_sq`), Item 2 (`card_genWeyl`, `sum_genWeyl`, `qem_values_and_anomaly_neutrality`), Item 3 (`ewTensorId_mul_idTensorColour`, `idTensorColour_mul_ewTensorId`, `qem_colour_blind_and_trace_orthogonal`), Item 4 (`abelian_cartan_curvature_kills_commutator`).",
    },
  ],
});
