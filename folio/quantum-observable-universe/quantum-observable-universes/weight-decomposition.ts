import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Owner ruling 2026-12-07: $\\pi_V$ means the contact projection $\\varTheta_A \\wedge \\iota_\\xi$ everywhere, and the torus-weight projections are written $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$. This definition earlier named its projections $\\pi_H$ (weight zero) and $\\pi_V$ (non-zero weight), its summands $\\Omega^k_H(A)$, $\\Omega^k_V(A)$ and its components $\\alpha_H$, $\\alpha_V$, and called a form with $\\alpha_V = 0$ purely horizontal. The mathematics is unchanged; the symbols are now $\\mathrm{wt}_0$, $\\mathrm{wt}_{\\neq 0}$, $\\Omega^k(A)_0$, $\\Omega^k(A)_{\\neq 0}$, $\\alpha_0$, $\\alpha_{\\neq 0}$, and such a form is called $T$-invariant." },
  ],
  label: "def:weight-decomposition",
  defines: ["weight-decomposition"],
  title: "Weight decomposition",
  lean: { ref: "qou:QOU.WeightDecomposition",
    validation: "not_checked",
  },
  uses: [
    "def:maximal-torus",
    "def:higher-forms",
  ],
  examples: ["ex:weight-decomposition-def-su2"],
  tags: ["weight", "decomposition"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/weight-decomposition-0.svg", blockIndex: 0, hash: "4118388b90dd" },
  ],

});
