import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-antipode-unifies-chirality-and-tower-reading",
  title:
    "The bar antipode $S\\colon \\sigma \\leftrightarrow \\sigma^{-1}$ as the common source of chirality and neutron-tower closure",
  interprets: "lem:frobenius-antipode-unifies-chirality-and-tower",
  uses: [
    "lem:frobenius-antipode-unifies-chirality-and-tower",
    "prop:chirality-dual-space-derivation",
    "def:six-term-mass-expression",
  ],
  cites: ["kassel1995"],
  tags: ["frobenius", "antipode", "chirality", "neutron-tower", "unification"],
});
