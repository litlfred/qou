import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-q-ext-deriv-exists",
  title: "Proof of existence of the categorical $q$-exterior derivative",
  uses: ["prop:categorical-q-ext-deriv-exists", "def:categorical-reeb"],
});
