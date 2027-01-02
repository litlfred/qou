import { example } from "../../schema/builders";

export default example({
  interprets: "prop:categorical-reeb-exists",
  label: "ex:categorical-reeb-brings",
  title:
    "The explicit Reeb derivation and Bring's curve",
  tags: ["brings-surface", "reeb", "constructive", "maurer-cartan"],
  uses: [
    "prop:categorical-reeb-exists",
    "ex:reeb-su2",
    "def:brings-coordinate-ring",
    "prop:brings-coordinate-ring-collapse",
    "ex:weight-decomposition-su2",
  ],
  cites: [
    "woronowicz1987-twisted-su2",
    "woronowicz1989",
  ],
});
