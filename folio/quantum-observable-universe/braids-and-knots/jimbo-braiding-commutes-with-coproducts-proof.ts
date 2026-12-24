import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jimbo-braiding-commutes-with-coproducts",
  title: "Proof that the n-strand Jimbo braiding commutes with the U_q(gl_d) coproducts",
  uses: ["prop:jimbo-braiding-commutes-with-coproducts", "prop:colour-singlet-flavour-generator"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: BraidKnotOctonion/JimboCoproductCommute.lean, braidOp_tailOp. Former wording: In Lean everything is stated for linear maps on $V^{\\otimes(n+1)}$: the Hecke action is `jimboEnd`, the library's coordinate action `jimboHeckeHom` read through the standard identification of linear maps with their coordinate arrays (`toMatrixAlgEquiv'_jimboEnd`), and it sends $\\sigma_k$ to the braiding $\\check R_k$ as a linear map (`jimboEnd_σ`, from the entry formula `toMatrixAlgEquiv'_braidOpₗ`); a sum of one-strand operators with group-like tails commutes with $\\check R_k$ as soon as its two-strand form does; the two-strand identities for $E$ and $F$ are `localComm_E` and `localComm_F`, the diagonals `braidOp_diagOp`; the passage to all of $H_{n+1}(q)$ is `jimboEnd_commute`, the statement `jimbo_braiding_commutes_with_coproducts`, and the invariant subspace `jimboEnd_preserves_invariants`." },
  ],
});
