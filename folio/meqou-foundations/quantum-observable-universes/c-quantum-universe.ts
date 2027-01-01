import { example } from "../../schema/builders";

export default example({
  interprets: "def:quantum-universe",
  label: "ex:c-quantum-universe",
  title: "Archimedean realisation: quantum universe",
  tags: ["archimedean", "cr-geometry"],
  lean: { ref: "qou:QOU.CRManifoldData",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "def:categorical-time", "def:categorical-reeb", "prop:transcription-fibre-rank-two", "def:fundamental-object", "def:frobenius-pairing", "meqou-annexes:rem:glossary-monoidal-category"],
  cites: ["tanaka1974", "tanaka1975", "webster1978"],
});
