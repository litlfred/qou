import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-dirac-operator-remark",
  title: "Limits of the categorical Dirac operator",
  interprets: "def:categorical-dirac-operator",
  cites: ["frohlich-grandjean-recknagel1998"],
  uses: [
    "def:categorical-dirac-operator",
    "def:aether-parameter",
    "def:categorical-reeb",
    "def:categorical-q-connection",
  ],
  tags: ["dirac", "connection", "q-deformed"],
});
