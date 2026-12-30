import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:braid-action-tensor",
  label: "rem:braid-lifting-compatibility",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.BraidLifting.braid_lifting_every_item" },
  title: "Compatibility with the lifting theorem",
  tags: ["braid-group", "jet-prolongation", "direct-limit"],
  uses: ["prop:braid-action-tensor", "prop:jet-prolongation"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxn. Lean: HeckeTemperleyLieb/BraidLiftingCompatibility.lean, for every braided monoidal category and every diagram; the uniqueness of the action on the limit is for filtered diagrams that the tensor product preserves." },
  ],
});
