import { prose } from "../../schema/builders";

export default prose({
  label: "sec:incompleteness-horizon-intro",
  uses: [
    "meqou-foundations:lem:crossing-application-chains",
    "meqou-foundations:rem:no-goedel-closed-chains",
  ],
  cites: [
    "goedel1931",
    "turing1936",
    "lawvere1969",
    "lawvere1973",
  ],
});
