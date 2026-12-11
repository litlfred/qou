import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ramified-disc-fusion",
  // Target: `ramified_disc_fusion` (BraidKnotOctonion/RamifiedDiscFusion.lean).
  // Over any commutative ring with ζ³ = 1 it proves that every permutation
  // of the three sectors is a translation j ↦ j + m or a reflection
  // j ↦ m − j of ℤ/3, and that these act on the (unnormalised) resolvents
  // w_k = Σ_j ζ^{kj} c_j by ζ^{mk}·w_k(c∘σ) = w_k(c), resp.
  // w_k(c∘σ) = ζ^{mk}·w_{−k}(c). `ramified_disc_fusion_cyclic` is the (rgb)
  // case. The geometric reading (fusion, C₃ monodromy) is not part of the
  // proposition and is not formalised.
  lean: {
    ref: "qou:QOU.BraidsKnots.ramified_disc_fusion",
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
    "def:reeb-bundle",
    "def:color-sector-coords",
    "rem:rho-s3-holonomy-exposition",
  ],
  proofs: ["prf:ramified-disc-fusion"],
});
