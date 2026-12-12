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
    "def:quantum-observable-universe",
    "def:categorical-dirac-operator",
    "rem:rieffel-metric-quotient-faithfulness",
    "def:categorical-instanton",
    "conj:reeb-u1-chart-swap",
    "def:contact-affine-chart",
    "conj:categorical-reeb-exists",
    "ex:categorical-reeb-brings",
    "def:frobenius-hopf-aether",
    "def:adelic-base-ring",
    "speculative-open-problems:rem:yang-mills-surreal-bound",
    "conj:os-reflection-positivity-from-reeb",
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
  interprets: "def:categorical-dirac-operator",
});
