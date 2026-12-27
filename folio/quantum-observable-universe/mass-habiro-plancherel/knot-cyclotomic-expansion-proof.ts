import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-cyclotomic-expansion",
  of: "thm:knot-cyclotomic-expansion",
  title: "Proof of Habiro's cyclotomic expansion for every knot",
  uses: ["thm:knot-cyclotomic-expansion", "prop:cyclotomic-expansion-criterion"],
  cites: ["murakami-murakami2001"],
});
