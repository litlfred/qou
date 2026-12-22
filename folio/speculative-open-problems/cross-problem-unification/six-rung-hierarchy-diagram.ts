import { remark } from "../../schema/builders";

export default remark({
  label: "rem:six-rung-hierarchy-diagram",
  title: "Poset diagram of the six-rung relational obstruction hierarchy",
  interprets: "rem:six-rung-obstruction-hierarchy",
  uses: [
    "rem:six-rung-obstruction-hierarchy",
  ],
  tags: ["relational-hierarchy", "diagram", "poset", "obstruction"],
});
