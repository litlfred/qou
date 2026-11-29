import { definition } from "../../schema/builders";

export default definition({
  label: "def:admissible-system",
  title: "Definition 3.1.1 (Monomials, admissible systems, Gröbner–Shirshov bases)",
  lean: { ref: "ugb:UGB.GrobnerShirshov.AdmissibleOrder", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `UGB.GrobnerShirshov.AdmissibleOrder` (package `ugb`, the unital-groebner-bases folio) is an admissible order on the words of a free monoid, i.e. the free-algebra case $A = TX$ of Remark 3.1.4, which is the only case the thesis uses; the general $\\mathcal{B}$ of 3.1.1.2 is not formalised. Not re-checked in this session." },
  ],
  tags: ["groebner-shirshov", "admissible-system", "s-polynomial"],
  uses: [],
  cites: ["leitner2005", "leitnerpawloski2004"],
});
