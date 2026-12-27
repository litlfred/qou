import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:im-q-physical-role",
  label: "rem:qstar-decay-sector-q0",
  title:
    "The $S = 0$ point $q^{*}$ is conditional on $c_3^{\\mathrm{even}} = -\\mathrm{Vol}(4_1)$, not an independent determination of $q_0$",
  uses: ["rem:im-q-physical-role", "rem:c3-s-imq-decay-projection"],
  tags: [
    "im-q",
    "decay-width",
    "q-beta",
    "c3-bar-odd",
    "substrate-anchor",
    "mu-p-tension",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Values refreshed to the CODATA-2022 neutron Q-value, from the witness qbeta-c3-imq-qstar-ladder-amplification (q* = 1.109978512558623839574375, -544.49% of the anchor interval) and qstar_anchor_interval_convention_probe.py. The previous text quoted q* = 1.10997859303152 at 79.7% of the interval, which belongs to the superseded Q-value 0.78233341 MeV." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The computation is recorded in [`qbeta_c3_imq_qstar_ladder_amplification_probe.py`](../../../computations/qbeta/qbeta_c3_imq_qstar_ladder_amplification_probe.py) (witness [`qbeta-c3-imq-qstar-ladder-amplification.witness.json`](../../../computations/qbeta/qbeta-c3-imq-qstar-ladder-amplification.witness.json))." },
    { kind: "note", date: "2026-11-20", body: "(Superseded 2026-12-26: the theorems now assume `StrictAntiOn`, because the function is strictly decreasing at q*, and the first is named `qstarRootStrictAntiInAnchor`.) Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean is likewise untouched: `qstarRootStrictMonoInAnchor` and `qstarRootUniqueInAnchor` are stated about an abstract $\\Phi$ with a `StrictMonoOn` hypothesis and never mention $z$ or $\\alpha$" },
    {
      kind: "refined-framing",
      body: "An earlier version of this remark claimed q* was an independent third determination of q₀.",
    },
  ],
});
