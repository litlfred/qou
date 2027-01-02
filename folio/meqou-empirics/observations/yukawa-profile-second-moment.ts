import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:yukawa-profile-second-moment",
  title: "The second moment of the unit Yukawa profile",
  lean: { ref: "qou:QOU.Transcendental.Nuclear.YukawaSecondMoment.yukawa_second_moment" },
  uses: ["prop:folded-density-radius-law"],
  proofs: ["prf:yukawa-profile-second-moment"],
  tags: ["nuclear-radius", "yukawa"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Beans qou-h1e0 and qou-djv9. Lean, sorry-free: the integrals are stated for the radial weight r e^(-r/a) / a^2, which is 4 pi r^2 times the kernel; the change to spherical coordinates is not formalised. The one analytic step is the Gamma integral." },
  ],
});
