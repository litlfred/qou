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
    ref: "qou:QOU.AlgebraicSubstrate.IsQGeneric",
    validation: "not_checked",
  },
  uses: ["def:categorical-trace", "def:quantum-universe", "def:aether-parameter"],
  tags: ["substrate", "ground-ring", "cyclotomic", "hecke"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-17 Track-2 Pillar 6 generic Hecke H_n(q) sector exhaustion (#22096): added strictly particle-free Vol 1 summary of real q > 1 Dipper-James semisimplicity vs root-of-unity collapse, 100 percent Burnside/Plancherel exhaustion across all 17 irreps (n = 2..5) for arbitrary rank r, exact exterior cutoff Lambda^k = 0 iff r < k and unique singlet Lambda^r = 1, and honest quarantine of non-perturbative confinement for mixed-symmetry sectors (0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave17-track2-bring-and-ae.md",
    },
  ],
});
