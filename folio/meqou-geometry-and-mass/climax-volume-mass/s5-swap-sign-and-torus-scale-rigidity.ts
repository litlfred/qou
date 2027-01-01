import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-swap-sign-and-torus-scale-rigidity",
  renamedFrom: ["prop:meson-swap-scale-uniformity"],
  title: "Sign separation of $S_5$ involutions and torus-scale rigidity at $[2]_q = 2$",
  uses: ["prop:bring-quotient-involution-genus"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonSwapAndScaleUniformity.uniform_scale_eq_inv_p_iff" },
  tags: ["brings-surface", "symmetric-group", "habiro-norm", "commutative-ring"],
  proofs: ["prf:s5-swap-sign-and-torus-scale-rigidity"],
});
