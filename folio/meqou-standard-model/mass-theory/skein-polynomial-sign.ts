import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-polynomial-sign",
  title: "The sign of the nuclear Skein polynomial",
  tags: ["skein-polynomial", "transfer-matrix", "markov-trace", "positivity", "nuclear"],
  lean: { ref: "qou:QOU.MassTheory.SkeinSign.skein_sign",
    validation: "not_checked",
  },
  uses: ["prop:skein-polynomial-transfer-matrix"],
});
