import { identification } from "../../schema/builders";

export default identification({
  label: "ident:strong-cp-nearest-neighbor-su3-coupling",
  title:
    "Bar-involution Yang--Mills parity, nearest-neighbor Bring-handle chiral quark mass factorization, and radiative Strong-CP stability without an axion",
  lean: {
    ref: "qou:QOU.StandardModel.StrongCPNearestNeighborSU3.StrongCPNearestNeighborSU3Class",
  },
  uses: [
    "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
    "conj:per-generation-z5-charge",
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "prop:strand-slot-separates-gen1",
    "meqou-standard-model:def:standard-model",
  ],
  cites: [
    "ellis-gaillard1979",
    "nelson1984-naturally-weak-cp",
    "barr1984-strong-cp-without-pq",
    "branco-lavoura-mota1989-nni",
    "teranishi1986-invariants-matrices",
    "khriplovich-vainshtein1994-theta-jarlskog",
    "jarlskog1985",
  ],
  tags: [
    "appendix",
    "standard-model",
    "strong-cp",
    "su3",
    "ckm",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`StrongCPNearestNeighborSU3Class` in `QOU/StandardModel/StrongCPNearestNeighborSU3.lean`, `0` global instances, bean `qou-w6s1`) coupling bar-involution parity vanishing of $\\theta_{\\mathrm{YM}} = 0$ with nearest-neighbor ($z_{13} = 0$) complex skew-Cayley $\\mathrm{SU}(3)$ chiral generation structure of $(M_u, M_d)$, non-zero CKM Jarlskog CP violation, and Jarlskog suppression of the radiative shift, $|\\delta\\bar{\\theta}_{\\mathrm{loop}}| \\le \\kappa |J_{\\mathrm{CP}}|$ with an abstract loop factor $\\kappa$ (field `loop_shift_jarlskog_suppressed`, bean `qou-z4wf`). Derived: $|J_{\\mathrm{CP}}| \\le 1$ (`jarlskogPlaquette12Cleared_sq_le`) and $\\bar{\\theta}_{\\mathrm{eff}}^2 \\le \\kappa^2$. Until 2026-12-13 the class carried the measured neutron-EDM limit as a field; that comparison now lives only in the witness `computations/standard_model/strong-cp-su3-audit.witness.json` (Ellis--Gaillard estimate $\\sim 10^{-16}$ against $10^{-10}$).",
    },
  ],
});
