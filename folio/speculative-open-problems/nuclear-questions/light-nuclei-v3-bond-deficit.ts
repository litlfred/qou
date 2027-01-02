import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:light-nuclei-v3-bond-deficit",
  renamedFrom: ["meqou-standard-model:prop:light-nuclei-v3-bond-deficit"],
  lean: {
    ref: "qou:QOU.Nuclear.LightNucleiV3BondDeficitClosedForm.lightNuclei_v3_bond_deficit_package",
  },
  title:
    "Closed form of the two-core $V^3$ Markov bond deficit $1 - r_2$ and its $h^4, h^6$ expansion",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-standard-model:prop:markov-stabilisation-needs-a-fresh-generator",
    "meqou-standard-model:prop:binding-functional-is-the-log",
  ],
  cites: ["jones1987", "wenzl1988"],
  proofs: ["prf:light-nuclei-v3-bond-deficit"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/framing_spin_orbit_belt_scale_probe.py",
    witness: "computations/probes/framing-spin-orbit-belt-scale.witness.json",
    status: "verified",
  },
  tags: [
    "light-nuclei",
    "borromean-core",
    "markov-trace",
    "bond-deficit",
    "deuteron",
    "impossibility",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \", with no Lean\" (the numerical evaluation is not machine-checked)." },
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the q0-window theorems queued on 2026-12-07 are retired to fsh-guts (retired-lean/q0-windows-2026-12-11); the evaluation at the input q_0 stays in prose with no Lean." },
    { kind: "note", date: "2026-12-07", body: "Owner card 2026-12-07 (q0 window): former item 3, the enclosure of r_2 on 110997/100000 <= q <= 110998/100000 and the 0.0021 E ceiling, is now the paragraph 'Evaluation at the input q_0', an evaluation with no Lean; the title no longer names the ceiling. lightNuclei_v3_bond_deficit_package proves items 1-2; v3_bond_deficit_proton_enclosure is no longer cited by the block and is queued for the Recycle Bin with the other q0-only theorems." },
    {
      kind: "status",
      date: "2026-12-02",
      body: "Closes bean qou-7g4i (parent qou-myts) with 0 sorry, 0 custom axioms, 0 Real/Complex imports, and 0 unproved trace hypotheses in QOU/Nuclear/LightNucleiV3BondDeficitClosedForm.lean: derives tr_3(V_0^3) = 1 + h^4(z^2 - hz - 1) and tr_4(V_1^3 V_0^3) = 1 + h^4(2 + h^2)(z^2 - hz - 1) directly from the permutation-basis Ocneanu/Markov trace over arbitrary [CommRing R], specializes under convention D ((h^2 + 4)(z_D^2 - h z_D - 1) = -(3 + h^2)) to 1 - r_2 = h^4(1 + h^2)(3 + h^2)/(4 + h^2 - 3h^4 - h^6) (discharging QOU.Nuclear.DeuteronBondDrop.one_sub_ratio unconditionally), and certifies over any strict ordered field on q_0 in [110997/100000, 110998/100000] that 1501/1000000 < 1 - r_2 < 1504/1000000 and (1 - r_2)/r_2 < 1507/1000000 < 21/10000, so B_2 < 0.0021 E for every positive energy unit E. Verified at 85 dps in computations/probes/framing_spin_orbit_belt_scale_probe.py.",
    },
  ],
});
