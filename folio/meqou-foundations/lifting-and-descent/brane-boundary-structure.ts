import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brane-boundary",
  lean: { ref: "qou:QOU.Torsion.BraneBoundary.brane_boundary_structure_of_splitting",
    validation: "not_checked",
  },
  title: "Structure of the defining boundary",
  tags: ["brane-boundary", "codimension", "blow-up", "chirality"],
  uses: [
    "def:brane-boundary",
    "def:descent-involution",
    "prop:jet-prolongation",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean coverage (independent check: warn, so validation stays not_checked). Covered for split linear maps: A_n is the sum of the image of the ascent and ker r_n; ker r_n is non-zero exactly when the ascent is not onto; the descent projection is idempotent with its image as fixed part. Not covered: item 1, that a non-zero Omega^1 makes the kernel non-zero and the boundary non-empty; the geometry of item 2; the form of the image in item 3." },
    { kind: "note", date: "2026-12-07", body: "The lean.ref `QOU.Torsion.BraneBoundary.brane_boundary_structure_of_splitting` named no declaration; it now exists in `QOU/LiftingDescent/brane_boundary_structure.lean` and conjoins the split-pair lemmas for items (1)-(3). The 2026-11-29 caveat refers to the older `brane_boundary_structure`, which is kept." },
    { kind: "refined-framing", date: "2026-12-07", body: "Statement narrowed to what is proved (owner: \"Fix all as proposed\", 2026-12-07): the non-empty kernel and the idempotence of the descent projection are proved; the codimension bound is conditional on an analyticity assumption, now stated; the exceptional-object and monodromy clauses moved to conj:brane-boundary-exceptional-object and the chirality interface to rem:brane-boundary-chirality-interface. The idempotent formerly called the descent involution is called the descent projection. The previous text read: \"The defining boundary $\\partial A_n$ possesses four key properties: 1. Codimension. In the archimedean realisation, $\\partial A_n$ corresponds to a closed subset in $\\mathcal{S}_n$ of real codimension $\\geq 2$. 2. Exceptional object. At each degeneration locus of the restriction $r_n$, the kernel $\\ker(r_n|_S)$ is isomorphic to a simple object of $\\mathbf{C}$. Archimedianly, this is $\\mathbb{P}^1(\\mathbb{C}) \\cong S^2$, the exceptional divisor of the topological blow-up. 3. Involution symmetry. The descent involution $\\hat{\\tau}_n$ restricts to an endomorphism of $\\partial A_n$. Its fixed subobjects coincide with the monodromy fixed points of the quantum characteristic classes. 4. Chirality interface (archimedean). [...]\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration brane_boundary_structure obtains the four properties from the implication field impl_brane_boundary_structure of BraneBoundaryContext; none of the codimension bound, the exceptional kernel, the involution symmetry or the chirality interface is derived." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Descartes chirality](#rem:archimedean-chirality))" },
  ],
  proofs: ["prf:brane-boundary"],
});
