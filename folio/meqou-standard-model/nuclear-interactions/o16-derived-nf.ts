import { example } from "../../schema/builders";

export default example({
  label: "ex:o16-derived-nf",
  title: "O-16: doubly magic at $Z = N = 8$",
  interprets: "rem:nuclear-operator-regimes",
  tags: [
    "oxygen",
    "normal-form",
    "derived",
    "doubly-magic",
    "magic-number",
    "shell-closure",
    "inductive-reduction",
  ],
  uses: [
    "rem:nuclear-operator-regimes",
    "prop:inductive-gb-reduction",
    "rem:periodic-table-demand",
  ],
});
