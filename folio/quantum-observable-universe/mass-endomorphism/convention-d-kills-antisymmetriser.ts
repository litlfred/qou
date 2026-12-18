import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:convention-d-kills-antisymmetriser",
  title:
    "$z = q^{3}/(q^{2}+1)$ is the unique non-trivial Markov trace on $H_3(q)$ whose radical contains the three-strand antisymmetriser",
  lean: {
    ref: "qou:QOU.QBeta.TemperleyLiebTower.antisym_vanishes_iff_two_roots",
    validation: "not_checked",
  },
  uses: [
    "prop:h3-markov-wenzl-weights",
    "prop:corrected-markov-trace",
  ],
  proofs: ["prf:convention-d-kills-antisymmetriser"],
  tags: [
    "temperley-lieb",
    "two-row-markov-trace",
    "markov-trace",
    "wedderburn-weights",
    "characterisation",
    "trace-convention",
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/convention-d-kills-antisymmetriser-0.svg", blockIndex: 0, hash: "53abf8b006ca" },
  ],

});
