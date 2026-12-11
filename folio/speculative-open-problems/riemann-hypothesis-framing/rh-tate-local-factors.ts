import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-tate-local-factors",
  title: "The finite-place factors of the functional equation are finite Fourier identities",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
    "quantum-observable-universe:def:classical-riemann-zeta",
  ],
  cites: ["tate1967"],
  tags: ["riemann-hypothesis", "functional-equation", "tate-thesis", "algebraic"],
});
