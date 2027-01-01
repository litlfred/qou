import { remark } from "../../schema/builders";

export default remark({
  label: "rem:proton-muon-subtraction-offset-twelve-instance",
  lean: {
    ref: "qou:QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge.muon_rel_error_eq_twelve_sub_kReq_div_of_withSub",
  },
  title:
    "The selected offset $k_{\\mathrm{sub}} = 12$ in the proton--muon subtraction residual",
  interprets: "prop:proton-muon-stokes-ahat-and-factor-two",
  uses: [
    "prop:proton-muon-stokes-ahat-and-factor-two",
    "thm:proton-twelve-koszul-augmentation-and-cusp-neutrality",
    "rem:calibration-inputs",
  ],
  tags: ["proton", "muon", "fitted-input", "selected", "cal-q"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Selected (fitted) instance, not derived. Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMGjrhJNHM5HpneatLH67Tuf (2026-12-18 17:38Z), verbatim: \"Item 1 is restated for a generic offset k via massProtonWithSub; core massProton is untouched. Separate small math PR.\" The offset $12 = 2 \\cdot 6$ of the core `QOU.Core.MassInRing.massProton` is labelled fitted (owner ruling 2026-12-04, see `rem:calibration-inputs`); its derivation is tracked in bean `qou-694w`. Lean: `muon_rel_error_eq_twelve_sub_kReq_div_of_withSub` (from `muon_rel_error_eq_kSub_sub_kReq_div` and `massProtonWithSub_twelve`) in `QOU/MassTheory/ProtonMuonCarrierAndFactorTwoBridge.lean`.",
    },
  ],
});
