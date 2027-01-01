import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:braid-group",
  label: "rem:braid-group-action",
  title: "Braid-group action on the resolvents",
  uses: [
    "rem:brings-curve",
    "rem:lagrange-resolvents",
    "meqou-foundations:def:braid-group",
    "meqou-foundations:def:so3-generators",
    "meqou-foundations:def:braid-twist-flip",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Lagrange resolvents](#rem:lagrange-resolvents)) (link retargeted to the earlier block that defines the transform)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Bring's curve](#rem:brings-curve))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): These three families—spectral, coordinate, and geometric—correspond to the three copies of $S_3$ inside $S_5$ identified in [chirality and trefoil](#rem:chirality-trefoil)." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/braid-group-action-0.svg", blockIndex: 0, hash: "97beb264cf84" },
    { mime: "image/svg+xml", url: "rendered/braid-group-action-1.svg", blockIndex: 1, hash: "4a0a0c80c763" },
  ],

});
