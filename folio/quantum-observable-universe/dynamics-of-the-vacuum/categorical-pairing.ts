import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-pairing",
  title: "Pairing of two particles",
  tags: ["category-theory", "ribbon", "pairing", "dirac", "pre-transcription"],
  defines: ["categorical-pairing"],
  lean: { ref: "qou:MathlibExt.CategoricalPairing.diracPairing", validation: "not_checked" },
  uses: ["prop:braiding-dirac-twist-defect", "def:odd-dirac-operator", "def:categorical-interaction", "def:categorical-trace"],
  cites: ["turaev1994", "joyal1993"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner card 2026-12-28 17:26Z (\"Open draft pull requests for the pairing page and chapters?\"), option verbatim \"All four, as drafts\". The form of the definition is the owner's, 17:03Z, verbatim: \"try using this <P | Q> = cap_Y ∘ (P ⊗ Q) ∘ D² ∘ cup_Y\". D² replaces a power T^n of the meeting (owner 17:01Z: \"why index n?  why not just single twist?\"); repeats are ex:pairing-repeats." },
  ],
});
