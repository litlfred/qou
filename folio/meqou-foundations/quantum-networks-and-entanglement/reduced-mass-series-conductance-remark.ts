import { remark } from "../../schema/builders";

export default remark({
  label: "rem:reduced-mass-series-conductance",
  interprets: "prop:kron-reduction",
  title: "Reduced mass is series addition of conductances",
  uses: ["prop:kron-reduction"],
  cites: ["landau1976mechanics", "firestone1933"],
  tags: ["reduced-mass", "series-conductance", "classical-recovery", "key-result"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-12",
      body:
        "Lean: QOU/Observations/ReducedMassFromNetwork.lean (series_conductance, dirichlet_split, inv_mu, parallel_sum; no sorry). The premise that inertia is an edge weight is the Conditional class InertiaIsEdgeWeight, which has no instance. Masses are inputs. Tracking issue litlfred/qou#13812.",
    },
  ],
});
