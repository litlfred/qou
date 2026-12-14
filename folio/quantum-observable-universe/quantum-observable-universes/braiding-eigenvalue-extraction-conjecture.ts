import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:braiding-eigenvalue-extraction-conjecture",
  title: "The braiding acts by scalars and satisfies the Hecke relation",
  uses: ["prop:braiding-eigenvalue-extraction", "thm:su2-emergence", "def:aether-parameter"],
  cites: ["kassel1995"],
  tags: ["braiding", "eigenvalue", "hecke-algebra", "conditional"],
  tracking: ["qou-ga2n"],
});
