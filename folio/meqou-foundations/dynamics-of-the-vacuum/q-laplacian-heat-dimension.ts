import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-laplacian-heat-dimension",
  title: "Heat-trace dimension of the $q$-Laplacian on two quantum planes",
  interprets: "prop:q-laplacian-diagonal-by-degree",
  uses: [
    "prop:q-laplacian-diagonal-by-degree",
    "def:covariant-q-laplacian",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/vacuum_heat_spectral_dimension/probe.py",
    status: "experimental",
  },
  cites: ["chakraborty-pal2003"],
  tags: ["laplacian", "quantum-plane", "spectrum", "heat-kernel", "dimension", "no-go"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Owner card 2026-12-26 (cmsg_01CLiYvjTLE97k3bqmy2GDQMVkdzzj16QK1VkQU2oAsNRj, \"PR plus a vacuum-chapter remark\"). Lean: `BraidKnotOctonion/QuantumPlaneHeatSpectralDimension.lean` (`eigen_factor`, `eigN_one`, `eigen_ge`, `modes_below`, `classical_modes_below`), no sorry, standard axioms. The local-dimension figures come from the mpmath probe. Bean qou-8w53 records this as a no-go for generic q: the growth dimension 4 is not the heat-trace dimension at q > 1.",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body:
        "Owner card 2026-12-26 16:36Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMXQq2xvGKxAi8VmsG3ZmPiL, \"Lean PR + remark, d stays chosen\"). Lean: `BraidKnotOctonion/QuantumPlaneLogWeylDimension.lean` (`eig_le`, `modes_window`, `window_gap`, `mode_count_box`): the mode count is quartic in log_q Λ at every q > 1. Recorded, not adopted as the dimension of the gauge field: choosing a spectral notion because it gives 4 would be selection against the target.",
    },
  ],
});
