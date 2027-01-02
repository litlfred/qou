import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-supertrace-and-veltman",
  title: "The vacuum supertrace and the Veltman condition",
  cites: ["veltman1977", "pdg2024"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 Track-2 Pillar 12 integration (PR #22128, GenericQOUSupertraceDiophantineAndVeltmanExhaustionBridge; 135/130-dps dual-engine 2-loop RG witness, 4.21e-128 parity, fake_retirements = 0): exact Diophantine uniqueness of SU(7)_dark n_f = 1 (124 = 124 swap duality) for Str(1) = 0 without graviton, global mod-4 graviton obstruction leaving Str(1) = +2, and 2-loop SM RG Veltman running remaining negative past M_Pl (zero crossing at 8.95e22 GeV), keeping all-orders a_0 Lambda_cc and a_2 Higgs hierarchy explicitly open.",
    },
  ],
});
