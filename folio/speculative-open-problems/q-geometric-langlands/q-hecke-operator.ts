import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-hecke-operator",
  defines: ["q-hecke-operator"],
  lean: { ref: "qou:QOU.QHeckeOperator", validation: "not_checked" },
  title: "$q$-Hecke operator",
  uses: [
    "quantum-observable-universe:prop:braid-action-tensor",
    "def:q-local-system",
  ],
  tags: ["geometric-langlands", "hecke-algebra", "q-deformation"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/q-hecke-operator-0.svg", blockIndex: 0, hash: "573c00e327cd" },
  ],
});
