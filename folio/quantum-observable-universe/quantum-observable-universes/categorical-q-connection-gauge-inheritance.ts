import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-q-connection-gauge-inheritance",
  title: "The categorical $q$-connection inherits the gauge freedom of its base connection",
  uses: [
    "def:categorical-q-connection",
    "prop:categorical-q-connection-unique",
    "prop:categorical-connection-unique",
  ],
  tracking: ["qou-3ovr"],
  tags: ["q-connection", "gauge", "conditional"],
});
