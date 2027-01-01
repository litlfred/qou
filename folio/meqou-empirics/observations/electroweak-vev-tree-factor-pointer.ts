import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electroweak-vev-tree-factor-pointer",
  title: "Choice of the tree factor at the electroweak fixed point",
  interprets: "ident:electroweak-vev-fixed-point",
  tags: ["electroweak", "higgs-vev"],
  uses: [
    "ident:electroweak-vev-fixed-point",
    "meqou-standard-model:ident:electroweak-higgs-torus-link-triplet",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-16 F27 thermal leptogenesis and F22 exact analytic 3-loop QCD closure (#22081, downstream effective-theory consistency): certified 106.48x Davidson-Ibarra clearance at k = 14 seesaw with C_sph = 28/79 and |sin phi_eff| = 0.187-0.215 (Majorana phase and flavored Boltzmann network quarantined), plus exact CKS/Broadhurst 3-loop c_3^OS = -14.59402846 collapsing OS-vs-MSbar scheme gap from 11.01 percent to 0.516 percent (-9.88 MeV shift on M_W). Backed by QOU.StandardModel.F27LeptogenesisEtaBAndF22ThreeLoopQCDClosureBridge and 128/120-dps dual-engine witness (max_rel_diff 9.45e-118, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave16-track2-generic-genus.md",
    },
  ],
});
