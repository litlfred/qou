import { algorithm } from "../../schema/builders";

export default algorithm({
  label: "alg:collision-height-sdp-certificate",
  title:
    "Rigorous Bounds for the Matrix-Test Collision Height: Factored Word Basis, Chained Relaxation and Exact Rational Cut",
  uses: [
    "prop:collision-no-metastability",
    "def:collision-transition",
    "alg:rationalized-dual-slack-certificate",
  ],
  cites: [
    "zhao2004",
    "lasserre2001",
    "laurent2003",
    "simmons-duffin2015",
    "goulart-chen2024",
  ],
  lean: {
    ref: "qou:QOU.Confinement.CollisionSDP.weak_duality",
    validation: "not_checked",
  },
  computation: {
    engine: "python+rust",
    script: "computations/probes/collision_height/exact_cut.py",
    status: "experimental",
  },
  tags: [
    "mba",
    "sdp-dual",
    "collision-height",
    "seminormal-congruence",
    "exact-certificate",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "Scripts are still in the session scratch area and are being promoted to `computations/probes/collision_height/` with witnesses; the `computation.script` path names their destination. The chained lower bound is interval-certified; the full three-particle cut is being certified over Q. Bean and PR: #10163.",
    },
  ],
});
