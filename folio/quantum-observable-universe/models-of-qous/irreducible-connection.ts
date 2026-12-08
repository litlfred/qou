import { example } from "../../schema/builders";

export default example({
  interprets: "conj:categorical-irreducible",
  label: "ex:irreducible-connection",
  title: "Irreducibility of the connection",
  tags: ["irreducibility", "archimedean"],
  lean: { ref: "qou:QOU.irreducible_connection",
    validation: "leanok",
  },
  uses: ["conj:categorical-irreducible", "ex:c-quantum-observable-universe"],
});
