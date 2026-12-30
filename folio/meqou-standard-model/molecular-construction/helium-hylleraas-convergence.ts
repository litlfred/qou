import { remark } from "../../schema/builders";

export default remark({
  label: "rem:helium-hylleraas-convergence",
  title: "Helium to seven digits with exact rational matrices",
  tags: ["helium", "two-electron", "hylleraas", "variational", "exact-arithmetic"],
  cites: ["hylleraas1929", "pekeris1959", "schwartz2006helium"],
  uses: ["prop:helium-scale-balance"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: Probe: `computations/probes/helium_hylleraas/` (preregistered; findings and witness alongside)." },
  ],
});
