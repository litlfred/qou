import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-isospin-edge-channel-split",
  lean: {
    ref: "qou:QOU.Nuclear.SpinIsospinEdgeChannelSplit.channel_split",
  },
  title:
    "The like and pn edge classes split by spin--isospin channel",
  uses: [],
  cites: [
    "wigner1937",
  ],
  proofs: ["prf:spin-isospin-edge-channel-split"],
  tags: [
    "wigner-su4",
    "spin-isospin",
    "isospin",
    "bond-network",
    "pair-channel",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Owner card 2026-12-11 (\"Derive spin–isospin channel split in Lean (Recommended)\"); bean qou-8d6i. Proved over a commutative ring in `QOU/Nuclear/SpinIsospinEdgeChannelSplit.lean` (0 `sorry`, standard axioms, no field binder, no `classical` tactic): `force4_eq_su4_plus_split`, the edge-class traces `trace_force4_pn`, `trace_phys_pn`, `trace_force4_like`, `trace_phys_like`, and `channel_split`. The edge weight is read as the unpolarised mean over the physical contact states; that reading is stated in the proposition, not proved.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Owner card 2026-12-11 (\"Restate, no Matrix (Recommended)\"). The edge-class traces are restated without `Matrix`: the exchanges are permutations of the spin × isospin basis and each trace is a fixed-point count (`fixCount`, multiplicative on product bases by `fixCount_prodMap`). Same theorem names and content; the module is now pre-transcription stage T2.",
    },
  ],
});
