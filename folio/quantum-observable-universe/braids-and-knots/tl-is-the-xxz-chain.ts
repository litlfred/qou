import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tl-is-the-xxz-chain",
  title:
    "The production trace computes in the algebra of a one-dimensional spin chain",
  interprets: "prop:aether-massive-regime",
  uses: ["prop:aether-massive-regime", "prop:temperley-lieb-sum-open-xxz-chain", "def:two-row-stratum"],
  cites: ["jones1985", "jimbo1986"],
  computation: {
    script: "computations/onedim/tl_is_the_xxz_chain_probe.py",
    engine: "python+mpmath",
    status: "verified",
  },
  tags: [
    "temperley-lieb",
    "spatially-one-dimensional",
    "spin-chain",
    "two-row-markov-trace",
    "bethe-string",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The n-site identity is now prop:temperley-lieb-sum-open-xxz-chain, proved for every n over any commutative ring. The sentence saying that it was only verified numerically is removed; the probe stays as a cross-check." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The matrix identity above is verified numerically at both documented substrate anchors, to the precision of the computation, rather than formalised; the proposition's Lean covers the scalar identities on which it rests, not the assembly. The coefficient of the boundary term was initially transcribed with the wrong sign, and the discrepancy was resolved by solving for the coefficients from the matrix entries; the witness script records this, and the coefficients should not be restored to a remembered form without re-running it." },
  ],
});
