import { proof } from "../../schema/builders";

export default proof({
  label: "prf:truncated-invariants-not-independent",
  title: "Proof that truncated knot invariants are never algebraically independent",
  uses: ["prop:truncated-invariants-not-independent"],
});
