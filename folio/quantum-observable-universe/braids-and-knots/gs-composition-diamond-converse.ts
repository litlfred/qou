import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gs-composition-diamond-converse",
  title: "Without a Gröbner--Shirshov basis the normal-form words are not a basis",
  interprets: "prop:gs-normal-form-basis",
  lean: { ref: "ugb:UGB.GrobnerShirshov.not_normalFormBasis_of_not_gs" },
  uses: ["prop:gs-normal-form-basis", "def:hecke-normal-form"],
  cites: ["bokutchenli2011"],
  tags: ["groebner-shirshov", "normal-form", "hecke-algebra"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-19",
      body: "Lean: `UGB.GrobnerShirshov.not_normalFormBasis_of_not_gs` (`Quotient.lean`) takes the full equivalence `CompositionDiamond` as a hypothesis; the converse direction (iii) implies (i) is cited from Bokut--Chen--Li Thm. 4.4 and is not formalised. Bean `qou-5pw4`.",
    },
  ],
});
