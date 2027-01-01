import { remark } from "../../schema/builders";

export default remark({
  label: "rem:high-energy-impact-folding-rebound-dynamic-reading",
  interprets: "prop:high-energy-impact-folding-rebound",
  title: "Dynamic reading of the fold and rebound",
  uses: [
    "prop:high-energy-impact-folding-rebound",
    "prop:bipyramid-pachner-stiffening",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge"
  ],
  tags: [
    "rebound-force",
    "restitution-staircase",
    "collision"
  ],
});
