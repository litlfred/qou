import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vdw-pskew-isolation",
  title: "Proof of the bar-even and bar-odd split of the Hopf weighting",
  lean: { ref: "qou:QOU.VdwPskew.vdw_pskew_every_item" },
  uses: ["prop:vdw-pskew-isolation", "prop:hopf-link-symmetric-decomposition"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.VdwPskew.hopf_bar_even_odd_decomposition" },
  ],
});
