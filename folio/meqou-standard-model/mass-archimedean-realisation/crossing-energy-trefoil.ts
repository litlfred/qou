import { example } from "../../schema/builders";

export default example({
  label: "ex:crossing-energy-trefoil",
  title: "Crossing energy and binding in the trefoil",
  interprets: "def:crossing-energy",
  uses: [
    "def:crossing-energy",
    "ex:topological-mass-trefoil",
    "rem:borromean-topological-confinement",
    "meqou-geometry-and-mass:def:mass-identity",
    "def:hadron",
    "prop:hadron-exists",
  ],
  tags: ["crossing-energy", "trefoil", "example"],
});
