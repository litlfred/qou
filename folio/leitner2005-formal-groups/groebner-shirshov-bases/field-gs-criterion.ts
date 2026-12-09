import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:field-gs-criterion",
  title: "Proposition 3.1.6",
  tags: ["groebner-shirshov"],
  uses: ["def:admissible-system"],
  provedIn: { cite: "li2002", locator: "Ch. 2, §2.4, Prop. 4.2" },
  cites: ["leitner2005", "li2002"],
});
