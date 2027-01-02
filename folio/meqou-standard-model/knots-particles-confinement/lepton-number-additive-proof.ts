import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-number-additive",
  title: "Proof that lepton number is additive and is kept by beta decay",
  uses: ["prop:lepton-number-additive", "def:lepton-number-categorical", "def:antiparticle", "def:beta-decay-skein"],
});
