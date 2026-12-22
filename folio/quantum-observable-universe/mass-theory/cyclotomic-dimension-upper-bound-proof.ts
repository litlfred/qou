import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-dimension-upper-bound",
  of: "prop:cyclotomic-dimension-upper-bound",
  title: "Upper bound for the cyclotomic dimension count",
  uses: [
    "prop:cyclotomic-dimension-upper-bound",
    "prop:jonquiere-cyclotomic-tate-rationality",
    "prop:cyclotomic-orbit-sum-all-depths",
  ],
  cites: ["lewin1981"],
});
