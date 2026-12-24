import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-instanton-exists",
  title: "Existence of categorical instantons",
  uses: ["def:categorical-instanton"],
  tracking: ["qou-vqbn"],
  cites: ["belavin-polyakov-schwartz-tyupkin1975"],
  tags: ["existence", "instanton", "self-duality"],
});
