import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Bring's Surface and the Curve $y^2 = x^5 - 1$",
  label: "chap:genus-two-quintic",
  sections: [
    section({
      title: "What the two curves share",
      label: "sec:genus-two-quintic",
      blocks: [
        "genus-two-quintic-intro",
        "hyperelliptic-z5-classification-interpretation",
        "bring-z5-descent",
        "x5-bring-prym-jacobian",
        "weight-identification-consequences",
        "branch-phase-mass-tower-witness",
      ],
    }),
    section({
      title: "Two further ideas",
      label: "sec:mirror-bundle-and-stokes",
      blocks: [
        "mirror-bundle-and-stokes-intro",
        "e-minus-one",
        "q-zero-stokes-region-identification",
      ],
    }),
  ],
});
