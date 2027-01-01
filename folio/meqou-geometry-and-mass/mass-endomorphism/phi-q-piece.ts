import { definition } from "../../schema/builders";

export default definition({
  label: "def:phi-q-piece",
  defines: ["phi-q-piece"],
  title: "Φ$_q$-piece sub-link $K_S$ of a braid closure",
  lean: {
    ref: "qou:PhiQPiece.subLink",
    validation: "not_checked",
  },
  uses: ["def:quantum-bloch-group", "meqou-foundations:thm:markov-trace-ring-level"],
  cites: ["kauffman1991", "faddeev1994"],
  tags: [
    "phi-q",
    "kashaev",
    "smoothing",
    "skein",
    "sub-link",
    "archimedean",
  ],
});
