import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-dual-space-derivation",
  title:
    "Per-crossing chirality factor $\\prod_{c} (1 + \\mathrm{sign}(c)\\cdot h)$ from symmetric-channel trace duality",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.ChiralityDualSpaceDerivation.chirality_dual_space_derivation",
    validation: "trivial",
  },
  uses: ["prop:chirality-writhe-ribbon-derivation", "prop:chirality-self-pairing-values"],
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
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `chirality_dual_space_derivation` reads its four parts off the definition $a(\\beta) = \\prod_c (1 + \\mathrm{sign}(c) h)$ of a list product: the per-crossing form unfolds the factor, multiplicativity is `List.prod_append`, the value at $q = 1$ is $h = 0$, and the first-order form is an induction on the list. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
  ],
});
