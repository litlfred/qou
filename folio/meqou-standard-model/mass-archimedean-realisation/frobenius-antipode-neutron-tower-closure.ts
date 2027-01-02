import { remark } from "../../schema/builders";

export default remark({
  interprets: "ident:frobenius-antipode-unifies-chirality-and-tower",
  label: "rem:frobenius-antipode-neutron-tower-closure",
  title:
    "Frobenius-antipode symmetrization closes the neutron tower",
  uses: [
    "ident:frobenius-antipode-unifies-chirality-and-tower",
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
