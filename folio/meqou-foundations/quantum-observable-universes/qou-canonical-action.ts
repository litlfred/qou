import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qou-canonical-action",
  title: "Canonical action of a quantum observable universe",
  tags: ["action", "canonical", "dirac", "lagrangian", "decomposition"],
  proofs: ["prf:qou-canonical-action"],
  lean: { ref: "qou:QOU.CanonicalAction.qou_canonical_action",
    validation: "trivial",
  },
  uses: [
    "def:categorical-action",
    "def:categorical-lagrangian",
    "sec:categorical-action-notation",
    "rem:yekutieli-stokes",
    "prop:dirac-power-expansion",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `qou_canonical_action` expands the trace of `(aX + bY)² + P_ψ` by linearity, trace cyclicity and the rank-one trace formula; it is a trace expansion of the defined action, and the statement is closer to a definition of `𝔖_q` than to a result. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    { kind: "status", date: "2026-12-28", body: "The Hopf–Haar object is now assumed to have a dual, since the rigidity condition no longer asks for one when it has infinite rank (owner card 2026-12-28 01:07Z, \"Limit rigidity to finite objects\"; bean qou-z3rb)." },
    {
      kind: "status",
      date: "2026-12-04",
      body: "Restated (owner card answer 15:54Z 2026-12-04, msg cmsg_01CLiYvjTLE97k3bqmy2GDQMByqiMkfdP9a8wCdEtNuck1, verbatim \"Both: restate now, research\"). The unproved, ill-typed display $\\mathcal{D}_\\nabla^2 = q R_{\\int} + \\mathrm{tr}_A(F \\wedge_q \\star_q F)$ is removed. The action is now $\\mathrm{tr}(\\mathcal{L}_q) + \\mathrm{tr}(q R_{\\int})$: the gravity summand is added (named choice N28), since no power of $\\mathcal{D}_\\nabla$ depends on $\\int_A$, and the middle summand is the proved traced square of prop:dirac-power-expansion, linear in curvature; the Yang--Mills quadratic term first appears in $\\mathrm{tr}(\\mathcal{D}^4)$. Research track (Clifford-type structure on $\\mathcal{D}_\\nabla$ so that $R_{\\int}$ and $F \\wedge \\star F$ appear at order two, as in Lichnerowicz): bean qou-nt09 under milestone qou-nt00.",
    },
    {
      kind: "note",
      date: "2026-12-03",
      body: "(Resolved 2026-12-04 by the restatement above.) The displayed split of $\\mathcal{D}_\\nabla^2$ is stated, not proved, and is not well-typed as written: the left side lies in $\\mathrm{End}_{\\mathbf{C}}(A)$ and $\\mathrm{tr}_A(F_\\nabla \\wedge_q \\star_q F_\\nabla)$ lies in $\\mathrm{End}(\\Omega^\\bullet(A))$. The expansion that does hold, `prop:dirac-power-expansion`, contains the connection curvature linearly and does not contain $R_{\\int}$; the first term quadratic in curvature appears in $\\mathrm{tr}(\\mathcal{D}_\\nabla^4)$. The term labels were changed to the mathematical objects (owner ruling 2026-12-03, option B); restating the split is the derivation track (option C).",
      see: "prop:dirac-power-expansion",
    },
  ],
});
