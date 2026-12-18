import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Birch and Swinnerton-Dyer Framing (Rung 2b)",
  label: "chap:birch-swinnerton-dyer-framing",
  sections: [
    section({
      title: "Central-point specialisation of Bring's $H^1$ factor, Kummer torsion blindness, and Selmer torsors",
      label: "sec:bsd-framing",
      blocks: [
        "bsd-framing-intro",
        "bsd-bring-h1-and-kummer-torsion-wall",
        "bsd-fibre-rank-identification",
        "q-birch-swinnerton-dyer",
        "q-bsd-rank-zero",
        "q-bsd-classical-limit",
        "bsd-surreal-bound",
        "adelic-tate-bsd-reduction",
      ],
    }),
  ],
});
