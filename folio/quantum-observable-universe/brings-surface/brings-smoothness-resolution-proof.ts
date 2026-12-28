import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brings-smoothness-resolution",
  title: "Proof of the smoothness of Bring's surface and the intrinsic resolution",
  lean: { ref: "qou:QOU.BraidKnotOctonion.BringSmoothRing.bring_smooth_every_item" },
  uses: [
    "prop:brings-smoothness-resolution",
    "prop:color-elliptic",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration proves the Vandermonde factorisation, the two-value argument and the resulting transversality at every nonzero point of the cone, and for item 2 the identity $x_i^2+x_j^2-2\\bigl(\\tfrac{x_i+x_j}2\\bigr)^2=\\tfrac{\\delta^2}2$, together with $\\delta=0\\iff x_i=x_j$; the implicit-function step that relates $\\delta^2$ to $z-z_c$ is not formalised." },
  ],
});
