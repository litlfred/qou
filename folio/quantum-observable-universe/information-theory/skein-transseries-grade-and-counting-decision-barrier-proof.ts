import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-transseries-grade-and-counting-decision-barrier",
  of: "prop:skein-transseries-grade-and-counting-decision-barrier",
  title:
    "Proof of transseries grade separation, logical independence of the Toda transfer, and independence of Kummer specializations",
  uses: [
    "prop:skein-transseries-grade-and-counting-decision-barrier",
    "prop:bounded-width-trace-cost",
    "prop:jvw-tractable-orders",
    "prop:cocenter-trace-and-outer-derivation-wall",
  ],
  cites: [
    "jaeger1990",
    "arora2009",
    "aaronsonwigderson2009",
    "conway1976",
    "mulmuleysohoni2001",
  ],
});
