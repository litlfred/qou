import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:poincare-lefschetz-borromean",
  renamedFrom: ["conj:poincare-lefschetz-borromean"],
  title:
    "Poincaré–Lefschetz duality on Borromean complement — cohomology ↔ homology of manifold-with-cusps",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.poincareLefschetz_borromean",
    validation: "not_checked",
  },
  provedIn: { cite: "hatcher2002", locator: "Thm 3.43 (Lefschetz duality for a compact orientable manifold with boundary); the H_1 computation is proved in the block" },
  tracking: ["qou-l52o"],
  cites: [
    "lefschetz1926",
    "neumann-zagier1985",
    "hatcher2002",
    "birman1974",
    "thurston1978",
  ],
  tags: [
    "tier:S",
    "poincare-lefschetz",
    "duality-d21",
    "borromean-complement",
    "manifold-with-cusps",
    "cohomology-homology",
    "axiom-class",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Kind changed conjecture -> proposition (owner card 2026-12-11, \"Apply all\"): nothing in the statement is open. H_1 of the exterior is computed in Lean (borromeanH1_equiv); Poincaré–Lefschetz duality is cited (provedIn hatcher2002 Thm 3.43), entering the Lean as the hypothesis PoincareLefschetzH2; Vol = 8G is the cited Thurston value. Formalisation bean qou-l52o. conj:borromean-bloch-group-element dropped from uses: it is a comparison, not an input.",
    },
    { kind: "status", date: "2026-12-11", body: "Narrative brought in line with the re-encoded Lean (commit 9c7e8c31897; owner ruling 2026-12-11 \"Re-encode 3 Lean files\"). Fixed the 2026-11-28 M2 audit error: the volume class now lives in H³(M̄, ∂M̄; ℝ) of the compact exterior M̄, paired with [M̄, ∂M̄], not in \"H³(M) top cohomology\" of the open complement. New section 'What is proved and what is cited': H₁(M̄) ≅ ℤ³ is computed from Artin's action on the actual braid (σ₁σ₂⁻¹)³ (`borromeanH1_equiv`, via `borromeanPerm_eq_one`, `artin_borromean_ne`); the duality H² (M̄, ∂M̄) ≅ H₁(M̄) is the cited hypothesis `PoincareLefschetzH2` (Lefschetz 1926; Hatcher Thm 3.43); `poincareLefschetz_borromean` composes them; Vol(𝓑₃) = 8G is a cited value (Thurston ch. 6 / Adams; `QOU.Archimedean.vol_B3`). Open items 1 and 3 are no longer open (item 1 is the definition of volume, item 3 the cited duality); item 2 kept. NOT changed, for the owner: (a) kind/label stay `conjecture` / prop:poincare-lefschetz-borromean although every part of the statement is a cited theorem, a computation or a definition (M2 audit: KNOWN-THEOREM, relabel as a remark); (b) the tags `axiom-class` and `open-problem` are stale (no axiom-class remains; nothing is open) but are kept, because tags are emitted into the KG node and removing anything from a KG needs the owner's explicit consent (owner 2026-12-03). Former prose, moved here verbatim (no history in the paper, owner 2026-12-07):\n\n*The Borromean complement $\\mathbf{S}^3 \\setminus \\mathcal{B}_3$\nis a 3-manifold with cusps (boundary = 3 disjoint tori).\nPoincaré–Lefschetz duality gives a canonical isomorphism:*\n\n$$\n  H^k(\\mathbf{S}^3 \\setminus \\mathcal{B}_3, \\partial) \\;\\cong\\;\n  H_{3-k}(\\mathbf{S}^3 \\setminus \\mathcal{B}_3),\n$$\n\n*relating cohomology with boundary support to homology.  In\nparticular, writing $M$ for the compact Borromean complement (the\nlink exterior, with $\\partial M$ the three boundary tori),\n$H^2(M, \\partial M) \\cong H_1(M) \\cong \\mathbb{Z}^3$ (the three\nmeridian classes around the three Borromean components).  The duality\npairs the volume form (top cohomology) with the fundamental\nclass (top homology), giving the natural categorical home for\n$\\mathrm{Vol}(\\mathcal{B}_3) = 8G$ as a Poincaré–Lefschetz\npairing.*\n\n## What remains open\n\n1. Verify that the Borromean volume $8G$ arises as a Poincaré–\n   Lefschetz pairing.\n2. Connect to the Bloch-group route: show the regulator $r_2$ and the\n   Poincaré–Lefschetz pairing both produce $8G$ via the\n   `vol-as-motivic-period` framing.\n3. Closing the conjecture needs Poincaré–Lefschetz duality for\n   manifolds with cusps, in the form used above." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict KNOWN-THEOREM. Poincare-Lefschetz duality plus the tautology int vol = Vol; the md wrongly calls H^3(M) the top cohomology of an open manifold. Relabel as a remark.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): 1. Verify that the Borromean volume $8G$ arises as a Poincaré–\n   Lefschetz pairing in Lean — partial Mathlib infrastructure\n   exists (Mathlib's `Topology.Manifold` library).\n\n3. Closing the conjecture needs a Lean class for manifold-with-cusps\n   Poincaré–Lefschetz (partial in Mathlib)." },
  ],
});
