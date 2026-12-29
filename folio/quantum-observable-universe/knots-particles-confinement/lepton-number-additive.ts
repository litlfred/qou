import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-number-additive",
  title: "Lepton number is additive and is kept by beta decay",
  lean: { ref: "qou:QOU.Archimedean.leptonNumber_beta" },
  tags: ["lepton-number", "conservation-law", "beta-decay", "coordinate-free"],
  uses: ["def:lepton-number-categorical", "def:antiparticle", "def:beta-decay-skein"],
});
