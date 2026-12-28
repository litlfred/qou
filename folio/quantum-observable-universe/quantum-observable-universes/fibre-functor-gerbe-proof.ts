import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fibre-functor-gerbe",
  title: "Proof of Transitions of fibre functors and the $G$-gerbe they form",
  lean: { ref: "qou:MathlibExt.ConnectedGroupoidGerbe.fibre_functor_gerbe" },
  uses: ["prop:fibre-functor-gerbe"],
});
