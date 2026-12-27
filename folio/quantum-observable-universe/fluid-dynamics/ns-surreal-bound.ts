import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ns-surreal-bound",
  title:
    "Surreal rate comparison in the $q \\to 1^+$ limit: cascade ceiling versus viscous gap",
  interprets: "def:blowup-yekutieli",
  uses: ["def:blowup-yekutieli", "conj:critical-exponent", "conj:ns-obstruction-computation", "prop:surreal-rate-calculus", "def:reeb-epsilon", "def:q-from-epsilon"],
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
