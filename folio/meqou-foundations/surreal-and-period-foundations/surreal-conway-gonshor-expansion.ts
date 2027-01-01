import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:surreal-conway-gonshor-expansion",
  renamedFrom: ["thm:conway-gonshor-sign-expansion"],
  title: "Conway--Gonshor sign expansions of the surreal numbers, birthdays, and dyadic rationals",
  lean: {
    ref: "qou:QOU.AppendixSurreals.conway_gonshor_sign_expansion",
    validation: "leanok",
  },
  uses: ["def:surreal-birthday-grading"],
  proofs: ["prf:surreal-conway-gonshor-expansion"],
  cites: ["conway1976", "gonshor1986"],
  tags: ["surreal-numbers", "sign-expansion", "birthday", "dyadic-rationals", "simplicity"],
});
