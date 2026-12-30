import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:color-elliptic-monodromy",
  title: "Monodromy of the fibrewise colour elliptic curves",
  uses: ["prop:color-elliptic", "meqou-foundations:rem:holonomy-trefoil"],
  tags: ["bring-surface", "elliptic-curve", "monodromy", "conjectural-framing"],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Open conjecture; tracked by bean qou-we5y (prove or refute)." },
  ],
});
