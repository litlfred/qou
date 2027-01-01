import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:brings-surface",
  label: "rem:brings-curve",
  title: "Bring's curve",
  tags: ["archimedean-universe", "brings-curve", "automorphism-group"],
  uses: [
    "rem:chirality-trefoil",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-21 General Tower Pillar T14 integration (PR #22151, GeneralTowerSymplecticSp2gAndSiegelModularFormRingBridge; top-down exhaustion across g = 1..5, 130/125/85-dps dual-engine witness, 1.34e-121 parity, 0 quadrature, fake_retirements = 0): proves all-g Sp(2g, F_2) orbit-stabilizer lock, Siegel modular ring Hilbert series g = 1..3, Witt E_8+E_8 vs D_16+ separation at g = 4, and direct 136-characteristic Bring |J_8|_rel <= 2.47e-124 vs non-Jacobian 6.15e-4.",
    },
  ],
});
