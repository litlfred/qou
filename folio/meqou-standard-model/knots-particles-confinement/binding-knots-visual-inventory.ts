import { remark } from "../../schema/builders";

export default remark({
  label: "rem:binding-knots-visual-inventory",
  uses: ["rem:knot-particle-dictionary", "def:atomic-braid"],
  title: "Visual inventory of binding knots",
  interprets: "prop:knot-particle-correspondence",
  tags: [
    "knot",
    "diagram",
    "visual",
    "inventory",
    "unknot",
    "hopf-link",
    "trefoil",
    "figure-eight",
    "borromean",
    "braid-word",
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/binding-knots-visual-inventory-0.svg", blockIndex: 0, hash: "738f45821855" },
    { mime: "image/svg+xml", url: "rendered/binding-knots-visual-inventory-1.svg", blockIndex: 1, hash: "21c307ae27d7" },
    { mime: "image/svg+xml", url: "rendered/binding-knots-visual-inventory-2.svg", blockIndex: 2, hash: "6ece9ea836ed" },
    { mime: "image/svg+xml", url: "rendered/binding-knots-visual-inventory-3.svg", blockIndex: 3, hash: "8a2e8f1b90de" },
    { mime: "image/svg+xml", url: "rendered/binding-knots-visual-inventory-4.svg", blockIndex: 4, hash: "0d310fa43f7c" },
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card taps by Carl, 2026-12-26: 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim \"The doublet; h is its A+ part\" (the T(2,8) word carries the Higgs doublet H, the boson h is its bar-even A+ part, 4_1 is the Higgs mass mechanism); and 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim \"Restate both definitions\" (def:higgs-boson is the A+ part of the T(2,8) word; def:higgs-field is the Higgs mass mechanism, symbol \\mathfrak{K}_H). Former wording: \"entering the Higgs Yukawa period-coupling relation\"; \"selects $4_1$ as the **Higgs / mass mechanism**.\" Wording only: no number, statement, label or Lean changed." },
  ],
});
