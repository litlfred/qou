import { proof } from "../../schema/builders";

export default proof({
  label: "prf:separable-algebras-level-k",
  title: "Proof of the list of separable algebras at level $k$",
  lean: { ref: "qou:HeckeTemperleyLieb.KirillovOstrik.kirillovOstrik_every_item" },
  uses: ["prop:separable-algebras-level-k"],
});
