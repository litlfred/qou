import { proof } from "../../schema/builders";

export default proof({
  label: "prf:joint-galois-braid-figure-8-verified",
  title: "Proof that bar intertwines the braid action on the figure-8 cell",
  of: "prop:joint-galois-braid-figure-8-verified",
  uses: ["prop:joint-galois-braid-figure-8-verified"],
  lean: { ref: "qou:QOU.BringsSurface.HoefsmitBarSelfDual.figure_8_bar_equivariant" },
});
