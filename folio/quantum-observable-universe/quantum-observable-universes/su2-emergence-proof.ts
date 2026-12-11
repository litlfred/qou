import { proof } from "../../schema/builders";

export default proof({
  label: "prf:su2-emergence",
  title: "Proof of Emergence of the gauge group",
  uses: ["thm:su2-emergence", "conj:fibre-rank-naturality", "conj:fibre-polynomial-growth"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/su2-emergence-proof-0.svg", blockIndex: 0, hash: "d24d0649617d" },
    { mime: "image/svg+xml", url: "rendered/su2-emergence-proof-1.svg", blockIndex: 1, hash: "e6bb15a051f3" },
  ],

});
