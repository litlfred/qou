import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Formal Groups",
  label: "chap:formal-groups",
  sections: [
    section({
      title: "Formal group laws",
      label: "sec:formal-group-laws",
      blocks: [
        "formal-groups-intro",
        "formal-group-law",
        "formal-group",
        "power-series-topology",
        "group-object",
        "infinitesimal",
        "reduced-and-completed",
        "co-group-object",
        "coordinates-and-laws",
        "additive-multiplicative",
      ],
    }),
    section({
      title: "Bialgebras of formal groups",
      label: "sec:bialgebras",
      blocks: [
        "bialgebras-intro",
        "continuous-dual",
        "bialgebra",
        "formal-group-bialgebra",
        "distributions",
        "dist-filtration",
        "dvps",
        "cartier-duality",
        "cartier-duality-proof",
        "additive-basis-of-dist",
        "additive-basis",
        "filtration-by-degree",
      ],
    }),
  ],
});
