import { remark } from "../../schema/builders";

/**
 * The cyclotomic ground ring on which a Hecke-type block decomposition is
 * non-degenerate. Moved here from the Chapter 1 definition
 * (def:quantum-universe) on 2026-11-20 (voice drain, epic qou-d4kh, bean
 * qou-x4nh) and updated under Owner Ruling 2026-11-19 (qou-ig2d): it uses q,
 * [n]_q and Phi_d, which Chapter 1 does not yet have.
 */
export default remark({
  label: "rem:q-generic-ground-ring",
  interprets: "def:quantum-universe",
  title: "The q-generic ground ring",
  lean: {
    ref: "qou:QOU.Core.AlgebraicSubstrate.IsQGeneric",
    validation: "not_checked",
  },
  uses: ["def:categorical-trace", "def:quantum-universe", "def:aether-parameter"],
  tags: ["substrate", "ground-ring", "cyclotomic", "hecke"],
});
