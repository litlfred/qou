import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qou-canonical-action",
  title: "Canonical action of a quantum observable universe",
  tags: ["action", "canonical", "dirac", "lagrangian", "decomposition"],
  lean: { ref: "qou:QOU.Core.qou_canonical_action",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-action",
    "def:categorical-lagrangian",
    "sec:categorical-action-notation",
    "rem:yekutieli-stokes",
    "prop:dirac-power-expansion",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-03",
      body: "The displayed split of $\\mathcal{D}_\\nabla^2$ is stated, not proved, and is not well-typed as written: the left side lies in $\\mathrm{End}_{\\mathbf{C}}(A)$ and $\\mathrm{tr}_A(F_\\nabla \\wedge_q \\star_q F_\\nabla)$ lies in $\\mathrm{End}(\\Omega^\\bullet(A))$. The expansion that does hold, `prop:dirac-power-expansion`, contains the connection curvature linearly and does not contain $R_{\\int}$; the first term quadratic in curvature appears in $\\mathrm{tr}(\\mathcal{D}_\\nabla^4)$. The term labels were changed to the mathematical objects (owner ruling 2026-12-03, option B); restating the split is the derivation track (option C).",
      see: "prop:dirac-power-expansion",
    },
  ],
});
