import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:crossing-is-a-phase-times-five-tiles",
  title: "A crossing is a phase times five tiles",
  lean: { ref: "qou:MathlibExt.TileIntegral.braiding_entry", validation: "leanok" },
  proofs: ["prf:crossing-is-a-phase-times-five-tiles"],
  uses: [],
  cites: ["kassel1995"],
  tags: ["braiding", "quantum-dilogarithm", "r-matrix"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean, sorry-free, standard axioms: `braiding_entry`, from `raise_entry` and `raise_eq`. That the coefficients `raise` are those of the powers of a raising operator is `raise_pow`. That the first expression is the entry of the R-matrix is the textbook formula (the book was not opened for the normalisation of E and F) and is not formalised; the equality holds for every integer a; the theorem is the equality of the two expressions, for the positive crossing. The module is `MathlibExt/TileIntegral/Crossing.lean`." },
  ],
});
