import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hashimoto-trace-walk-count",
  title: "Traces of the Hashimoto operator count closed non-backtracking walks",
  lean: { ref: "qou:IharaBass.Graph.trace_hashimoto_pow" },
  uses: ["prop:ihara-bass-formula"],
  cites: ["ihara1966", "bass1992"],
  tags: ["brings-surface", "ihara-zeta", "graph-spectrum", "non-backtracking", "trace"],
  proofs: ["prf:hashimoto-trace-walk-count"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Lean, sorry-free, no axiom beyond Lean's standard three: `MathlibExt/IharaBass/WalkCount.lean` (`isNBWalk_cons`, `hashimoto_pow_apply`, `trace_hashimoto_pow`), with the trace written as a diagonal sum by `trace_eq_sum_diag` in the bridge `MathlibExt/IharaBass/SylvesterBridge.lean`. The passage from the traces to the Euler product over primitive walks (taking logarithms of det(1 − uB), and grouping walks into primitive classes) is not formalised.",
    },
  ],
});
