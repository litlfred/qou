import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-oper-hecke",
  renamedFrom: ["conj:q-oper-hecke"],
  proofs: ["prf:q-oper-hecke"],
  lean: { ref: "qou:CategoryTheory.Eigenobject.skyscraper_eigenobject", validation: "leanok" },
  title: "Points of the spectral side give simple eigensheaves",
  uses: ["def:q-oper", "def:q-hecke-eigensheaf"],
  cites: ["frenkel2007"],
  tags: ["geometric-langlands", "oper", "hecke-algebra", "eigensheaf"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Restated and proved (bean qou-skf0); Lean in `MathlibExt/CategoryTheory/EigenobjectSkyscraper.lean`. The equivalence is a hypothesis of the proposition, in the form of a module category over a commutative ring; its existence is conj:q-geometric-langlands. The earlier text derived the simplicity from the oper condition. That is wrong: `QOperCommRing.heckeSpectralOper` is an oper with invariant lines (`heckeSpectralOper_sym_qRiccati`), and every closed point gives a simple eigensheaf." },
  ],
});
