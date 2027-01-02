import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:hydrogen-shell-writhe",
  label: "rem:hydrogen-orbitals",
  title:
    "Hydrogen orbitals: the electron word around the Borromean anchor",
  tags: [
    "hydrogen",
    "orbital",
    "shell",
    "subshell",
    "braid-word",
    "writhe",
    "borromean",
    "electron-cloud",
  ],
  uses: [
    "ex:hydrogen-knot-structure",
    "prop:hydrogen-shell-writhe",
    "meqou-standard-model:prop:circle-modes-miss-atomic-shells",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "`mode_cutoff_iff`, cited in the note of 2026-11-20, is now in `MathlibExt/CircleModeCount.lean`." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner choice 2026-11-21, 'rebuild the rest on sigma_0 sigma_1 sigma_0'; issue #8822): rebuilt on the electron word sigma_0 sigma_1 sigma_0 in B_3, whose closure is the Hopf link. Photon absorption is the strand-adding curl (Markov stabilisation), so the level is n = w - 2 (QOU.BraidKnot.ElectronLevelWord). Where a statement was built on the trefoil's own geometry it is now stated as not re-derived; the trefoil is kept as the backup reading." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): , and it is proved as `mode_cutoff_iff` in the Lean sibling of that conjecture, with no symmetry group entering the argument." },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-19 15-digit optical QED 1S-2S ladder integration (PR #22120, Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge; 160/150/120-dps dual-engine witness, 5.41e-146 parity across 23 quantities, 0 quadrature, fake_retirements = 0): Rydberg R_inf +0.0460 ppb, 51x proton-radius lock favoring CREMA r_p (-1.573 kHz vs -80.65 kHz), H 1S-2S +0.0330 ppb, D-H isotope -0.0688 ppb, Muonium +0.178 sigma, and Positronium +0.024 sigma.",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/hydrogen-orbitals-0.svg", blockIndex: 0, hash: "262a2b263099" },
  ],

});
