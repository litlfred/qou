import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:faddeev-kashaev-pentagon-quantum-plane",
  title: "The Faddeev–Kashaev pentagon for $\\Phi_q$ in the quantum plane",
  uses: ["meqou-geometry-and-mass:def:quantum-bloch-group", "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation"],
  cites: ["kirillov1995", "faddeev_kashaev1994"],
  tags: ["pentagon", "quantum-dilogarithm", "quantum-torus", "lean-construction"],
  lean: {
    ref: "qou:QOU.FaddeevKashaevPentagon.faddeev_kashaev_pentagon_corpus_normalisation",
  },
});
