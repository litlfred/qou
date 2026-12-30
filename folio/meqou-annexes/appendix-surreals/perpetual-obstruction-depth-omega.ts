import { remark } from "../../schema/builders";

export default remark({
  label: "rem:perpetual-obstruction-depth-omega",
  title: "The perpetual obstruction is not a single surreal grade",
  interprets: "meqou-foundations:conj:motivic-perpetual-obstruction-euler",
  lean: { ref: "qou:MathlibExt.HahnOmega.depth_omega_every_item" },
  uses: [
    "meqou-foundations:conj:motivic-perpetual-obstruction-euler",
    "def:surreal-blowup-calculus",
    "rem:conway-normal-form",
    "meqou-geometry-and-mass:rem:tangent-tower-evaluation",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxc. Lean: MathlibExt/HahnOmegaCoefficient.lean, for Hahn series over every ordered commutative ring and every ordered exponent group with an exponent above all multiples of 1. Corrected: the page said that the power with exponent omega is the unique grade below all finite powers, and that non-vanishing at every finite level is equivalent to a non-zero coefficient at that grade. The first is false, and the second does not follow: the coefficient at omega is independent of the finite ones." },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Re-scoped 2026-11-15 (owner decision, PR #7747, bean qou-lx8f): the previous text read: \"asserts that the obstruction $\\kappa_n$ is non-trivial at\n*every* finite tower level $n$.\"",
    },
  ],
});
