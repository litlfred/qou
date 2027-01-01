import { algorithm } from "../../schema/builders";

export default algorithm({
  label: "alg:collision-height-sdp-certificate",
  title:
    "Rigorous Bounds for the Matrix-Test Collision Height: Factored Word Basis, Chained Relaxation and Exact Rational Cut",
  uses: ["meqou-foundations:thm:mixture-sdp-weak-duality", 
    "meqou-standard-model:prop:collision-no-metastability",
    "meqou-standard-model:def:collision-transition",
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
    script: "computations/probes/collision_height/collision_height_cut_probe.py",
    witness: [
      "computations/probes/collision_height/collision-height-cut-probe.witness.json",
      "computations/probes/collision_height/collision-chain-cut-probe.witness.json",
    ],
    status: "verified",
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
        "The rational certificate is committed as `computations/probes/collision_height/a3-matrix-test-certificate.json` and is checked by the probe in about 11 s. The solver and the chained relaxation remain in the session scratch area; the chained bound is interval-certified but not yet a committed probe. PR #10163.",
    },
  ],
});
