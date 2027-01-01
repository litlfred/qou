import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ns-surreal-bound",
  title:
    "Surreal rate comparison in the $q \\to 1^+$ limit: cascade ceiling versus viscous gap",
  interprets: "meqou-foundations:def:blowup-yekutieli",
  uses: ["meqou-foundations:def:blowup-yekutieli", "conj:critical-exponent", "conj:ns-obstruction-computation", "meqou-annexes:prop:surreal-rate-calculus", "meqou-foundations:def:reeb-epsilon", "meqou-foundations:def:q-from-epsilon"],
  tags: [
    "navier-stokes",
    "surreal",
    "enstrophy",
    "blowup",
    "squeeze",
    "classical-limit",
  ],
  cites: ["conway1976"],
});
