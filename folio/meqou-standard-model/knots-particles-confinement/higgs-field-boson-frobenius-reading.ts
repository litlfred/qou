import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:higgs-frobenius-nakayama",
  label: "rem:higgs-field-boson-frobenius-reading",
  title: "Reading: Higgs field, Higgs boson and eaten Goldstones in the Frobenius algebra",
  uses: [
    "prop:higgs-frobenius-nakayama",
    "prop:higgs-singlet-adjoint-channels",
    "prop:higgs-chiral-difference",
    "prop:self-dual-higgs-real-volume",
    "def:higgs-boson",
  ],
  tags: ["categorical-higgs", "interpretation", "goldstone", "frobenius"],
});
