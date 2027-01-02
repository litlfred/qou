import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:embeddability-closure",
  title: "Embeddability closure under knot-particle generation",
  tags: [
    "embeddability",
    "genus",
    "torus-knot",
    "generation",
    "descent",
    "localized-knot",
    "spectral-filter",
  ],
  uses: ["prop:torus-knot-generators", "rem:embeddability-closure-spectral-filter"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.embeddability_closure",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Lean (bean qou-t0no): `QOU.MathlibExt.PL.GeomBraid.embeddability_closure` (`QOU/BringsSurface/EmbeddabilityClosure.lean`) proves the statement for polygonal links in $\\mathbb{R}^3$ up to Δ-equivalence. The Seifert genus is `seifertGenus`, the least genus of an embedded oriented triangulated surface with this boundary. Step 1 is `Generated.compType_mem`, Step 2 `braidSurface` with `braidSurface_euler`, Step 3 `components_torus` and `genus_torusType_le`, Step 4 `genus_fourOne_le` and `genus_fiveTwo_le`; `genus_generated_le` is the bound for every $N$. Axioms: propext, Classical.choice, Quot.sound. Not proved there: that these surfaces have the least genus." },
  ],
  proofs: ["prf:embeddability-closure"],
});
