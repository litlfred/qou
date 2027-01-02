import { chapter, section } from "../../schema/builders";

/**
 * Chapter 12: Molecular Construction from Nucleon Braids.
 *
 * Extends the iterative atomic braid constructor (Ch 11) to molecules.
 * Atoms are built bottom-up from nucleons, then joined via shared
 * electron trefoils (covalent bonds).  The LP dual finds optimal
 * binding at each stage.
 *
 * Computational progression:
 *   H₂ → CO → CO₂ → CH₄ → C₂H₆ → C₆H₆
 * Each molecule is computed iteratively: build atoms, then assemble
 * the molecular braid and optimize binding.
 */
export default chapter({
  title: "Molecular Construction from Nucleon Braids",
  label: "chap:molecular-construction",
  sections: [
    // ── §1. From atoms to molecules ─────────────────────────────────
    section({
      title: "The molecular Hecke algebra",
      label: "sec:molecular-hecke-algebra",
      blocks: [
        "molecular-construction-chapter-thread",
        "molecular-hecke-algebra-intro",
        "metallic-character-knot",
        "covalent-bond-types",
        "molecular-braid",
        "molecular-crossing-table",
        "molecular-crossing-table-table-data",
        "covalent-bond-shared-trefoil",
        "covalent-bond-order-and-lp-selection",
        "molecular-bond-binding-from-trefoil-insertion",
        "molecular-bond-binding-from-trefoil-insertion-proof",
        "ilp-covalent-bond",
      ],
    }),

    // ── §1b. Assembly projectors from symmetry (general) ───────────
    section({
      title: "Assembly projectors from symmetry",
      label: "sec:molecular-assembly-projector",
      blocks: [
        "molecular-assembly-projector-intro",
        "molecular-strand-partition",
        "molecular-strand-partition-remark",
        "parabolic-hecke-subalgebra",
        "parabolic-hecke-subalgebra-remark",
        "molecular-assembly-projector",
        "molecular-assembly-projector-remark",
        "assembly-projector-exists",
        "assembly-projector-exists-proof",
        "benzene-symmetric-projector",
        "aromaticity-as-symmetric-projection",
      ],
    }),

    // ── §2. Electron shells as braid capacity ───────────────────────
    section({
      title: "Electron shells, self-square $2n^2$ capacity, and $\\Phi_1$ shell filling",
      label: "sec:electron-shells",
      blocks: [
        "electron-shells-intro",
        "electron-shell-braid-capacity",
        "atomic-valence-open-sites",
        "atomic-valence-open-sites-remark",
        "shell-capacity-self-square",
        "shell-capacity-self-square-proof",
        "shell-space-is-self-square",
        "shell-filling-rule",
        "shell-filling-rule-proof",
        "shell-filling-rule-aufbau-hund",
        "shell-filling-exchange",
        "shell-filling-exchange-proof",
        "shell-filling-cost-separation",
        "shell-filling-pairing-gap",
        "shell-filling-equivalent-orbitals",
        "shell-filling-equivalent-orbitals-proof",
        "shell-filling-rule-table-data",
        "shell-filling-electronegativity-ilp",
        "valence-from-braid",
        "rydberg-content-ladder",
        "lattice-green-function-decay",
        "lattice-green-function-decay-proof",
        "rydberg-scale-balance",
        "helium-scale-balance",
        "helium-scale-balance-proof",
        "helium-hylleraas-convergence",
        "helium-relativistic-finite-mass",
        "rydberg-qdim-ladder-not-rydberg",
        "p-shell-term-ratio",
        "p-shell-term-ratio-proof",
      ],
    }),
    section({
      title: "Quotient-atom Hecke normal forms and Bruhat palindromicity",
      label: "sec:quotient-atom-nf-palindromicity",
      blocks: [
        "quotient-atom-nf-palindromicity-intro",
        "shell-closure-nf-term-count",
        "shell-closure-nf-term-count-table2-data",
        "shell-closure-nf-term-count-table1-data",
        "quotient-atom-almost-every-power",
        "quotient-atom-almost-every-power-proof",
        "palindromicity-orbital-type",
        "palindromicity-orbital-type-proof",
      ],
    }),

    // ── §3. H₂: the covalent bond prototype ────────────────────────
    section({
      title: "Hydrogen molecule $H_2$: the covalent bond prototype",
      label: "sec:h2-computation",
      blocks: [
        "h2-computation-intro",
        "h2-molecular-braid",
        "h2-molecular-braid-remark",
        "h2-molecular-braid-table-data",
        "h2-covalent-channel-interference",
        "h2-lp-dual-binding",
        "h2-lp-dual-binding-proof",
        "h2-bond-length-interpretation",
      ],
    }),

    // ── §4. CO: heteronuclear bonding ───────────────────────────────
    section({
      title: "Carbon monoxide: heteronuclear bonding",
      label: "sec:co-computation",
      blocks: [
        "co-computation-intro",
        "co-molecular-braid",
        "co-molecular-braid-carbon-monoxide",
        "co-lp-dual-binding",
        "co-lp-dual-binding-proof",
        "co-dative-third-channel",
        "co-lp-dual-orthogonal-channels",
        "embeddable-knot-operator-remark",
        "embeddable-cardinality-vs-energy",
        "co-triple-bond-energy",
      ],
    }),

    // ── §5. CO₂: linear triatomic ──────────────────────────────────
    section({
      title: "Carbon dioxide: linear triatomic molecule",
      label: "sec:co2-computation",
      blocks: [
        "co2-computation-intro",
        "co2-molecular-braid",
        "co2-molecular-braid-remark",
        "co2-lp-dual-binding",
        "co2-lp-dual-binding-proof",
        "co2-linear-geometry-and-d0",
        "co2-lp-dual-shadow-prices",
        "co2-vsepr-and-per-bond-energy",
        "co2-double-bond-symmetry",
      ],
    }),

    // ── §6. CH₄: tetrahedral methane ────────────────────────────────
    section({
      title: "Methane: four equal bonds",
      label: "sec:ch4-computation",
      blocks: [
        "ch4-computation-intro",
        "ch4-molecular-braid",
        "ch4-molecular-braid-remark",
        "ch4-lp-dual-binding",
        "ch4-lp-dual-binding-proof",
        "ch4-hydrogen-interactions",
      ],
    }),

    // ── §6b. H₂O: bent triatomic via the assembly projector ────────
    section({
      title: "Water: $C_{2v}$ bent geometry and tetrahedral hydrogen-bond directions",
      label: "sec:h2o-computation",
      blocks: [
        "h2o-computation-intro",
        "h2o-molecular-braid",
        "h2o-molecular-braid-remark",
        "h2o-c2v-from-projector",
        "h2o-bent-geometry",
        "tetrahedral-hbond-directions",
        "tetrahedral-hbond-directions-proof",
        "h2o-bond-angle-shift",
        "h2o-bond-angle-shift-proof",
      ],
    }),
    section({
      title: "Domain-weighted VSEPR angles, Kutzelnigg rehybridization, and Pauling ice entropy",
      label: "sec:vsepr-kutzelnigg-pauling-ice",
      blocks: [
        "vsepr-kutzelnigg-pauling-ice-intro",
        "symmetric-block-domain-weight",
        "symmetric-block-domain-weight-proof",
        "domain-weight-vsepr-angles",
        "weighted-repulsion-global-minimum",
        "weighted-repulsion-global-minimum-proof",
        "kutzelnigg-hybridization-and-zero-fit-lvap",
        "kutzelnigg-hybridization-and-zero-fit-lvap-proof",
        "core-valence-koszul-hybridization-and-bond-angles",
        "core-valence-koszul-hybridization-and-bond-angles-proof",
        "ice-pauling-residual",
        "ice-pauling-residual-proof",
        "two-hydrogen-bond-factor",
        "two-hydrogen-bond-factor-proof",
      ],
    }),

    // ── §7. C₆H₆: benzene and delocalization ──────────────────────
    section({
      title: "Benzene: delocalization from threading links",
      label: "sec:benzene-computation",
      blocks: [
        "benzene-computation-intro",
        "benzene-molecular-braid",
        "benzene-molecular-braid-remark",
        "benzene-threading-selection",
        "benzene-bond-equalization",
        "benzene-assembly-spine",
        "assembly-shortest-production",
        "assembly-emission-ledger",
      ],
    }),

    // Moved from fluid-dynamics when that chapter went to Volume 1 (bean qou-v5c1).
    section({
      title: "Two-vortex scattering channels",
      label: "sec:two-vortex-scattering-channels",
      blocks: [
        "two-vortex-scattering-channels",
      ],
    }),

    // ── §8. Iterated confinement tower and toric stoichiometry ──────
    section({
      title: "Iterated confinement layers and toric chemical stoichiometry",
      label: "sec:confinement-tower-stoichiometry",
      blocks: [
        "confinement-tower-stoichiometry-intro",
        "iterated-confinement-layer",
        "lepton-ladder-confinement-chirality",
        "adiabatic-confinement-gap-stability",
        "adiabatic-confinement-gap-stability-proof",
        "five-layer-confinement-tower-rg",
        "toric-diophantine-stoichiometry",
        "toric-diophantine-stoichiometry-proof",
        "toric-chemical-groebner-geometry",
        "outro-molecular-construction",
      ],
    }),
  ],
});
