import { proof } from "../../schema/builders";

export default proof({
  label: "prf:k4-transported-colour-braid-no-go",
  of: "prop:k4-transported-colour-braid-no-go",
  title: "Proof: the transported colour–flavour crossing braids only at the undeformed point",
  lean: {
    ref: "qou:QOU.EightfoldWay.Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.k4YangBaxterDefect_entries_exact",
  },
  uses: ["prop:k4-transported-colour-braid-no-go"],
});
