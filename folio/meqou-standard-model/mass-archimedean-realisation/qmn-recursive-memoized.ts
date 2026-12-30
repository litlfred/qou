import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qmn-recursive-memoized",
  title:
    "Recursive memoised q-Murnaghan-Nakayama: $50\\times$ speedup + storage reduction for batch character evaluation",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.qmn_recursive_memoized",
    validation: "not_checked",
  },
  uses: ["prop:wenzl-qmn-synergy"],
  cites: ["halverson_ram_1998", "ram1991", "macdonald1995"],
  tags: [
    "q-murnaghan-nakayama",
    "recursive",
    "memoization",
    "compute-speedup",
    "storage-reduction",
    "atom-knot-id",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` inhabits `QmnRecursiveMemoizedContext` over `degenerateMarkovTraceContext` with `chi = 0` and `cache_get = none`.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
  ],
});
