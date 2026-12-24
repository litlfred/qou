import { example } from "../../schema/builders";

export default example({
  interprets: "prop:yekutieli-lifting",
  label: "ex:yekutieli-lifting-su2",
  title: "Lifting for $\\mathrm{SU}(2)$: the brane tower and the band $\\mathcal{O}^{\\times}$ give no obstruction",
  tags: ["su2", "yekutieli", "lifting", "brane-tower"],
  uses: ["prop:yekutieli-lifting", "prop:tangent-torsor-lifting", "ex:quantum-characteristic-classes-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The brane tower and the $\\mathcal{O}^{\\times}$-banded extensions are treated separately. The brane tower supplies no central extension: the kernel of $TG \\to G$ is $\\mathrm{Lie}(G)$ with the adjoint action, and the extension splits (`prop:tangent-torsor-lifting`; bean qou-plof)." },
  ],
});
