import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-fourier-peter-weyl",
  renamedFrom: ["conj:categorical-fourier-peter-weyl"],
  title: "Peter–Weyl for an aether with a normalised integral",
  lean: { ref: "qou:MathlibExt.PeterWeyl.peter_weyl" },
  proofs: ["prf:categorical-fourier-peter-weyl"],
  uses: ["prop:quantum-integer-peter-weyl", "def:categorical-fourier", "prop:categorical-fourier-exists", "def:quantum-observable-universe"],
  cites: ["woronowicz1987", "larson-sweedler1969", "sweedler1969", "klimyk-schmudgen1997"],
  tags: ["fourier", "peter-weyl", "proved"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was conj:categorical-fourier-peter-weyl (bean qou-1zh7), which asked only that the quantum integers are units and is false in that form: MathlibExt.PeterWeylCounterexample.quantum_integers_do_not_suffice. Lean for items 1 and 2: MathlibExt/PeterWeylSchurFamily.lean. The statement over an algebraically closed field is cited, not in Lean." },
  ],
});
