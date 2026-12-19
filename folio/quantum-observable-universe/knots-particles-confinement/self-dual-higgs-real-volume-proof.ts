import { proof } from "../../schema/builders";

export default proof({
  label: "prf:self-dual-higgs-real-volume",
  title: "Proof that the self-dual Higgs ($4_1$) has a real complex volume",
  of: "prop:self-dual-higgs-real-volume",
  uses: ["prop:self-dual-higgs-real-volume"],
  cites: [
    "murakami-murakami2001",
    "thurston1978",
    "mostow1968",
    "prasad1973",
    "neumann-zagier1985",
    "neumann2004",
    "neumann-reid",
  ],
  lean: {
    ref: "qou:QOU.Knot.SelfDuality.cs_mod_period_zero_or_half",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "The cited inputs (mirror formula, Mostow-Prasad, CS sign change, Neumann CS(4_1)=0, Neumann-Reid) are not formalised (moved from prose)." },
  ],
});
