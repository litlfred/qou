import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fake-degree-euler-parity",
  renamedFrom: ["prf:fake-degree-euler-not-concentrated"],
  of: "prop:fake-degree-euler-parity",
  title: "Proof that the coinvariant Euler characteristic of $V_\\lambda$ is concentrated only for $(2,2)$",
  uses: ["prop:fake-degree-euler-parity"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FakeDegreeParity.euler_tableaux_ne_concentrated",
    validation: "leanok",
  },
});
