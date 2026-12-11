import { definition } from "../../schema/builders";

export default definition({
  label: "def:electrical-network",
  defines: ["electrical-network", "effective-resistance"],
  lean: { ref: "qou:MathlibExt.Electrical.Network.effRes" },
  title: "Finite electrical networks, Kirchhoff's laws and effective resistance",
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
  ],
});
