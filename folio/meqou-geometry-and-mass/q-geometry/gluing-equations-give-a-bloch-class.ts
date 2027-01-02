import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gluing-equations-give-a-bloch-class",
  title: "Gluing equations with symmetric $AB^{\\mathsf T}$ give an element of the Bloch group",
  lean: { ref: "qou:QOU.Archimedean.NeumannZagierBloch.det_smul_nzClass_mem_blochGroup" },
  proofs: ["prf:gluing-equations-give-a-bloch-class"],
  uses: ["prop:charge-form-gives-a-bloch-class", "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class", "cor:figure-eight-bloch-class"],
  cites: ["neumann-zagier1985"],
  tags: ["bloch-group", "gluing-equations", "ideal-tetrahedron", "hyperbolic-volume"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 1). Lean, sorry-free, in `NeumannZagierBloch`: `det_smul_nzClass_mem_blochGroup`, over any nontrivial commutative ring; `adjugate_mul_isSymm` is the symmetry of CA. The proof there goes through the version without matrices in `UniversalGluingRing`." },
  ],
});
