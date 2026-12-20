import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-dual-space-derivation",
  title:
    "Per-crossing chirality factor $\\prod_{c} (1 + \\mathrm{sign}(c)\\cdot h)$ from symmetric-channel trace duality",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.ChiralityDualSpaceDerivation.chirality_dual_space_derivation",
    validation: "not_checked",
  },
  uses: ["prop:chirality-writhe-ribbon-derivation", "conj:chirality-from-frobenius-self-pairing"],
  proofs: ["prf:chirality-dual-space-derivation"],
  tags: [
    "chirality",
    "dual-space",
    "wedderburn",
    "symmetric-channel",
    "per-crossing",
    "term-5",
    "derivation",
  ],
});
