import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-resolvent-exists",
  title: "Proof of existence of the $q$-resolvent",
  uses: ["prop:q-resolvent-exists"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `q_resolvent_exists` follows these steps, with `diag_mul` for the product rule and `scalar_eq_diag` for the scalar." },
  ],
});
