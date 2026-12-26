import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:charged-vector-slot-from-mixing",
  title: "If the charged vector boson is lighter than the neutral one and the mass map increases with twist, the charged boson sits on the four-crossing slot, at either root of the loop equation",
  lean: { ref: "qou:QOU.StandardModel.WZSlotFromMixing.charged_slot_forced" },
  uses: ["conj:wz-carrier-fibre-surface-mass"],
  tags: ["w-boson", "z-boson", "weinberg-mixing", "carrier-mass"],
  proofs: ["prf:charged-vector-slot-from-mixing"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers WZSlotFromMixing. The root independence of the mass step is WZMassFromLoop (proof block). Ordered commutative ring; the mass-map premise is a named choice. . Sorry-free, no measured value." },
  ],
});
