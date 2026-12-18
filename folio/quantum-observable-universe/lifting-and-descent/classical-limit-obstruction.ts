import { definition } from "../../schema/builders";

export default definition({
  label: "def:classical-limit-obstruction",
  defines: ["classical-limit-obstruction"],
  title:
    "The classical limit obstruction of a quantum universe",
  lean: { ref: "qou:QOU.ClassicalLimitObstruction",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe-model", "def:hochschild-homology",
    "def:classical-limit-functor",
    "def:quantum-characteristic-classes",
  ],
  tags: [
    "obstruction",
    "classical-limit",
    "hochschild-cohomology",
    "deformation-theory",
    "q-to-1",
  ],
  cites: ["yekutieli2010"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body:
        "Owner card choice 2026-12-04: 'Bimodule U_q itself; pin it' on 'Which Ad does the Wigner axiom mean in HH2(U_q(sl2), Ad)?'. Ad is pinned to U_q(g) as a bimodule over itself, so Obs = HH^2(U_q, U_q). The finite-dimensional reading Ad = V(2) is excluded: it gives HH^2 = 0 at generic q (central-character argument, docs/audits/2026-11-28-conjecture-audit-S.md).",
    },
  ],
});
