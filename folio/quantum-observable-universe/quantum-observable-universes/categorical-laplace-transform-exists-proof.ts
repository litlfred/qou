import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-laplace-exists",
  title: "Proof of existence of the categorical Laplace transform",
  uses: ["prop:categorical-laplace-exists", "prop:q-exponential-exists", "conj:categorical-laplace-monoidal"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \" and is stated separately as [a conjecture](#conj:categorical-laplace-monoidal)\" (forward link to the conjecture next in reading order.)" },
  ],
});
