import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:conj:quantum-computational-universality",
  label: "rem:skein-turing-machine",
  title: "A Turing machine is a braid; its Skein decomposition is the path integral",
  tags: [
    "turing-machine",
    "braid",
    "skein-decomposition",
    "path-integral",
    "descent",
    "information-theory",
    "planck-computation",
  ],
  uses: ["prop:skein-bar-antisymmetry"],
});
