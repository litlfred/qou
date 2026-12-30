import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:integer-stability",
  label: "rem:stability-cubic-plot",
  title:
    "The stability cubic at $q = 1.1100$: lattice points and the nuclear chart",
  tags: [
    "stability-cubic",
    "lattice-points",
    "nuclear-chart",
    "codata",
    "plot",
  ],
  uses: [
    "rem:diophantine-valley",
    "meqou-standard-model:prop:beta-stability",
    "rem:neutron-prediction-comparison",
  ],
  computation: {
    engine: "python",
    script: "computations/observations/stability_cubic_table_from_probe.py",
    witness: "computations/observations/neutron_prediction_comparison_probe.witness.json",
    status: "verified",
  },
});
