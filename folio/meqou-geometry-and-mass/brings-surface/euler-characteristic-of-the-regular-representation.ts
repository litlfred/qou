import { remark } from "../../schema/builders";

export default remark({
  label: "rem:euler-characteristic-of-the-regular-representation",
  title: "The quantum dimension of the regular representation is regularisation-dependent",
  interprets: "lem:brings-euler-characteristic",
  uses: ["lem:brings-euler-characteristic", "rem:three-euler-characteristics"],
  lean: { ref: "qou:QOU.BringsSurface.RegularRepresentationDimension.regular_representation_every_item" },
  tags: ["quantum-dimension", "regularisation", "peter-weyl", "frobenius-hopf-object", "conditional-identification"],
  computation: {
    engine: "python",
    script: "computations/audits/dimq_regularisation_schemes_probe.py",
    witness: "computations/audits/dimq-regularisation-schemes.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elwy. Lean: QOU/Transcendental/BringsSurface/RegularRepresentationDimension.lean, with the algebra over every commutative ring in QCalculus/RegularRepresentationDimension.lean. Two claims are corrected: F has a second pole in the closed unit disc, at t = q^-2, and the finite part at t = 1 is -1/u^2 only in the coordinate 1/t - 1. The witness computes that coordinate (it drops the term -2t/(1-t))." },
    {
      kind: "status",
      date: "2026-09-15",
      body:
        "Records a scope-(a) negative: none of the standard regularisations of the divergent Peter–Weyl sum gives `-6` at the substrate parameter, so under the 2026-09-15 ruling `tr(id_X) = dim_q(X)` the number `-6` cannot be the trace of the identity of the Frobenius–Hopf object. No regularisation is selected. The two rational identities behind the schemes are proved for every field in `QOU/InformationTheory/DimqRegularisationIdentities.lean` (`zeta_geometric_pair_eq_neg_one`, `hadamard_eq_neg_six_iff`, `qint_two`); the analytic-continuation convention itself is cited, not proved.",
    },
  ],
});
