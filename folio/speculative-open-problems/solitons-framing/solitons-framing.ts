import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Solitons on the Cone over Bring's Surface",
  label: "chap:solitons-framing",
  sections: [
    section({
      title: "Where a self-dual field can live",
      label: "sec:solitons-framing",
      blocks: [
        "solitons-framing-intro",
        "no-static-field-on-closed-base",
        "no-static-field-on-closed-base-proof",
        "circle-bundle-field",
        "circle-bundle-field-proof",
        "field-on-exceptional-divisor",
      ],
    }),
    section({
      title: "The cone seen from the pair coordinates",
      label: "sec:bring-cone-pair-coordinates",
      blocks: [
        "bring-cone-colour-roots",
        "bring-cone-colour-roots-proof",
        "bring-cone-over-pair-plane",
        "instanton-on-bring-cone",
        "solitons-by-sector",
      ],
    }),
  ],
});
