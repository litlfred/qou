import { proof } from "../../schema/builders";

export default proof({
  label: "prf:explicit-central-idempotent",
  title: "Proof of Explicit central primitive idempotents $e_\\lambda$ via Jucys–Murphy elements",
  uses: [
    "prop:explicit-central-idempotent",
    "thm:explicit-central-idempotent-cross-checks",
    "prop:jucys-murphy-central-elements-qou",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Lean (sorry-free): `QOU.BraidKnot.ExplicitCentralIdempotentGeneral.centralIdem_idem`, " +
        "`centralIdem_central`, `centralIdem_orth`, `sum_centralIdem`, `mulProj_eq_proj`. Cross-check 3 " +
        "(bar-invariance) holds for every map with the bar properties (`IsBar.fixes_centralIdem`); over the " +
        "fraction field of R[q, q⁻¹] such a map is constructed in `CentralIdempotentBar` (2026-12-27).",
    },
  ],
});
