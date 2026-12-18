import { proof } from "../../schema/builders";

export default proof({
  label: "prf:su2-emergence-volume-determinant",
  title: "Proof: volume constraint forces $\\det(g_V) = 1$",
  uses: ["lem:su2-emergence-volume-determinant", "def:quantum-observable-universe", "conj:fibre-rank-naturality", "thm:su2-emergence"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/su2-emergence-volume-determinant-proof-0.svg", blockIndex: 0, hash: "d24d0649617d" },
    { mime: "image/svg+xml", url: "rendered/su2-emergence-volume-determinant-proof-1.svg", blockIndex: 1, hash: "5f6ad8935773" },
  ],

});
