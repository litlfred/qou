import { definition } from "../../schema/builders";

/**
 * The molecular braid: extending atomic braids to multi-atom systems
 * by Hopf-linking pre-computed atomic braids with shared electron trefoils.
 */
export default definition({
  label: "def:molecular-braid",
  defines: ["molecular-braid"],
  title: "Molecular braid $H_{N_{\\mathrm{mol}}}(q)$",
  lean: { ref: "qou:QOU.Molecular.MolecularBraid",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:hecke-normal-form",
    "rem:confinement-layer-operator-selection",
  ],
  tags: [
    "molecular",
    "hecke-algebra",
    "covalent-bond",
    "iterative-construction",
  ],
  computation: {
    engine: "python",
    script: "computations/ch-bond-writhe-lp.py",
    witness: [
      "computations/ch-bond-writhe-lp.witness.json",
      "computations/molecular-frobenius-lp.witness.json",
      "computations/molecular-trefoil-scan.witness.json",
      "computations/unified-mass-molecular.witness.json",
    ],
    status: "experimental",
  },
});
