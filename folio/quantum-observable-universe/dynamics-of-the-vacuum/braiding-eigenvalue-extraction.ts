import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Moved to Dynamics of the Vacuum (owner \"go. implement\" 2026-12-18). The statement assumes a two-dimensional End(V ⊗ V) as a hypothesis, so it never used SU(2) emergence; the uses edge now names the fundamental object and the aether deformation parameter. When V ⊗ V = S²V ⊕ Λ²V over a field, with both summands non-zero, scalar endomorphisms and no morphisms between them, the braiding acts by two scalars (prop:braiding-hecke-relation); with product -1 and λ₊² ≠ -1 it meets the hypothesis." },
    { kind: "note", body: "Lean: `braiding_hecke_extraction` over any nonzero commutative ring, with $1, \\beta$ a basis of $A$; `mem_spectrum_iff` is item 2. Over a field: `exists_basis_of_finrank` (dimension 2 and a non-scalar braiding give the basis) and `braiding_spectrum_field` (the spectrum is $\\{q, -q^{-1}\\}$, and every eigenvalue is a root)." },
    { kind: "note", body: "Pre-transcription Stage-T2 sibling: `QOU.PreTranscription.T2BraidingEigenvalue.braiding_eigenvalue_extraction` proves the ring-level unit/non-unit spectral extraction (`relation_q`, `hecke_relation`, `isUnit_sub_of_isUnit`, `not_isUnit_sub_q`, `not_isUnit_add_qinv`) over any commutative ring $R$ and $R$-algebra $E$, and `root_cases` over any integral domain." },
  ],
  label: "prop:braiding-eigenvalue-extraction",
  title:
    "Extraction of $q$ from the braiding eigenvalues",
  cites: ["kassel1995", "woronowicz1988"],
  tags: [
    "braiding",
    "eigenvalue",
    "substrate-parameter",
    "hecke-algebra",
    "categorical",
  ],
  proofs: ["prf:braiding-eigenvalue-extraction"],
  lean: { ref: "qou:QOU.BraidingHecke.braiding_hecke_extraction",
    validation: "not_checked",
  },
  uses: ["def:fundamental-object", "def:aether-parameter"],
});
