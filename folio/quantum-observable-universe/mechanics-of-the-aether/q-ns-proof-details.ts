import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:q-ns-nonlinear-uniqueness",
  label: "rem:q-ns-proof-details",
  title: "Proof details: nonlinear estimates, enstrophy evolution, and uniqueness",
  uses: [
    "conj:q-ns-nonlinear-uniqueness",
    "prop:quantum-peter-weyl",
    "conj:quantum-peter-weyl-casimir",
  ],
  tags: ["proof", "enstrophy", "ladyzhenskaya", "gronwall", "uniqueness"],
});
