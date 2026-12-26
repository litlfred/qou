import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-photon-exponent-three",
  title: "Two neutral photons can multiply to a power of the vertex only at the cube",
  lean: { ref: "qou:QOU.TwoPhotonExponent.k3_iff" },
  uses: ["prop:photon-pair-cubic", "prop:photon-vertex-minimal-neutral", "prop:photon-reflection-block"],
  tags: ["photon", "two-photon", "vertex-cube", "borromean"],
  proofs: ["prf:two-photon-exponent-three"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers TwoPhotonExponent and TwoPhotonIndependence (named choice N3, retired as derived 2026-12-07). Commutative ring; linear independence of 1, V, V^2 is a hypothesis, discharged by a faithful three-dimensional model in a domain. Sorry-free." },
  ],
});
