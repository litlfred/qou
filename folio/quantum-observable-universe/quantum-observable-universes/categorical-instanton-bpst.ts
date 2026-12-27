import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-instanton-bpst",
  title: "Descent of the classical instanton",
  uses: ["def:categorical-instanton", "prop:categorical-instanton-exists"],
  tracking: ["qou-vqbn"],
  cites: ["belavin-polyakov-schwartz-tyupkin1975"],
  tags: ["existence", "instanton", "descent"],
});
