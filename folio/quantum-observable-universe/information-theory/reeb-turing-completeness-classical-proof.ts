import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-turing-completeness-classical",
  title: "Proof of classical Reeb Turing completeness (cited)",
  uses: ["prop:reeb-turing-completeness-classical"],
  cites: ["cardona2021", "cardona2023"],
});
