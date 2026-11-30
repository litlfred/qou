import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kron-reduction",
  lean: { ref: "qou:MathlibExt.Electrical.Network.kron_effRes" },
  title: "Kron reduction: the Dirichlet problem, the response map and star–mesh elimination",
  uses: ["def:electrical-network"],
  cites: ["dorfler-bullo2013", "kennelly1899", "curtis-ingerman-morrow1998", "lyons-peres2016"],
  tags: ["electrical-network", "kron-reduction", "schur-complement", "star-mesh", "rayleigh-monotonicity"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F7 (epic qou-mfx2). Lean, sorry-free: `MathlibExt/Electrical/Kron.lean` (`dirichlet_exists`, `dirichlet_unique`, `hext_nonneg`, `hext_le_one`, `kron`, `kronC_symm`, `kronC_nonneg`, `kron_lap`, `kron_liouville`, `kron_effRes`, `kron_ge`, `rayleigh`, `effRes_le_restrict`), `KronTrans.lean` (`kron_connected`, `kron_trans`), `StarMesh.lean` (`kron_erase`, `starMesh_map`, `isUnit_degree_of_constantCoeff`), `StellarMany.lean` (`kron_independent`), `Pushforward.lean` (`effRes_map_le`, `effRes_embed_le`), `NonabelianKron.lean` (`elim_map`, `elim_comm'`, `kron_erase_eq_elim`). The general Schur-complement formula $L_{SS} - L_{SU}L_{UU}^{-1}L_{US}$ is the reading of `kron_lap`; Lean states the response map through the harmonic extension and identifies the matrix pivot only for one vertex (`kron_erase_eq_elim`).",
    },
  ],
});
