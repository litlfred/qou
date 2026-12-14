import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:explicit-central-idempotent",
  title:
    "Explicit central primitive idempotents $e_\\lambda$ via Jucys–Murphy elements",
  proofs: ["prf:explicit-central-idempotent"],
  lean: {
    ref: "qou:QOU.BraidKnot.ExplicitCentralIdempotentCentreBasis.explicit_central_idempotent",
    validation: "not_checked",
  },
  uses: [
    "prop:jucys-murphy-central-elements-qou",
    "prop:hecke-baer-star-generic",
    // Was conj:explicit-central-idempotent (conditional). Promoted to a
    // theorem 2026-11-20 (owner ruling); this block is now unconditional.
    "thm:explicit-central-idempotent-cross-checks",
    // conj:bring-figure-eight-depth-2-witness removed from uses[]
    // (2026-06-01 detangler Bucket-A): referenced only as numerical
    // corroboration ("verified numerically in (…)"), not a dependency
    // the idempotent construction builds on. Prose link retained.
  ],
  cites: [],
  tags: [
    "central-idempotent",
    "murphy-elements",
    "lagrange-interpolation",
    "hecke-algebra",
    "explicit-formula",
    "computability",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/explicit_central_idempotent_probe.py",
    witness: "computations/probes/explicit-central-idempotent-probe.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "lean.ref repointed from centralIdem_idem (idempotency only) to explicit_central_idempotent (BraidKnotOctonion/ExplicitCentralIdempotentCentreBasis.lean): the boxed Murphy-Lagrange formula in the multiplicative J_k sums to e_λ, and e_λ is central, idempotent, orthogonal, nonzero, Σ_λ e_λ = 1, primitive among central idempotents, and every central element is a K-combination of the e_λ. Generic q (q ≠ 0, not a root of unity), any characteristic. It also states that the J_k commute pairwise and act on the seminormal basis of every V_μ by the diagonal matrix of q-contents q^{2c_T(k)} (qJM_commute, seminormalRep_qJM). Sorry-free; axioms propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Lean: `QOU.BraidKnot.ExplicitCentralIdempotentGeneral.centralIdem_idem`, with centrality, orthogonality and sum-to-1 in `explicit_central_idempotent_cross_checks`; sorry-free, at generic q, in any characteristic.",
    },
  ],
});
