import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-exponential-exists",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QExponential.exists_in_shuffle_hopf proves only that the structure QExponential is inhabited on any nonempty type, by a trivial witness with $D_q = \\mathrm{id}$; existence and uniqueness of the grouplike $\\exp_q$ in the $q$-shuffle Hopf algebra are not formalised." },
  ],
  title: "Existence of the $q$-exponential grouplike",
  lean: { ref: "qou:QOU.QExponential.exists_in_shuffle_hopf",
    validation: "not_checked",
  },
  uses: ["def:q-exponential"],
  proofs: ["prf:q-exponential-exists"],
  tags: ["existence", "q-exponential", "grouplike", "hopf-algebra"],
});
