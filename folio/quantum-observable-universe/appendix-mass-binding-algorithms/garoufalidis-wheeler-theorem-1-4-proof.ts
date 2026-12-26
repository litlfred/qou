import { proof } from "../../schema/builders";

export default proof({
  label: "prf:garoufalidis-wheeler-theorem-1-4",
  title:
    "Proof: the generalised $q$-hypergeometric equation is modular",
  uses: [
    "prop:garoufalidis-wheeler-theorem-1-4",
    "prop:garoufalidis-wheeler-modularity-on-generators",
  ],
  cites: ["gasper-rahman-2004"],
});
