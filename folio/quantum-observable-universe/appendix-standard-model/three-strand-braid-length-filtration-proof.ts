import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-strand-braid-length-filtration",
  of: "prop:three-strand-braid-length-filtration",
  title: "Proof of in the census of short three-strand pure words, the strands become linked as a whole only at length six, where the Borromean cubes carry Gauss triple count plus or minus one",
  lean: { ref: "qou:QOU.StandardModel.BraidLengthFiltrationComponentsAndBrunnianBirth.canonical_genus_pure_connected" },
  uses: ["prop:three-strand-braid-length-filtration"],
});
