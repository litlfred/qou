import { chapter, section } from "../../schema/builders";

/**
 * Annex I: Finite Duality over Ordered Rings (cross-reference signpost to Volume 0).
 */
export default chapter({
  tabLabel: "I",
  title: "Finite Duality over Ordered Rings",
  label: "app:finite-duality",
  sections: [
    section({
      title: "Finite duality: Farkas' lemma, linear and semidefinite programs",
      label: "sec:mba-finite-duality",
      blocks: [
        "finite-duality-signpost",
      ],
    }),
  ],
});
