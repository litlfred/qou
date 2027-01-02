import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jonquiere-cyclotomic-bernoulli-rationality",
  renamedFrom: ["prop:jonquiere-cyclotomic-tate-rationality"],
  title: "Jonquière cyclotomic polylogarithm identity and Bernoulli rationality at roots of unity",
  lean: {
    ref: "qou:QOU.Transcendental.BraidKnotOctonion.JonquiereCyclotomicTateRationalityReal.jonquiere_tate_rationality_complex",
    validation: "leanok",
  },
  computation: {
    engine: "mpmath",
    script: "computations/jonquiere_cyclotomic_general.py",
    witness:
      "computations/jonquiere-cyclotomic-general.witness.json",
    status: "verified",
  },
  uses: [],
  proofs: ["prf:jonquiere-cyclotomic-bernoulli-rationality"],
  cites: ["lewin1981", "zagier-dilogarithm"],
  tags: ["polylogarithm", "jonquiere", "bernoulli-polynomial", "cyclotomic"],
});
