import { remark } from "../../schema/builders";

export default remark({
  label: "rem:descent-cocycle-deviation",
  lean: { ref: "qou:QOU.LiftingDescent.descent_cocycle_deviation",
    validation: "not_checked",
  },
  title: "Cocycle deviation recursion at level $n+1$ (hypothesis)",
  tags: ["cocycle", "yekutieli-triple", "central-extension", "cech-cohomology"],
  uses: ["def:yekutieli-triple"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Reclassified from lemma `lem:descent-cocycle-deviation` to remark (owner: \"Fix all as proposed\", 2026-12-07): as a lemma it asserted its own hypothesis. Its former proof block is now the remark `rem:descent-cocycle-deviation-computation`, which shows when the recursion holds. The previous statement read: \"Under the central extension $\\mathfrak{G}_{n+1} \\to \\mathfrak{G}_n$ with local lift data $a_{ij}^{(n)} \\in \\mathcal{O}_M^{\\times}$, assume the cocycle deviation at level $n+1$ is given by the recursion [...]. Then the recursion holds at every level $n$ and for every triple $(i, j, k)$.\"" },
    {
      kind: "caveat",
      date: "2026-11-22",
      body: "**Statement restated 2026-11-22 to what the Lean proves (owner ruling, round-trip pass 3).** The Lean theorem's body is `ctx.claim_cocycle_deviation n i j k`: the recursion is a field of `DescentCocycleContext` and the theorem returns it. So the statement is now the recursion stated as a hypothesis, with no derived content. The former statement also asserted a twisted Čech 2-cocycle equation `d(g) = a_ij · g · a_jk⁻¹` and a class in H²(M, O_M^×); the audit found that equation ill-formed (`d` of a 2-cochain is a 3-cochain, but the right side is indexed by a triple), and the Lean only carries it as a second field (`claim_cech_cocycle`) that nothing uses. Both were dropped. Whether this block should stay a lemma is open. Found by the blind round-trip audit (docs/audits/2026-11-22-roundtrip-blind-audit-pass3.md, block P15).",
    },
  ],
});
