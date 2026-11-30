import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kron-reduction",
  of: "prop:kron-reduction",
  title: "Proof of the Kron reduction proposition",
  uses: ["prop:kron-reduction", "def:electrical-network"],
  lean: { ref: "qou:MathlibExt.Electrical.Network.kron_effRes" },
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Front F7 (epic qou-mfx2); owner 2026-11-30: \"add proofs yes.\" Lean, sorry-free, by item. Item 1: `dirichlet_unique`, `dirichlet_exists`, `hext_nonneg`, `hext_le_one`; Item 2: `sum_ebasis`, `kron_lap`, `kronC_symm`, `kronC_nonneg`; Item 2 matrix form: `kron_schur`, `lap_hext_split`; Item 3: `kron_liouville`, `kron_effRes`, `kron_ge`; Item 4: `hext_restrict`, `kron_trans`, `connected_of_liouville`, `kron_connected`; Item 5: `kron_erase`, `kron_independent`; Item 6: `effRes_map_le`, `effRes_embed_le`, `rayleigh`, `effRes_le_restrict`; Ring statements: `starMesh_map`, `elim_map`, `isUnit_degree_of_constantCoeff`, `schur_inv₁₁`, `schur_inv₂₂`, `elim_comm'`." },
  ],
});
