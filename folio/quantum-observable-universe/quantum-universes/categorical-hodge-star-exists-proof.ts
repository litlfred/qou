import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-hodge-star-exists",
  title: "Proof of existence of the categorical Hodge star",
  uses: [
    "prop:categorical-hodge-star-exists",
    "def:categorical-hodge-star",
    "def:quantum-universe",
    "def:frobenius-pairing",
    "def:snake-identity",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.CategoricalHodgeStar.exists` proves only that every object carries an involution, witnessed by the identity; it does not involve forms, the volume form or the defining identity." },
  ],
});
