import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-hodge-splitting-s5",
  title: "$S_5$-equivariant Hodge splitting of Bring's first cohomology over a commutative ring",
  uses: [
    "prop:bring-h1-multiplicity-plane",
    "prop:bring-harmonic-types",
    "prop:bring-holomorphic-differentials",
    "prop:genus-four-large-actions",
    "lem:bring-map-euler-characteristic",
  ],
  cites: ["farkas-kra1992"],
  lean: { ref: "qou:MathlibExt.BringHodgeSplitting.hodge_splitting" },
  tags: ["brings-surface", "cohomology", "hodge", "symmetric-group", "commutative-ring"],
});
