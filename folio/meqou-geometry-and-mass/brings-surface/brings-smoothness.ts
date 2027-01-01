import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:brings-smoothness-resolution",
  label: "rem:brings-smoothness",
  title: "Smoothness of Bring's surface and resolution of its branch points",
  uses: ["prop:brings-smoothness-resolution"],
  cites: ["cook2021"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Lagrange resolvents](#rem:lagrange-resolvents)) (link retargeted to the earlier block that defines the transform)" },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 General Tower Pillar T13 integration (PR #22140, GeneralTowerPermutohedralAnStarCoveringKissingAndVoronoiBridge; top-down geometry across n = 1..8, 0 quadrature, fake_retirements = 0): proves R_cov^2/R_pack^2 = (n+2)/3 = 2 at A_4*, exact facet-pyramid quantizer G(A_4*) = (389/7500)*5^(1/4) = 0.077559, covering optimality theta(A_4*) = 1.76553 beating D_4 by 5*sqrt(5)/8 and Z^4 by 2.795x, and honest packing/covering comparison against D_n, E_8, and n >= 6 L_6^c.",
    },
  ],
});
