import { prose } from "../../schema/builders";

export default prose({
  label: "prose:ring-first-cayley-drift-trace-cores-intro",
  title: "Cleared skew-Cayley unitaries, tetrahedral drift, and trace-action cores",
  uses: [
    "prop:cleared-skew-cayley-unitarity",
    "prop:tetrahedral-drift-sweedler-euler",
    "prop:braided-monodromy-pressure",
    "prop:cleared-algebraic-ellipse-chain",
    "prop:weighted-trace-action-exchange",
    "prop:framing-scalar-full-twist-obstruction",
  ],
  tags: ["ring-first", "skew-cayley", "tetrahedral", "trace-action", "full-twist"],
});
