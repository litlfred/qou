import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lattice-green-function-decay",
  title: "The Green function of a lattice Laplacian decays with the power $2 - d$",
  tags: ["green-function", "lattice", "random-walk", "coulomb", "face-centred-cubic"],
  lean: {
    ref: "qou:LatticeWalk.Decay.lattice_green_decay",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:discrete-quantum-pressure"],
  proofs: ["prf:lattice-green-function-decay"],
  cites: ["watson1939-triple", "joyce1998", "lawler-limic2010"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Issue #18362: the decay n^(2-d) that prop:rydberg-scale-balance cites from Watson and Joyce. Lean: QOU/Transcendental/MathlibExt/LatticeGreen/Decay (six files), on the algebra of walks over an ordered commutative ring in MathlibExt/LatticeWalkFrame.lean; the length |x|_w is Walk.Frame.rad, item 4 is tendsto_green_fcc." },
  ],
});
