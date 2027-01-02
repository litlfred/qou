import { proof } from "../../schema/builders";

export default proof({
  label: "prf:birman-murakami-wenzl-relations-on-a-self-dual-strand",
  of: "prop:birman-murakami-wenzl-relations-on-a-self-dual-strand",
  title: "Proof: The Birman–Murakami–Wenzl relations on a self-dual strand",
  uses: ["prop:birman-murakami-wenzl-relations-on-a-self-dual-strand"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.BraidedTensorPowerAction.isBMWRep_strand" },
});
