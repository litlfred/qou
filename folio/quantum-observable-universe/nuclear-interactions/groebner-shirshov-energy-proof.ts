import { proof } from "../../schema/builders";

export default proof({
  label: "prf:groebner-shirshov-energy",
  title: "Proof of Energy as a Gröbner--Shirshov invariant of the nuclear braid",
  uses: [
    "thm:groebner-shirshov-energy",
    "prop:hecke-word-length-functional",
    "def:hecke-normal-form",
    "prop:nuclear-groebner-reduction",
    "unital-groebner-bases:thm:ugb-main",
  ],
  cites: ["bergman1978"],
});
