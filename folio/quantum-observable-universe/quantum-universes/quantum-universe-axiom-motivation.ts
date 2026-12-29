import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-universe",
  label: "rem:quantum-universe-axiom-motivation",
  title: "Physical motivation for the quantum-universe axioms",
  tags: [
    "quantum-universe",
    "braiding",
    "frobenius-hopf",
    "spherical",
    "motivation",
    "so3",
  ],
  uses: ["def:quantum-universe", "def:categorical-time", "def:quantum-universe-model", "conj:fibre-polynomial-growth"],
  cites: [
    "lawvere1963",
    "toen-vaquie2009",
    "pareigis1971",
    "vandaele1998",
    "lyubashenko1995",
    "bartlett-rudolph-spekkens2007",
    "giacomini-castro-ruiz-brukner2019",
    "vanrietvelde-hohn-giroud-castro-ruiz2020",
    "cooper-long1997",
    "bigelow1999",
    "ulbrich1990",
    "klimyk-schmudgen1997",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Fibre rank two follows given named choice N46 (conj:fibre-polynomial-growth); positive-definite unitarity then follows algebraically. Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix R9." },
  ],
});
