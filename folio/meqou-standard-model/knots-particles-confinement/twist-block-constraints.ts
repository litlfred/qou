import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twist-block-constraints",
  title: "The confinement constraints are twist–trace inequalities",
  lean: { ref: "qou:QOU.TwistBlockConstraints.twist_block_constraints" },
  uses: [
    "prop:live-blocks-audible",
    "meqou-foundations:prop:full-twist-twists",
    "prop:photons-cannot-hear-tl-kernel",
    "prop:gamma-gamma-endpoint-selection",
    "def:confined-particle",
    "meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks",
  ],
  cites: ["wenzl1988", "morton-2001-skein-murphy"],
  tags: ["confinement", "ilp", "full-twist", "ribbon", "markov-trace", "wedderburn-blocks", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "`QOU.TwistBlockConstraints.twist_block_constraints` has the four items of the statement together." },
    { kind: "status", date: "2026-12-22", body: "The twist scalar of every block, for every number of strands, is proved in `QOU.SchurWeyl.JucysMurphySpectrum.fullTwist_scalar`." },
    {
      kind: "note",
      date: "2026-12-14",
      body: "Step 6 part 1 of the drum restatement (owner card 2026-12-14, \"Constraints plus twist cost\": prove the ILP constraints through the ribbon twist). Lean `QOU.TwistBlockConstraints` over any commutative ring, no matrices, no division: `aeval_mul_eigen`, `twist_projector`, `interp_twist`, `twist_trace_constraint`, `constraint_iff_twist_trace`, `constraint_iff_twist_trace_neg`, `fullTwist_mul_antisym`. The twist scalars q^6 and 1 on the blocks (3) and (2,1) of H_3 are the case n = 3 of `JucysMurphySpectrum.fullTwist_scalar`. The twist cost of part 2 is the separate preregistered probe on PR #14301.",
    },
    { kind: "note", date: "2026-12-14", body: "(Superseded 2026-12-22.) Lean statement pending for the two cited twist scalars q^6 and 1 (moved from prose)." },
  ],
});
