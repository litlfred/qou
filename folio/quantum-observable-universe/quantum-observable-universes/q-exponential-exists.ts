import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-exponential-exists",
  authorNotes: [
    { kind: "caveat", body: "The proved statement is the one-variable model $R[[x]]$ with the $q$-shuffle coproduct (`q_exponential_exists`). Uniqueness in a general $q$-shuffle Hopf algebra is the separate conditional result `prop:q-exponential-unique`." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"; uniqueness there is the [conditional uniqueness](#prop:q-exponential-unique), which rests on flow rigidity\" (forward link to the proposition two blocks later.)" },
  ],
  title: "Existence of the $q$-exponential grouplike",
  lean: { ref: "qou:QOU.QExponentialExists.q_exponential_exists",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter", "def:q-exponential"],
  proofs: ["prf:q-exponential-exists"],
  tags: ["existence", "q-exponential", "grouplike", "hopf-algebra"],
});
