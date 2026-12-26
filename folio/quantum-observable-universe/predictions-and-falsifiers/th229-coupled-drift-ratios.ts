import { prose } from "../../schema/builders";

export default prose({
  label: "prose:th229-coupled-drift-ratios",
  title: "Coupled electromagnetic and strong-force drift ratios for the Thorium-229 optical nuclear clock",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Lean anchor: QOU.Observations.SubstrateParameterLocality. Witnesses: computations/nuclear/th229-optical-clock-coupled-drift.witness.json (120/115/85-dps SymPy + FLINT + mpmath, max residual 1.10e-91; fitted_parameters = 0, selected = none) and computations/probes/substrate-parameter-locality-varying-constants-probe.witness.json.",
    },
  ],
});
