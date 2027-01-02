import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-polarization",
  title: "The polarisation of a photon: linear and circular photons on the $(2,1)$ block",
  lean: { ref: "qou:QOU.StandardModel.PhotonPolarization.photon_polarization", validation: "not_checked" },
  uses: ["def:photon"],
  tags: ["photon", "polarisation", "hecke-algebra", "standard-representation"],
  proofs: ["prf:photon-polarization"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Owner card 2026-12-24 01:29:09Z, \"Prove it and add it\" (bean qou-tvrx; probe PR #17172). Proved in Lean, `QOU/StandardModel/PhotonPolarization.lean`: `disc_conj`, `eigen_conj` (1), `disc_photon` (2), `photon_sq_disc`, `eigenlines`, `no_eigenvector` (3), `linear_of_no_vertex` (4), `circular_iff`, `circular_exists` (5), `disc_vertex` (6), bundled in `photon_polarization`. Over a commutative ordered ring, on the coordinate-free block `PhotonElectronDuality.IsBlock`; `quaternion_isBlock` gives a model. No sorry. No dictionary [φ₁ : λφ₀] and no free constant is used." },
  ],
});
