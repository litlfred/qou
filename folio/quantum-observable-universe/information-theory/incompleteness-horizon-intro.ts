import { prose } from "../../schema/builders";

export default prose({
  label: "sec:incompleteness-horizon-intro",
  uses: [
    "lem:crossing-application-chains",
    "rem:no-goedel-closed-chains",
  ],
  cites: [
    "goedel1930",
    "goedel1931",
    "turing1936",
    "lawvere1969",
    "lawvere1973",
  ],
});
