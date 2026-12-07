import { example } from "../../schema/builders";

export default example({
  interprets: "conj:tannaka-krein-isomorphism",
  label: "ex:tannaka-krein-su2",
  title:
    "Constructive Tannaka--Krein reconstruction for $\\mathrm{SU}_q(2)$",
  tags: ["su2", "tannaka-krein", "constructive", "reconstruction"],
  uses: [
    "conj:tannaka-krein-isomorphism",
    "quantum-observable-universe:ex:aether-parameter-su2",
    "quantum-observable-universe:ex:aether-parameter-brings",
    "quantum-observable-universe:ex:categorical-reeb-brings",
  ],
});
