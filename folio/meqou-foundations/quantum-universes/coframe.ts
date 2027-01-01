import { definition } from "../../schema/builders";

export default definition({
  label: "def:coframe",
  title: "Coframe",
  defines: ["coframe"],
  tags: ["frame", "coaction", "comodule", "coassociativity"],
  uses: ["def:quantum-universe", "def:universal-frame", "sec:introduction-named-choices"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Proposed definition (bean qou-brv7), not yet approved by the owner. Open: the paper already names the family δ the frame, and N28 uses coframe for the one-forms e^a; the alternatives (coframe as the frame of the dual strand, or a remark with no definition) are in beans/notes/qou-brv4-brv7-drafts-2027-01-01.md. No Lean reference yet: MathlibExt/UniversalFrame.lean proves the comonoid laws of a universal frame, and a statement of the two comodule laws under this name was not looked for." },
  ],
});
