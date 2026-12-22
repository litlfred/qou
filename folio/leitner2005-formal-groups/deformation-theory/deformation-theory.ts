import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Deformation Theory",
  label: "chap:deformation-theory",
  sections: [
    section({
      title: "Generalities",
      label: "sec:deformation-generalities",
      blocks: [
        "deformation-generalities",
        "deformation",
        "hochschild-cochains",
        "hochschild-remark",
        "weak-deformation",
        "weak-deformation-data",
      ],
    }),
    section({
      title: "Deformation of $S\\mathfrak{g}$",
      label: "sec:deformation-of-sg",
      blocks: [
        "deformation-of-sg",
        "kks-natural",
        "skewed-bracket-formula",
        "skewed-biderivation",
        "skewed-biderivation-proof",
        "skewed-cohomologous",
        "skewed-cohomologous-proof",
        "cohomologous",
        "cohomologous-proof",
      ],
    }),
  ],
});
