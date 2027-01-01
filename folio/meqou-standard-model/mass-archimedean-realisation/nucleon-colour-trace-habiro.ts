import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nucleon-colour-trace-habiro",
  title: "The nucleon colour trace is Habiro's Borromean formula",
  interprets: "def:mass-tower-colour-fidelity",
  cites: ["habiro2000"],
  uses: ["def:mass-tower-colour-fidelity"],
  tags: ["mass-tower", "colour-tower", "borromean", "habiro", "q-askey", "prior-art"],
  lean: { ref: "qou:QOU.MassTheory.NucleonColourCyclotomic.habiro_basis_eq_aw", validation: "not_checked" },
  authorNotes: [
    { kind: "status", date: "2026-12-19", body: "Owner card tap 01:46Z 2026-12-19, verbatim \"Open it and add a block\" on \"Open a math PR for the U-qJ result (nucleon trace = Habiro's formula)?\". Ledger row U-qJ (docs/audits/2026-12-04-mass-tower-unknowns-ledger.md). Probe computations/probes/mtower/uqj_borromean_habiro_probe.py: production engine = formula at q0, k = 1..20, worst relative difference 9.3e-69. Lean QOU/MassTheory/NucleonColourCyclotomic.lean: brace_pair, habiroBasis_eq_braces, habiro_basis_eq_aw (comm ring, q a unit, sorry-free). Habiro's formula itself is cited, not proved." },
  ],
});
