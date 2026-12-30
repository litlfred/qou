import { example } from "../../schema/builders";

export default example({
  label: "ex:woronowicz-3d-laurent-torus-spinor",
  title:
    "Laurent torus-character instantiation of the vertical Reeb shift and Podles chiral mass",
  interprets: "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
  lean: {
    ref: "qou:QOU.QuantumGroup.Woronowicz3DKostantSpinor.laurentTorusReebDiff_base_and_classical",
    validation: "leanok",
  },
  uses: [
    "thm:woronowicz-3d-kostant-quillen-bismut-spinor",
    "def:categorical-dirac-operator",
  ],
  cites: [
    "podles1987",
    "vaksman-soibelman1988",
    "vaksman-soibelman1990",
    "levendorskii-soibelman1991",
  ],
  tags: [
    "appendix",
    "standard-model",
    "laurent-torus",
    "podles-sphere",
    "reeb-shift",
  ],
});
