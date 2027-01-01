import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:conway-gonshor-sign-expansion",
  title:
    "Sign expansions of the surreal numbers, their birthdays, and the dyadic rationals",
  tags: [
    "surreal-numbers",
    "sign-expansion",
    "birthday",
    "dyadic-rationals",
    "simplicity",
  ],
  lean: {
    ref: "qou:QOU.AppendixSurreals.conway_gonshor_sign_expansion",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:surreal-conway-gonshor-expansion", "def:birthday-grading"],
  proofs: ["prf:conway-gonshor-sign-expansion"],
  cites: ["conway1976", "gonshor1986"],
});
