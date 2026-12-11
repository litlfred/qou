import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:commutative-chirality-vanishes",
  title: "Chirality term vanishes in the commutative QOU limit",
  lean: {
    ref: "qou:QOU.WedderburnMass.commutative_chirality_vanishes",
    validation: "not_checked",
  },
  uses: ["rem:commutative-crossing-energy", "prop:frobenius-s-classification"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Made conditional on the finite limit of Phi_3 as q -> 1 (owner card 2026-12-11, \"Apply all\"). The Lean theorem carries this as the hypothesis `h_lim`." },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/commutative_chirality_vanishes_probe.py",
    witness: "computations/probes/commutative-chirality-vanishes-probe.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\"). Rule 2: the hidden hypothesis is stated as (H), Phi_3 has a finite punctured limit as q -> 1, q != 1; it is the hypothesis h_lim (along nhdsWithin 1 {1}ᶜ, fix round 2026-12-11) of the Lean commutative_chirality_vanishes. Rule 3: the two-term formula, alpha, the [3]_q limit and the unit-circle reading moved to rem:commutative-chirality-two-term-formula.",
    },
  ],
});
