import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-observable-universe-exists",
  title: "Proof of existence of quantum observable universes",
  lean: { ref: "qou:QOU.CartanUniverse.universe_exists_every_item" },
  uses: [
    "prop:quantum-observable-universe-exists",
    "def:quantum-observable-universe",
    "def:fundamental-object",
    "lem:qou-exists-axiom-3",
  ],
  cites: ["woronowicz1988", "kassel1995"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): This witness is checked in Lean with every step proved; `QuantumObservableUniverse.exists_instance` takes the hypotheses of the statement and obtains the model from this construction (`nonempty_qFaithfulQOU`)." },
  ],
});
