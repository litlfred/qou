import { definition } from "../../schema/builders";

export default definition({
  label: "def:reeb-epsilon",
  defines: ["reeb-epsilon"],
  title: "The Reeb infinitesimal $\\varepsilon$",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.ReebEpsilon",
    validation: "leanok",
  },
  uses: [
    "def:categorical-reeb-derivation",
    "meqou-annexes:rem:calculus-up-to-epsilon",
  ],
  tags: [
    "reeb",
    "infinitesimal",
    "derivation",
    "surreal",
    "categorical-primitive",
    "classical-limit",
  ],
  cites: ["conway1976", "gonshor1986"],
});
