import { proof } from "../../schema/builders";

export default proof({
  label: "prf:murphy-basis",
  title: "Proof that the Murphy elements form a basis of $H_n(q)$",
  uses: ["prop:murphy-basis"],
  cites: ["murphy1995", "mathas1999"],
});
