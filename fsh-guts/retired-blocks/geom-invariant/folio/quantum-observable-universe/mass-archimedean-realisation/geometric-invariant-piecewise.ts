import { remark } from "../../schema/builders";

export default remark({
  label: "rem:geometric-invariant-piecewise",
  title: "Piecewise geometric invariant $\\mathrm{Geom}(K)$",
  interprets: "def:vacuum-volume-scale",
  uses: [
    "conj:nuclear-word-classification",
    "rem:em-coupling-chern-simons",
  ],
  tags: [
    "thurston-geometrization",
    "volume-conjecture",
    "chern-simons",
    "frobenius-pairing",
    "self-duality",
  ],
});
