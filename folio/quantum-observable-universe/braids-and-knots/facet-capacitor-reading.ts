import { remark } from "../../schema/builders";

export default remark({
  label: "rem:facet-capacitor-reading",
  title: "A shared facet as a parallel-plate capacitor",
  interprets: "prop:braid-stiffness-damping",
  uses: ["prop:braid-stiffness-damping", "rem:braid-mechanics-reading"],
  tags: ["capacitance", "classical-recovery", "classical-formula", "facet"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-05",
      body:
        "Owner 2026-12-05: look at capacitors, a facet with a capacitance and a sub-Planck gap across which transfer happens; later \"If it is a small derived improvement then it should be added\". Audit: docs/audits/2026-12-05-facet-capacitor-model.md (PR 12163, issue 12162). The remark states classical capacitance and carries no claim about the open gaps; the tests against them are in the audit. It assigns no value to the gap. Tested and negative in the audit: the capacitor does not supply the q0^2 spring (its stiffness is -2U/g^2), a gap scale, a forward-only rule, or the small cycle-closing effects of the Stokes walk (a linear network predicts 14.75 % where 0.88 % is seen).",
    },
  ],
});
