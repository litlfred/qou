import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-observable-universe",
  label: "rem:yekutieli-stokes",
  title: "Nonabelian Stokes needs no condition on Chern classes",
  uses: ["def:quantum-observable-universe"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Corrected with the removal of the Chern-class axiom (owner card tap 2026-12-29 09:17:48Z). It read: \"The Yekutieli nonabelian Stokes theorem confirms that the c_1 = c_2 = 0 condition is necessary and sufficient to define the integral globally.\" The theorem holds for every connection (rem:stokes-least-action), so the condition is not necessary." },
  ],
  tags: ["yekutieli", "stokes", "measurability", "flatness"],
  cites: [
    "yekutieli2015",
  ],
});
