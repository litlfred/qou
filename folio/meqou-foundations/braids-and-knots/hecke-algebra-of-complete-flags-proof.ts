import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-algebra-of-complete-flags",
  renamedFrom: ["prf:hecke-algebra-of-flags"],
  of: "prop:hecke-algebra-of-complete-flags",
  title: "Proof that the Hecke algebra is the relative-position operator algebra on complete flags",
  uses: ["prop:hecke-algebra-of-complete-flags"],
  cites: ["iwahori1964"],
});
