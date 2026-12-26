import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:isotropic-vector-transverse-space",
  title: "The transverse space of an isotropic vector",
  lean: { ref: "qou:QOU.Observations.PhotonPolarisationCount.two_polarisations",
    validation: "not_checked",
  },
  cites: ["wigner1939"],
  proofs: ["prf:isotropic-vector-transverse-space"],
  tags: ["bilinear-form", "isotropic-vector", "transverse-space", "gauge-invariance", "photon-polarisation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/PhotonPolarisationCount.lean, no sorry and no axiom. Part 1 is gauge_invariant and phys_isometry, for the linear equivalence physEquiv (a def, built from toTransverse, toTransverse_surjective and ker_toTransverse); part 2 is splitEquiv (a def) and transverse_rank, and two_polarisations, named by lean.ref, is the case rank 4; part 3 is contactTransverseEquiv (a def) and finrank_contactTransverse. The freeness and finiteness of the transverse space are hypotheses in Lean ([Module.Free], [Module.Finite]), stated as such here. Part 3's identification with part 2 (B = diag(1, −w², −w²), k = (E, a, b), n = (u, 0, 0)) is a direct check in the prose; the Lean states part 3 directly (contactPairing, contactTransverse: kernel of the pairing with (E, a, b) and of the first coordinate). Moved from sm-qed/ (prose-only chapter) to quantum-networks-and-entanglement/ (chap:quantum-networks-entanglement, sec:maxwell-emergence-cartan-hodge) on 2026-12-26 per review; not yet placed in a manifest." },
  ],
});
