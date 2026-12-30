import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ramified-disc-fusion",
  // lean.ref: the S3 action on the Lagrange resolvents (all three items of the statement).
  lean: {
    ref: "qou:QOU.BringsSurface.RamifiedDiscFusion.ramified_disc_fusion_statement",
    validation: "not_checked",
  },
  title: "Ramified-disc fusion at the foundry boundary",
  tags: [
    "ramified-cover",
    "monodromy",
    "exceptional-divisor",
    "s3-galois",
    "boundary-disc",
  ],
  uses: [
    "meqou-foundations:def:reeb-bundle",
    "def:color-sector-coords",
    "meqou-foundations:rem:rho-s3-holonomy-exposition",
  ],
  proofs: ["prf:ramified-disc-fusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rule 3): the geometric reading and the trailing foundry-boundary paragraph (fusion, monodromy) moved to rem:ramified-disc-fusion-interpretation. New Lean ramified_disc_fusion_statement proves the cyclic and transposition actions on the resolvents over any commutative ring with $\\zeta^2 + \\zeta + 1 = 0$; the older ref resolvent_agreement acted on powers of $\\zeta$, not on resolvents of amplitudes." },
  ],
});
