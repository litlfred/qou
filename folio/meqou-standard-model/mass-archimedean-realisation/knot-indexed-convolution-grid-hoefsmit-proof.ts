import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-indexed-convolution-grid-hoefsmit",
  title: "Proof that the Hoefsmit pairing has placement depth 0",
  lean: { ref: "qou:QOU.BraidKnot.HoefsmitEveryItem.hoefsmit_grid_every_item" },
  uses: ["prop:knot-indexed-convolution-grid-hoefsmit", "meqou-foundations:prop:hoefsmit-seminormal-form"],
  cites: ["hoefsmit1974"],
});
