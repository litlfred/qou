import { remark } from "../../schema/builders";

export default remark({
  label: "rem:left-right-one-coupling-comparison",
  title: "Comparison: the value 3/8 run down to the Z mass",
  interprets: "prop:left-right-one-coupling",
  uses: [
    "prop:left-right-one-coupling",
    "prop:btest-weinberg-unification-scale-free",
    "thm:weinberg-rg-and-strange-meson-channel",
    "ident:two-stage-weinberg-chiral-threshold-rg",
    "rem:weinberg-rg-and-strange-meson-channel-comparison",
    "conj:wz-carrier-fibre-surface-mass",
  ],
  cites: ["pdg2024", "chamseddine-connes-1997"],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/f2_f4_f6_twoloop_unification_and_portal_probe.py",
    witness: "computations/standard_model/f2-f4-f6-twoloop-unification-and-portal.witness.json",
    status: "verified",
  },
  tags: ["electroweak", "weinberg-angle", "unification", "left-right", "comparison"],
});
