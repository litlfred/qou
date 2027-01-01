import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:mixture-sdp-weak-duality",
  title: "Weak duality for finite-state mixture semidefinite programs",
  lean: {
    ref: "qou:QOU.Confinement.CollisionSDP.weak_duality",
    validation: "not_checked",
  },
  uses: [],
  cites: ["lasserre2001", "laurent2003", "simmons-duffin2015"],
  tags: ["sdp-dual", "weak-duality", "exact-certificate", "positivity"],
});
