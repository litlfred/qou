import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-action-bring-cone",
  of: "prop:hecke-action-bring-cone",
  title: "Proof that $H_5(Q)$ acts on the cone over Bring's curve",
  uses: ["prop:hecke-action-bring-cone"],
  lean: { ref: "qou:QOU.BringsSurface.DemazureLusztig.hecke_action_bring_cone" },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Lean, sorry-free: `sub_dvd_sub_rename_swap` (divisibility), `DL_poly`, `dl_quadratic`, `dl_braid`, `dl_far_comm`, `DL_esymm_mul`, `T_bringIdeal`, `T_classical` in `QOU/BringsSurface/DemazureLusztigBring.lean`." },
  ],
});
