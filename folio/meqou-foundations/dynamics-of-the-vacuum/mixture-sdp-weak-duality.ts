import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:mixture-sdp-weak-duality",
  title: "Weak duality for finite-state mixture semidefinite programs",
  lean: {
    ref: "qou:QOU.Confinement.CollisionSDP.weak_duality",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:mixture-sdp-weak-duality"],
  cites: ["lasserre2001", "laurent2003", "simmons-duffin2015"],
  tags: ["sdp-dual", "weak-duality", "exact-certificate", "positivity"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Mathematical weak-duality theorem extracted from Annex F (`alg:collision-height-sdp-certificate`) with its complete proof (`prf:mixture-sdp-weak-duality`); `theorem` kind is justified by the explicit proof and Lean declaration `QOU.Confinement.CollisionSDP.weak_duality` (`validation: \"not_checked\"` preserved from source). The Annex F block remains an `algorithm` specifying the computational SDP procedure and cites this theorem without duplicating `lean.ref`.",
    },
  ],
});
