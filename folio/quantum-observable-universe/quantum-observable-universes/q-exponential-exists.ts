import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-exponential-exists",
  authorNotes: [
    { kind: "caveat", body: "The proved statement is the one-variable model $R[[x]]$ with the $q$-shuffle coproduct (`q_exponential_exists`). Uniqueness in a general $q$-shuffle Hopf algebra is the separate conditional result `prop:q-exponential-unique`." },
  ],
  title: "Existence of the $q$-exponential grouplike",
  lean: { ref: "qou:QOU.QExponentialExists.q_exponential_exists",
    validation: "not_checked",
  },
  uses: ["def:q-exponential"],
  proofs: ["prf:q-exponential-exists"],
  tags: ["existence", "q-exponential", "grouplike", "hopf-algebra"],
});
