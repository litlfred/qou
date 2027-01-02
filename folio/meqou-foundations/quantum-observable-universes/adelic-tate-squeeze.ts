import { remark } from "../../schema/builders";

export default remark({
  label: "rem:adelic-tate-squeeze",
  title:
    "Restricted-product surreal valuations: local $\\varepsilon_v$ orders across places",
  interprets: "prop:adelic-reeb-restricted-product",
  uses: ["prop:adelic-reeb-restricted-product", "def:q-from-epsilon", "meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze", "meqou-annexes:rem:conway-normal-form"],
  tags: [
    "adeles",
    "tate-thesis",
    "fourier-transform",
    "euler-product",
    "surreal",
    "squeeze",
    "local-global",
  ],
  cites: ["conway1976",
    "tate1967",
  ],
});
