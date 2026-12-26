import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:duality-intertwiner-hermitian",
  title: "A duality intertwiner is an invariant form and rescales to a Hermitian one",
  lean: { ref: "qou:QOU.Eightfold.invariantForm_of_intertwiner" },
  uses: [],
  tags: ["eightfold-way", "real-structure", "hermitian-form", "hilbert-90"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 12). Covers DualityIntertwinerIsHermitianForm (namespace QOU.Eightfold). Over any commutative ring with a ring endomorphism; the signature step is archimedean and is not formalised. Sorry-free." },
  ],
});
