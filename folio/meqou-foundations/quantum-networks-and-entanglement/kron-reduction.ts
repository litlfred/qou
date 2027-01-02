import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kron-reduction",
  lean: { ref: "qou:QOU.QuantumNetworks.kron_reduction_full" },
  title: "Kron reduction: the Dirichlet problem, the response map and star–mesh elimination",
  uses: ["def:electrical-network"],
  cites: ["dorfler-bullo2013", "kennelly1899", "curtis-ingerman-morrow1998", "lyons-peres2016"],
  proofs: ["prf:kron-reduction"],
  tags: ["electrical-network", "kron-reduction", "schur-complement", "star-mesh", "rayleigh-monotonicity"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F7 (epic qou-mfx2). Lean, sorry-free: `MathlibExt/Electrical/Kron.lean` (`dirichlet_exists`, `dirichlet_unique`, `hext_nonneg`, `hext_le_one`, `kron`, `kronC_symm`, `kronC_nonneg`, `kron_lap`, `kron_liouville`, `kron_effRes`, `kron_ge`, `rayleigh`, `effRes_le_restrict`), `KronTrans.lean` (`kron_connected`, `kron_trans`), `StarMesh.lean` (`kron_erase`, `starMesh_map`, `isUnit_degree_of_constantCoeff`), `StellarMany.lean` (`kron_independent`), `Pushforward.lean` (`effRes_map_le`, `effRes_embed_le`), `NonabelianKron.lean` (`elim_map`, `elim_comm'`, `kron_erase_eq_elim`). Item 2 matrix form: `MathlibExt/Electrical/KronSchur.lean` (`lapM`, `lap_eq_sum_lapM`, `kron_schur`, sorry-free, axioms propext/Classical.choice/Quot.sound; 2026-11-30, under the owner's \"prove all assertions you can\"). The one-vertex pivot is `kron_erase_eq_elim`. The sibling `kron-reduction.lean` states items 1–6 and the closing paragraph on rings as one theorem, `QOU.QuantumNetworks.kron_reduction_full`, discharged by these lemmas.",
    },
  ],
});
