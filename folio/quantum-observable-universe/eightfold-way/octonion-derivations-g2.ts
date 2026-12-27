import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:octonion-derivations-g2",
  title: "The derivations of the octonions form $\\mathfrak{g}_2$, over a ring",
  lean: { ref: "qou:MathlibExt.ThreeSymmetric.G2.actHom_surjective",
    validation: "not_checked",
  },
  uses: ["def:octonion-algebra"],
  cites: ["baez2002"],
  proofs: ["prf:octonion-derivations-g2"],
  tags: ["octonion", "G2", "derivation", "su3", "lie-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/ThreeSymmetricOctonion.lean (with lean/MathlibExt/ThreeSymmetricG2.lean), no sorry and no axiom. The isomorphism is the LieEquiv def G2.equivOctDer, which has no theorem form of its own; lean.ref is its surjectivity G2.actHom_surjective, and injectivity is G2.actHom_injective (needs only 3 a unit, the cube root relation and omega* = omega^2). The action is a Lie homomorphism into derivations by G2.act_mem and G2.lie_act; the norm is multiplicative by octNorm_mul; su(3) as skew trace-free maps is mem_g2Isotropy_iff_trace. Not in the Lean: the match between this S x S^3 product and the multiplication table of def:octonion-algebra." },
  ],
});
