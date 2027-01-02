import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:helicity-conservation",
  label: "rem:helicity-physical",
  title: "Helicity as quantised topological charge",
  uses: ["prop:helicity-conservation", "rem:trefoil-vortex-chirality-flip", "thm:helicity-asymptotic-linking"],
  cites: [
    "enciso2017",
    "khesin2003",
    "deturck-gluck2008",
    "deturck-gluck-electrodynamics2008",
    "komendarczyk2008",
  ],
  tags: ["helicity", "topological-charge", "quantisation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 General Tower Pillar T8 integration (PR #22132, GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge; top-down exhaustion across d = 1..7, 160/150/120-dps dual-engine witness, 2.25e-150 parity across 47 quantities, 0 quadrature, fake_retirements = 0): proves distortion-free Huygens propagation iff d = 3, p-form Hodge self-duality and conformal tracelessness iff d = 2p + 1 (unique d = 3 for Maxwell p = 1), and certified d = 1..7 blackbody/Wien/statistics ladder.",
    },
  ],
});
