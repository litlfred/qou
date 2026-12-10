import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-resolvent-unique",
  title: "Proof of uniqueness of the $q$-resolvent",
  uses: ["prop:q-resolvent-unique"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): In Lean, `q_resolvent_unique` is the displayed computation and `q_resolvent_existsUnique` packages existence and uniqueness for a unit of a monoid." },
  ],
});
