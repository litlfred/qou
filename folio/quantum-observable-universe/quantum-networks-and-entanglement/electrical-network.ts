import { definition } from "../../schema/builders";

export default definition({
  label: "def:electrical-network",
  defines: ["electrical-network", "network-response", "effective-resistance"],
  lean: { ref: "qou:MathlibExt.Electrical.ConstructiveStrata.RingNet" },
  title: "Finite electrical networks over a commutative ring, Kirchhoff's laws and effective resistance",
  uses: [],
  cites: ["weyl1923", "lyons-peres2016"],
  tags: ["electrical-network", "laplacian", "effective-resistance", "kirchhoff"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F7 (epic qou-mfx2), owner card 2026-11-30 (\"A short section\"; then a new chapter, \"Quantum Networks and Entanglement\"). Lean, sorry-free: `MathlibExt/Electrical/Kirchhoff.lean` (`Network`, `lap`, `kcl`, `kvl_closed_walk`, `liouville_of_connected`, `exists_potential`, `sum_lap`, `effRes`, `effRes_eq`, `effRes_eq_energy`, `effRes_nonneg`, `effRes_pos`, `effRes_self`, `effRes_symm`, `thomson`, `effRes_le_flowEnergy`, `effRes_eq_flowEnergy_current`, `foster`), `VoltageLaw.lean` (`exists_potential_of_kvl`), `KronTrans.lean` (`connected_of_liouville`).",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Restated over a commutative ring (Braid interactions plan, phase 2; owner taps 2026-12-18 \"Semifield, then named hypothesis\" and \"Yes, one PR each\"). Ring layer: `ConstructiveStrata.RingNet` (`lap`, `sum_lap`, `green`), `kvl_closed_walk_ring`, `kirchhoffTreePoly`, `effResUnit_spec` (unit cofactor). Order enters only as the passivity hypothesis: `Electrical.Network` over a strict ordered field (`exists_potential_of_kvl`, `connected_of_liouville`, `effRes`, `thomson`, `foster`).",
    },
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Response and resistance are defined without a ground vertex or a matrix (owner tap 2026-12-28 \"Define it, matrix as theorem\"; epic qou-x2v3, bean qou-9hrk). Lean, sorry-free: `MathlibExt/Electrical/ResistanceReading.lean` (`RingNet.BoundaryResponse`, `RingNet.IsResistance`, `RingNet.IsResistance.unique`, `RingNet.drop_eq_of_lap_eq`). The grounded matrix moved to `prop:network-response-elimination`.",
    },
  ],
});
