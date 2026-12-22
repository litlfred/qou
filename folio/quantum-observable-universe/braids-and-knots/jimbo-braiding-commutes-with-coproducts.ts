import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jimbo-braiding-commutes-with-coproducts",
  title: "On $n$ strands the Jimbo braiding commutes with the $U_q(\\mathfrak{gl}_d)$ coproducts",
  lean: {
    ref: "qou:QOU.Braiding.JimboCoproduct.jimbo_braiding_commutes_with_coproducts",
    validation: "not_checked",
  },
  uses: ["prop:colour-singlet-flavour-generator", "prop:colour-singlet-invariants"],
  cites: ["jimbo1986"],
  proofs: ["prf:jimbo-braiding-commutes-with-coproducts"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Lean restated over linear maps (skills/local/matrix-to-end.md; the matrix-use ratchet flagged the file, 0 -> 12). The action of H_{n+1}(q) is now jimboEnd : Hecke R q qi n →ₐ[R] Module.End R (V^{⊗(n+1)}), the library's jimboHeckeHom read through Mathlib's LinearMap.toMatrixAlgEquiv' (toMatrixAlgEquiv'_jimboEnd); jimboEnd_σ (σ_k ↦ Ř_k as the linear map braidOpₗ k, via the entry formula toMatrixAlgEquiv'_braidOpₗ) replaces jimboGen_mulVec and is now the first conjunct of jimbo_braiding_commutes_with_coproducts; jimboEnd_commute replaces jimboHeckeHom_mulVec_comm; jimboEnd_preserves_invariants replaces jimboHeckeHom_preserves_invariants. Mathematical content unchanged; the narrative statement is unchanged. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Promoted from the first paragraph of rem:colour-singlet-flavour-generator-scope (bean qou-o6n0, n-strand half). Lean BraidKnotOctonion/JimboCoproductCommute.lean (namespace QOU.Braiding.JimboCoproduct), over any commutative ring with q·qi = 1, for every n and d: jimboGen_mulVec (the generator matrices of HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower.jimboHeckeHom act by the braiding Ř_k), braidOp_tailOp (Ř_k commutes with any tailed one-strand operator whose two-strand form commutes with Ř), localComm_E and localComm_F (the two-strand identities, colour by colour), braidOp_diagOp (group-like diagonals), jimboHeckeHom_mulVec_comm (extension to every Hecke element), jimbo_braiding_commutes_with_coproducts (the statement) and jimboHeckeHom_preserves_invariants (the corollary). The colours are listed in the reverse of the order of prop:colour-singlet-flavour-generator, which is the order in which jimboHeckeHom has q − q⁻¹ above the diagonal; the relabelling x ↦ d − 1 − x is stated in the proof, not formalised. Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
  tags: ["braid-group", "colour", "hecke-algebra", "quantum-group"],
});
