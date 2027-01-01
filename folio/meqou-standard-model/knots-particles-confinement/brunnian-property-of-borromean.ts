import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brunnian-property-of-borromean",
  title:
    "Brunnian property of $\\mathcal{B}_3$: every two-component sub-link is the unlink",
  lean: {
    ref: "qou:QOU.KnotTheory.Brunnian.borromean_brunnian",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:borromean-brunnian-unlinking", 
    "def:borromean-baryon",
    "rem:borromean-topological-confinement",
  ],
  cites: ["kawauchi1996", "dgkmsv2009"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/ntable_ln_bring_bloch_borromean_probe.py",
    witness:
      "computations/standard_model/ntable-ln-bring-bloch-borromean.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: KNOWN-THEOREM. Borromean rings are Brunnian (classical; Kawauchi 1996). The .md contains a complete braid-level proof. Lean \"proof\" projects the claim from a `LinkEquivalence` class field (self-assuming).", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "**Promoted to `proposition` (2026-11-29, bean `qou-cj01`).** " +
        "Proved unconditionally (`0 sorry`, `0 opaque`, `0` custom axioms) in " +
        "`HeckeTemperleyLieb/BorromeanBrunnianMarkovClosure.lean` and " +
        "`QOU/BraidsAndKnots/Brunnian.lean`: `ClosedBraidEquiv` formalises " +
        "Reidemeister II/III, far commutation, Markov I cyclic conjugation, " +
        "and Markov II positive/negative stabilization across all strand counts, " +
        "with soundness proved over any `[CommRing R]` via the spin-$1/2$ " +
        "Kauffman–Jones quantum trace `jonesClosedBraid_eq_of_equiv`. Artin's " +
        "strand-tracking component deletion `forgetStrand` reduces all three " +
        "two-component sub-links of $(\\sigma_0 \\sigma_1^{-1})^3$ to opposite-sign " +
        "pairs ($\\sigma_0 \\sigma_0^{-1}$ for $c = 0, 2$ and $\\sigma_0^{-1} \\sigma_0$ " +
        "for $c = 1$), each equivalent in one R2 move to `unlinkClosedBraid 2`, " +
        "while `borromeanClosedBraid_not_equiv_unlink3` separates $\\mathcal{B}_3$ " +
        "from $U_3$ (`4 != 14` in `ZMod 37` at $A = 2$).",
    },
  ],
  tags: [
    "tier:S",
    "borromean",
    "brunnian",
    "link-theory",
    "knot-complement",
    "color-confinement",
    "topology",
  ],
});
