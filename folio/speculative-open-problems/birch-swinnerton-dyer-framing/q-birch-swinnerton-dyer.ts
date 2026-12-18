import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-birch-swinnerton-dyer",
  title: "Speculative $q$-deformed Birch and Swinnerton-Dyer conjecture",
  tracking: ["qou-d1td"],
  lean: {
    ref: "qou:QOU.Observations.QBirchSwinnertonDyer",
    validation: "leanok",
  },
  uses: [
    "rem:bsd-bring-h1-and-kummer-torsion-wall",
    "ident:bsd-fibre-rank-identification",
    "quantum-observable-universe:def:categorical-mordell-weil",
  ],
  cites: ["tate1974"],
  tags: [
    "tier:famous",
    "birch-swinnerton-dyer",
    "elliptic-curve",
    "l-function",
    "millennium",
  ],
});
