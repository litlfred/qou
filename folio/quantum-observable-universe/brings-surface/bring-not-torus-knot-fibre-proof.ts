import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-not-torus-knot-fibre",
  of: "prop:bring-not-torus-knot-fibre",
  title: "Proof of the genus-four Milnor fibres of the saturating torus knots are not Bring's curve: S5 has no element of order 9, 15 or 18",
  lean: { ref: "qou:QOU.AlphaEM.Saturation.perm5_no_order_15" },
  uses: ["prop:bring-not-torus-knot-fibre"],
});
