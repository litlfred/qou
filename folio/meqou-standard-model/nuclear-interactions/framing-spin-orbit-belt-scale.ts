import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:framing-spin-orbit-belt-scale",
  lean: {
    ref: "qou:QOU.Nuclear.FramingSpinOrbitBeltScaleBridge.framing_spinOrbit_belt_scale_package",
  },
  title:
    "Jones--Wenzl $2\\ell + 1$ ribbon spin--orbit shape, $2(\\ell + 1)$ equatorial belt unification, and the $\\bigl(\\tfrac{41}{676}, \\tfrac{4}{53}\\bigr)$ coupling window",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-lagrangian",
    "prop:shell-closure-stability",
    "prop:light-nuclei-v3-bond-deficit",
    "prop:demand-stability",
  ],
  cites: [
    "kauffman-lins1994",
    "mayer1949",
    "haxel-jensen-suess1949",
    "turaev-viro1992",
    "wenzl1987-projections",
  ],
  proofs: ["prf:framing-spin-orbit-belt-scale"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/framing_spin_orbit_belt_scale_probe.py",
    witness: "computations/probes/framing-spin-orbit-belt-scale.witness.json",
    status: "verified",
  },
  tags: [
    "spin-orbit",
    "ribbon-twist",
    "jones-wenzl",
    "magic-numbers",
    "equatorial-belt",
    "q-tetrahedron",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \", with no Lean\" (the numerical evaluation is not machine-checked)." },
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the q0-window theorems queued on 2026-12-07 are retired to fsh-guts (retired-lean/q0-windows-2026-12-11); the evaluation at the input q_0 stays in prose with no Lean." },
    { kind: "note", date: "2026-12-07", body: "Owner card 2026-12-07 (q0 window): former item 4, the coupling placement on 110997/100000 <= q <= 110998/100000, is now the paragraph 'Evaluation at the input q_0', an evaluation with no Lean. framing_spinOrbit_belt_scale_package proves items 1-3 only; protonPin_spinOrbit_couplings_placement is no longer cited by the block and is queued for the Recycle Bin with the other q0-only theorems." },
    {
      kind: "status",
      date: "2026-12-02",
      body: "Closes bean qou-frso (parent qou-v2om) with 0 sorry, 0 custom axioms, and 0 Real/Complex imports in QOU/Nuclear/FramingSpinOrbitBeltScaleBridge.lean (building on RibbonTwistSpinOrbitShapeAndWindow, ThreeDimTetrahedralVsOneDimChainSaturation, and FramingSpinOrbitDiracScale): proves strand-twist cancellation in the (A^4)^{2l+1} ribbon ratio, exact equality between aligned intruder occupancy 2j_+ + 1 and equatorial belt perimeter m_l = 2(l + 1) across [2, 8, 20, 28, 50, 82, 126], positive-scale invariance (S_leak radial carrier indeterminacy), exact hexagonal projection bounds 41/676 < C/omega < 4/53 on InZeroFPSevenMagicGapChamber, and exact proton-q_0 placement of bare Dirac (q-1)/2, Turaev-Viro hinge eta_TV(q)/2, and Kenyon-weighted rho_Q1(q)*(q-1)/2. Verified at 85 dps across 15 nuclear spin-orbit splittings and 7 AME2020 magic shell gaps in computations/probes/framing_spin_orbit_belt_scale_probe.py.",
    },
  ],
});
