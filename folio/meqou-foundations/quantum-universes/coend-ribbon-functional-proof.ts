import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coend-ribbon-functional",
  title: "Proof of the time operator as a cocentral functional",
  uses: ["prop:coend-ribbon-functional"],
  cites: ["kassel1995"],
  lean: { ref: "qou:QOU.CoendRibbon.coend_ribbon_functional_every_item" },
});
