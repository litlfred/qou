import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:q-ns-wellposedness",
  label: "rem:q-ns-proof-strategy",
  title: "Proof strategy: three mechanisms for $q$-deformed regularity",
  uses: [
    "conj:q-ns-nonlinear-uniqueness",
    "prop:quantum-peter-weyl",
    "conj:quantum-peter-weyl-casimir",
  ],
  tags: ["proof-strategy", "regularity", "enstrophy", "UV-damping"],
});
