import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:poincare-lefschetz-borromean",
  renamedFrom: ["conj:poincare-lefschetz-borromean"],
  proofs: ["prf:poincare-lefschetz-borromean"],
  provedIn: {
    cite: "thurston1978",
    locator: "Ch. 6 (Gromov's norm: Vol = v_3 times the simplicial volume for complete finite-volume hyperbolic 3-manifolds); Lefschetz duality for compact manifolds with boundary from lefschetz1926; Alexander duality is standard",
  },
  title:
    "Lefschetz and Alexander duality, and the simplicial volume, for the Borromean complement",
  cites: [
    "lefschetz1926",
    "gromov1982",
    "thurston1978",
  ],
  tags: [
    "tier:S",
    "poincare-lefschetz",
    "duality-d21",
    "borromean-complement",
    "manifold-with-cusps",
    "cohomology-homology",
    "simplicial-volume",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated by owner card (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\": a cited proposition on the compact core plus the remark rem:poincare-lefschetz-borromean-volume. Was conj:poincare-lefschetz-borromean. Lefschetz and Alexander duality are two separate displayed statements (the old display 'H²(∂B₃) ≅ H₁' was neither); the volume is the Gromov–Thurston simplicial volume, not a duality pairing. The Lean sibling (a hypothesis class whose field pairing_eq_vol encoded the ill-posed pairing) went to the Recycle Bin; the proposition is a cited result with no Lean." },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict KNOWN-THEOREM. Poincare-Lefschetz duality plus the tautology int vol = Vol; the md wrongly calls H^3(M) the top cohomology of an open manifold. Relabel as a remark.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): 1. Verify that the Borromean volume $8G$ arises as a Poincaré–\n   Lefschetz pairing in Lean — partial Mathlib infrastructure\n   exists (Mathlib's `Topology.Manifold` library).\n\n3. Closing the conjecture needs a Lean class for manifold-with-cusps\n   Poincaré–Lefschetz (partial in Mathlib)." },
  ],
});
