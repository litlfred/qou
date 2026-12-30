import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lqg-adm-ashtekar-comparison",
  title:
    "QOU as the categorical resolution of ADM, Ashtekar, and Smolin--Rovelli",
  tags: [
    "loop-quantum-gravity",
    "adm",
    "ashtekar",
    "spin-network",
    "spin-foam",
    "kodama-state",
    "wheeler-dewitt",
    "barbero-immirzi",
    "comparison",
  ],
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-dirac-operator",
    "meqou-foundations:rem:rieffel-metric-quotient-faithfulness",
    "meqou-foundations:def:categorical-instanton",
    "meqou-foundations:prop:reeb-u1-chart-swap",
    "meqou-foundations:def:contact-affine-chart",
    "meqou-foundations:conj:categorical-reeb-exists",
    "meqou-foundations:ex:categorical-reeb-brings",
    "meqou-foundations:def:frobenius-hopf-aether",
    "meqou-foundations:def:adelic-base-ring",
    "meqou-foundations:prop:crossing-energy-gap",
    "meqou-annexes:conj:os-reflection-positivity-from-reeb",
  ],
  cites: [
    "ashtekar1986",
    "barbour-bertotti1982",
    "earman1989",
    "leibniz-clarke1717",
    "rovelli1995",
    "rovelli1996",
    "rovelli2004",
    "thiemann2007",
  ],
  interprets: "meqou-foundations:def:categorical-dirac-operator",
});
