import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-observable-universe-exists",
  title: "Proof of existence of quantum observable universes",
  uses: [
    "prop:quantum-observable-universe-exists",
    "def:quantum-observable-universe",
    "lem:qou-exists-axiom-1",
    "lem:qou-exists-axiom-2",
    "lem:qou-exists-axiom-3",
    "lem:qou-exists-axiom-4",
    "prop:objects-with-duals",
  ],
  cites: [
    "woronowicz1987",
    "woronowicz1988",
    "reshetikhin1991",
    "kassel1995",
    "chari1994guide",
    "majid1995",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): This witness is checked in Lean with every step proved; `QuantumObservableUniverse.exists_instance` takes the hypotheses of the statement and obtains the model from this construction (`nonempty_qFaithfulQOU`)." },
  ],
});
