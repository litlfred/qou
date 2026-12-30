import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-simple-modules-restricted",
  title: "Proof of the classification of the simple modules of $H_n(R, q)$",
  lean: { ref: "qou:QOU.BraidKnot.MurphyRestricted.simple_modules_every_item" },
  of: "prop:hecke-simple-modules-restricted",
  uses: ["prop:hecke-simple-modules-restricted", "prop:murphy-basis", "prop:hecke-standard-basis"],
  cites: ["dipper-james1986", "azumaya1951"],
});
