import { chapter, section } from "../../schema/builders";

/**
 * Annex I: Finite Duality over Ordered Rings (signpost).
 *
 * All 10 particle-free Lean-verified theorems of this annex were pulled up into
 * Volume 0 (`meqou-foundations`, Chapter `chap:quantum-networks-entanglement`,
 * Section `sec:finite-duality-ordered-rings`) under the strangulation pull-up
 * pattern (`qou-axp1` Tranche A1) so non-Standard-Model domains can cite them
 * directly from Volume 0 without referencing the Annexes.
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
