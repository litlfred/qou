import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-dimension-equality",
  of: "prop:cyclotomic-dimension-equality",
  title: "Counting a spanning set",
  uses: ["prop:cyclotomic-dimension-equality", "prop:cyclotomic-dimension-upper-bound"],
});
