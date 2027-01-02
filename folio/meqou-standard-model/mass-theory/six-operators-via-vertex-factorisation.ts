import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:six-canonical-knot-operators",
  label: "rem:six-operators-via-vertex-factorisation",
  title:
    "Six canonical knot operators are the named vertex-factorisation instances",
  tags: [
    "vertex-factorisation",
    "knot-operator",
    "s3-galois",
    "reeb-flow",
    "exceptional-divisor",
  ],
  uses: [
    "meqou-geometry-and-mass:prop:six-canonical-knot-operators",
    "meqou-geometry-and-mass:prop:ramified-disc-fusion",
  ],
});
