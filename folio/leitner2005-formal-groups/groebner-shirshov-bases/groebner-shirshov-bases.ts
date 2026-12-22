import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Gröbner–Shirshov Bases",
  label: "chap:groebner-shirshov-bases",
  sections: [
    section({
      title: "Generalities",
      label: "sec:gs-generalities",
      blocks: [
        "gs-introduction",
        "admissible-system",
        "division-theorem",
        "buchberger",
        "free-algebras",
        "field-normal-forms",
        "field-gs-criterion",
      ],
    }),
    section({
      title: "PBW for $U\\mathfrak{g}$",
      label: "sec:pbw",
      blocks: [
        "pbw-setting",
        "jacobi-gs",
        "jacobi-gs-proof",
        "pbw",
        "pbw-proof",
        "pbw-freeness",
        "ug-lambda",
        "ug-first-order",
        "ug-first-order-proof",
      ],
    }),
    section({
      title: "Conditions on first-order data",
      label: "sec:deformation-conditions",
      blocks: [
        "first-order-conditions",
        "sg-conditions",
      ],
    }),
  ],
});
