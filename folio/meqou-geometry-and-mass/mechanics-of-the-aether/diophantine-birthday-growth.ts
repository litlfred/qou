import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:diophantine-birthday-growth",
  renamedFrom: ["thm:diophantine-birthday-trajectory"],
  title: "Birthday-value collapse versus Liouville--Roth Diophantine sign-trajectory separation",
  lean: { ref: "qou:QOU.AppendixSurreals.diophantine_birthday_trajectory", validation: "leanok" },
  proofs: ["prf:diophantine-birthday-growth"],
  uses: [],
  cites: ["conway1976", "gonshor1986"],
  tags: ["surreal-numbers", "birthday", "sign-expansion", "diophantine", "liouville", "roth"],
});
