import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fake-degree-euler-parity",
  renamedFrom: ["prop:fake-degree-euler-not-concentrated"],
  title: "The coinvariant Euler characteristic of $V_\\lambda$ is concentrated only for $(2,2)$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FakeDegreeParity.euler_tableaux_ne_concentrated",
    validation: "leanok",
  },
  uses: [],
  cites: ["macdonald1995", "billey-konvalinka-swanson2020"],
  proofs: ["prf:fake-degree-euler-parity"],
  tags: ["fake-degree", "major-index", "coinvariant-algebra", "limitative"],
});
