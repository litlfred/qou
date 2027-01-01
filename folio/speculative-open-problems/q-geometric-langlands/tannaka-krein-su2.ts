import { example } from "../../schema/builders";

export default example({
  interprets: "conj:tannaka-krein-isomorphism",
  label: "ex:tannaka-krein-su2",
  title:
    "Constructive Tannaka--Krein reconstruction for $\\mathrm{SU}_q(2)$",
  tags: ["su2", "tannaka-krein", "constructive", "reconstruction"],
  uses: [
    "conj:tannaka-krein-isomorphism",
    "meqou-foundations:ex:aether-parameter-su2",
    "meqou-foundations:ex:aether-parameter-brings",
    "meqou-foundations:ex:categorical-reeb-brings",
  ],
});
