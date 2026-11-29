import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:buchberger-criterion",
  title: "Theorem 3.1.3 (Buchberger)",
  tags: ["groebner-shirshov", "buchberger", "s-polynomial"],
  uses: ["def:admissible-system", "thm:division"],
  cites: ["leitner2005", "leitnerpawloski2004"],
});
