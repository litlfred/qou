import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-action-bring-cone",
  lean: { ref: "qou:QOU.BringsSurface.DemazureLusztig.T_bringIdeal" },
  title: "The Hecke algebra $H_5(Q)$ acts on the cone over Bring's curve",
  uses: ["def:brings-coordinate-ring"],
  cites: ["lusztig1989-affine-hecke-graded"],
  proofs: ["prf:hecke-action-bring-cone"],
  tags: ["brings-curve", "hecke-algebra", "demazure-lusztig", "coordinate-ring"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Braid interactions plan, research R3 (owner tap 2026-12-18 \"Yes, H5(q) replaces S5\"). Lean, sorry-free, ring-first (no field; the inverse of x_i - x_{i+1} lives in the localisation away from the discriminant): `QOU/BringsSurface/DemazureLusztigBring.lean` — item 1 `DL_poly`, `T_add`, `DL_esymm_mul`; item 2 `T_quadratic`, `T_braid`, `T_far_comm`; item 3 `T_bringIdeal`; item 4 `T_classical`. Abstract relations `dl_quadratic`, `dl_braid` (closed by `grind`), `dl_far_comm`.",
    },
  ],
});
