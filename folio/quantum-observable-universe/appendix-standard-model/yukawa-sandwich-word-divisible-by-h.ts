import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:yukawa-sandwich-word-divisible-by-h",
  title: "Under the sandwich reading every Yukawa row word is h times an algebra element, so it vanishes classically",
  lean: { ref: "qou:QOU.StandardModel.Sm36YukawaVertex.yukawa_word_divisible" },
  uses: ["def:mass-identity"],
  tags: ["yukawa", "hecke", "conditional", "classical-limit"],
  proofs: ["prf:yukawa-sandwich-word-divisible-by-h"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers Sm36YukawaVertex (issue #14066; Reading chosen in PR #14082; Higgs leg T(2,8) of PR #14095). The class YukawaSandwichReading has no instance. It assigns the same sandwich word to all four Yukawa rows; no particle identification is asserted. Sorry-free, no measured value." },
  ],
});
