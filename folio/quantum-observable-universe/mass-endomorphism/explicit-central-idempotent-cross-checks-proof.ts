import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:explicit-central-idempotent-cross-checks",
  title: "Proof of The Murphy–Lagrange elements $e_\\lambda$ are the central primitive idempotents of $H_n(q)$",
  uses: [
    "thm:explicit-central-idempotent-cross-checks",
    "prop:jucys-murphy-central-elements-qou",
    "prop:hoefsmit-seminormal-form",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean (sorry-free): cross-checks 1, 2 and centrality are `QOU.BraidKnot.ExplicitCentralIdempotentGeneral.explicit_central_idempotent_cross_checks` (with `mulProj_eq_proj` identifying the multiplicative-J_k formula with the projector built from the additive Y_k); cross-check 3 is `IsBar.fixes_centralIdem` in `CentralIdempotentInvolution` (for every map with the bar properties; no bar map is constructed); cross-check 4 is `hashMap_centralIdem` in `CentralIdempotentSignTwist`.",
    },
  ],
});
