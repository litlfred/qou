import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:field-normal-forms",
  title: "Proposition 3.1.5",
  tags: ["groebner-shirshov", "normal-forms"],
  uses: ["def:admissible-system"],
  provedIn: { cite: "li2002", locator: "Ch. 2, §2.3, Thm. 3.1" },
  cites: ["leitner2005", "li2002"],
});
