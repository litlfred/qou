import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strong-cp-texture-frame",
  title: "The nearest-neighbour texture is a frame, not a mechanism: the flux condition, the axial-frame circularity, the one-loop shape of θ̄ and the sign of the singlet framing",
  lean: { ref: "qou:QOU.StandardModel.StrongCPTextureAndRadiativeShape.skewGen3_det_im_eq_zero_iff_flux" },
  uses: ["ident:strong-cp-nearest-neighbor-su3-coupling", "prop:colour-singlet-framing-phase"],
  cites: ["branco-lavoura-mota1989"],
  tags: ["strong-cp", "theta-qcd", "cayley-transform", "jarlskog"],
  proofs: ["prf:strong-cp-texture-frame"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 2). Covers StrongCPTextureAndRadiativeShape. 3 × 3 matrices over R[i] for a commutative ring R; ordered where stated. The Teranishi divisibility and Khriplovich–Vainshtein statement are cited, not proved. Sorry-free, no measured value." },
  ],
});
