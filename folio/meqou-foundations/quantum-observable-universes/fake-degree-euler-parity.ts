import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fake-degree-euler-parity",
  title: "Coinvariant fake-degree Euler characteristic is concentrated in one parity only for $\\lambda = (2, 2)$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FakeDegreeParity.euler_tableaux_ne_concentrated",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:fake-degree-euler-parity"],
  cites: ["macdonald1995", "billey-konvalinka-swanson2020"],
  tags: ["fake-degree", "major-index", "coinvariant-algebra", "limitative"],
});
