import { remark } from "../../schema/builders";

export default remark({
  label: "rem:information-theoretic-time-arrow",
  interprets: "def:information-theoretic-time",
  title: "The arrow of time inherited from the braiding order",
  tags: [
    "information-theory",
    "arrow-of-time",
    "braiding-order",
    "well-ordering",
    "reeb-flow",
  ],
  uses: [
    "def:information-theoretic-time",
    "prop:ordering-jet-compatibility",
    "lem:crossing-application-chains",
    "def:categorical-time",
  ],
  cites: ["grandis2026", "nikolic2017"],
});
