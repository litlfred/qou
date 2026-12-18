import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-leaves-in-cells",
  title: "Proof of Proposition 5.6",
  of: "prop:fl-leaves-in-cells",
  uses: ["prop:fl-leaves-in-cells"],
  cites: ["fothleitner2003", "lu1999", "soibelman1991"],
});
