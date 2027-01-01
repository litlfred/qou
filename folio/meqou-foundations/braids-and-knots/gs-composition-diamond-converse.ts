import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gs-composition-diamond-converse",
  title: "Without a Gröbner--Shirshov basis the normal-form words are not a basis",
  interprets: "prop:gs-composition-diamond",
  lean: { ref: "qou:QOU.GrobnerShirshov.HeckeCommRing.defining_not_linearIndependent" },
  uses: ["rem:hecke-normal-form-completion", "prop:gs-composition-diamond", "prop:hecke-groebner-shirshov-basis", "def:hecke-normal-form"],
  tags: ["groebner-shirshov", "normal-form", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The converse is now proved, in prop:gs-composition-diamond, and the Hecke example in prop:hecke-groebner-shirshov-basis (issue #18672). The note below records the earlier state." },
    {
      kind: "status",
      date: "2026-12-19",
      body: "Lean: `UGB.GrobnerShirshov.not_normalFormBasis_of_not_gs` (`Quotient.lean`) takes the full equivalence `CompositionDiamond` as a hypothesis; the converse direction (iii) implies (i) is cited from Bokut--Chen--Li Thm. 4.4 and is not formalised. Bean `qou-5pw4`.",
    },
  ],
});
