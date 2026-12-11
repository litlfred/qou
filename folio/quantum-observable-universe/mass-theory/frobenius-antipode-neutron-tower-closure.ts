import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:frobenius-antipode-unifies-chirality-and-tower-reading",
  label: "rem:frobenius-antipode-neutron-tower-closure",
  title:
    "Frobenius-antipode symmetrization closes the neutron tower",
  uses: [
    "rem:frobenius-antipode-unifies-chirality-and-tower-reading",
    "def:six-term-mass-expression",
  ],
  cites: ["kassel1995"],
  tags: [
    "frobenius",
    "antipode",
    "neutron-tower",
    "alpha-blend",
    "catalan",
    "determinant-invariant",
  ],
});
