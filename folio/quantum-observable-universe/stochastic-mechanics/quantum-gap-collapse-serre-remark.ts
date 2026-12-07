import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-gap-collapse-serre-duality",
  title: "The classical limit of the aether algebra and Serre duality are pending",
  uses: ["thm:quantum-gap-collapse"],
  cites: ["hartshorne-1977"],
  tags: ["classical-limit", "serre-duality", "bring-curve", "pending"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Added on the owner's ruling (card \"Approve and add a remark\", thread \"Back knots, observation and fluid proofs with Lean\"). Tracks bean qou-3fxj." },
    { kind: "caveat", date: "2026-12-07", body: "Open point for the owner: a commutative Hopf algebra is the coordinate ring of an affine group scheme, while Bring's curve is a projective curve of genus 4 and carries no group structure. The expected target therefore needs a precise sense (an affine chart, a homogeneous coordinate ring, or a Hopf structure on a related object such as the Jacobian) before a Lean statement can be written." },
  ],
});
