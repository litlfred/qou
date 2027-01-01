import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kennelly-stellar-exact",
  of: "prop:kennelly-stellar-exact",
  title: "Proof of the Kron-exact refinement proposition",
  uses: ["prop:kennelly-stellar-exact", "prop:kron-reduction"],
  lean: { ref: "qou:MathlibExt.Electrical.Network.stellarAll_exact" },
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Front F7 (epic qou-mfx2); owner 2026-11-30: \"add proofs yes.\" Lean, sorry-free, by item. Item 1: `kennelly`, `stellar_exact`; Item 2: `kron_independent`, `kennelly_share`, `share_zero`, `stellarAll_exact`, `stellar_connected`, `stellarAll_effRes`; Item 3: `subdiv_degree`, `mid_share`, `subdiv_exact`, `subdiv_connected`, `subdiv_effRes`; Item 4: `stellar_tet_exact`, `star_mesh_equal`, `refined_positive`; Item 5: `edge_split_not_exact`; Item 6: `clique_one_new`, `fine_cells_le`." },
  ],
});
