import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:explicit-central-idempotent-cross-checks",
  title:
    "The Murphy–Lagrange elements $e_\\lambda$ are the central primitive idempotents of $H_n(q)$: sum to one, orthogonality, bar-invariance, conjugate pairing",
  proofs: ["prf:explicit-central-idempotent-cross-checks"],
  lean: {
    ref: "qou:QOU.BraidKnot.ExplicitCentralIdempotentCentreBasis.explicit_central_idempotent_cross_checks_all",
    validation: "not_checked",
  },
  uses: [
    "prop:jucys-murphy-central-elements-qou",
    "prop:hoefsmit-seminormal-form",
    "prop:bar-fixed-normal-forms",
  ],
  cites: [],
  tags: [
    "central-idempotent",
    "murphy-elements",
    "lagrange-interpolation",
    "hecke-algebra",
    "bar-involution",
    "sign-twist",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-barw: the two remarks on bar maps are proved. `hecke_field_is_bar` (a bar map for every τ with τ q = q⁻¹, also between two parameters), `bar_laurent` (BraidKnotOctonion/CentralIdempotentBar.lean: over Frac R[q, q⁻¹] an involution, T_w ↦ T_{w⁻¹}⁻¹, fixes every e_λ), `heckeInverseEquiv` (any commutative ring) and `heckeInverseEquiv_centralIdem` (HeckeCarrierInstancesAndFormalDischarge.lean).",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "lean.ref repointed to explicit_central_idempotent_cross_checks_all (BraidKnotOctonion/ExplicitCentralIdempotentCentreBasis.lean): all four cross-checks, centrality, e_λ ≠ 0, primitivity in the centre, and # fixes e_λ exactly when λ = λ'. Bar-invariance is proved for every map with the bar properties (IsBar). Sorry-free; axioms propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Lean (sorry-free; axioms propext, Classical.choice, Quot.sound), at generic q (q ≠ 0, not a root of unity, any characteristic): cross-checks 1, 2 and centrality are `QOU.BraidKnot.ExplicitCentralIdempotentGeneral.explicit_central_idempotent_cross_checks` (`mulProj_eq_proj` identifies the boxed multiplicative-J_k formula with the additive-JM projector, and `heckeWedderburn_symm_single` maps that projector to the matrix unit E_TT); cross-check 3 is `IsBar.fixes_centralIdem` (for every map with the bar properties); cross-check 4 is `hashMap_centralIdem` for the sign twist σ ↦ −σ⁻¹, a constructed map. The bar involution fixes e_(2) at n = 2 (`ExplicitCentralIdempotentHecke.bar_fixes_eTriv`), so the pairing λ ↔ λ′ is carried by the sign twist. Primitivity is not stated in Lean.",
    },
  ],
});
