import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:quantum-characteristic-classes-exists",
  label: "rem:quantum-characteristic-classes-gerbe",
  title: "The characteristic classes in gerbe form",
  uses: ["prop:quantum-characteristic-classes-exists"],
  cites: ["yekutieli2010"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". Stated for any central extension of gerbes. The brane tower supplies no central extension: the kernel of $TG \\to G$ is $\\mathrm{Lie}(G)$ with the adjoint action, and the extension splits (`prop:tangent-torsor-lifting`; bean qou-plof)." },
  ],
});
