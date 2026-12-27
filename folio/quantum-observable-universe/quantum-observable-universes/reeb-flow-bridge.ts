import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:categorical-reeb-derivation",
  label: "rem:reeb-flow-bridge",
  title: "From classical arithmetic time to the $q$-deformed Reeb flow",
  tags: ["exposition", "reeb-flow", "prime-orbits", "vortex-filaments", "classical-limit"],
  uses: [
    "def:categorical-reeb-derivation",
    "def:reeb-charge-circle",
    "def:brings-coordinate-ring",
    "prop:brings-coordinate-ring-collapse",
  ],
});
