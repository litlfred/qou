import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-algebra-of-flags",
  of: "prop:hecke-algebra-of-flags",
  title: "Proof: the relative position changes by one exchange at a time",
  uses: [
    "prop:hecke-algebra-of-flags",
    "meqou-foundations:prop:hecke-algebra-of-complete-flags",
  ],
});
