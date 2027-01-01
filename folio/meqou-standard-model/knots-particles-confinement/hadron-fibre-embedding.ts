import { definition } from "../../schema/builders";

export default definition({
  label: "def:hadron-fibre-embedding",
  defines: ["hadron-fibre-embedding"],
  title: "Fibre-compatible hadron embedding",
  tags: ["hadron", "embedding", "fibre", "mobius-energy", "knot"],
  lean: { ref: "qou:QOU.HadronFibreEmbedding",
    validation: "not_checked",
  },
  uses: ["def:localized-hadron"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/hadron-fibre-embedding-0.svg", blockIndex: 0, hash: "2bdcb2f4751d" },
  ],

});
