import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:vacuum-volume-scale",
  label: "rem:kashaev-volume-density",
  title: "Topological mass as volume $\\times$ density, via the Kashaev limit",
  tags: [
    "mass",
    "kashaev",
    "volume-conjecture",
    "hecke",
    "markov-trace",
    "quantum-planck",
    "non-archimedean",
  ],
  uses: [
    "meqou-annexes:rem:body-asymptotics-catalog",
  ],
  cites: ["kashaev1997", "murakami-murakami2001"],
});
