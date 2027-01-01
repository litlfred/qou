import { proof } from "../../schema/builders";

export default proof({
  label: "prf:temperley-lieb-comodule-maps",
  title: "Proof that the Temperley--Lieb diagrams are a basis of the comodule maps",
  of: "prop:temperley-lieb-comodule-maps",
  uses: ["prop:temperley-lieb-comodule-maps"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLRectFibre.temperley_lieb_comodule_maps_every_item" },
});
