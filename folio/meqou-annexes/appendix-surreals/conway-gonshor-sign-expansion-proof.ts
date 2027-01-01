import { proof } from "../../schema/builders";

export default proof({
  label: "prf:conway-gonshor-sign-expansion",
  of: "thm:conway-gonshor-sign-expansion",
  title: "Proof of the theorem on sign expansions",
  uses: ["thm:conway-gonshor-sign-expansion", "def:birthday-grading"],
  cites: ["conway1976", "gonshor1986"],
});
