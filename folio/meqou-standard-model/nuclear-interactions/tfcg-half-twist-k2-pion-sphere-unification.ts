import { definition } from "../../schema/builders";

export default definition({
  label: "def:tfcg-half-twist-k2-pion-sphere-unification",
  renamedFrom: ["conj:tfcg-half-twist-k2-pion-sphere-unification"],
  lean: {
    ref: "qou:QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder.HalfTwistDihedralPionSphereUnificationClass",
  },
  title:
    "Closed-dihedral spin-$\\tfrac{1}{2}$ half-twist edge-share framing and pion-Compton sphere Pauli-ladder Fermi unification on the three-dimensional $\\Lambda_{\\mathrm{FCC}}$ nuclear complex",
  uses: [
    "thm:half-twist-dihedral-framing-and-pion-sphere-ladder",
    "conj:star-homogenized-one-cell-kinetic-binding",
    "conj:pauli-ladder-fermi-spacing",
    "conj:one-nuclear-density",
    "conj:t1-interface-pairing",
    "conj:three-strand-port-cap",
    "conj:linear-spectral-measure",
  ],
  cites: ["turaev-viro1992", "jones1987", "wigner1937", "danielewicz-lee2009"],
  tags: [
    "nuclear-binding",
    "beta-decay",
    "edge-share",
    "skein-theory",
    "pauli-ladder",
    "symmetry-energy",
    "pairing",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner's cards of 2027-01-01: \"A Yes, one rule (Recommended)\" (a choice becomes a definition) and \"B Relabel both together\" (the block and the accuracy rows that rest on it change at once; a row that rests on a choice is Selected, by the rule of 2026-12-10). No number changed. The Lean class is kept as the formal statement of the choice: it defines a free symbol by an equation. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-accuracy-choices/`." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Explicit `[Conditional]` hypothesis carrier (`HalfTwistDihedralPionSphereUnificationClass`, `0` instances) for the five-class half-twist dihedral edge share $s_k = q^{2 - k/2} / [2]_q$ ($k = t_e + o_e \\in \\{0, 1, 2, 3, 4\\}$) and common pion-Compton sphere Pauli-ladder scale $a_{\\mathrm{kin}}^{\\mathrm{K2}} = 8.02239\\;\\mathrm{MeV}$ evaluated in `computations/probes/tf_cg_half_twist_k2_ladder_unification_probe.py` (bean `qou-ac2t`). Zero fitted parameters.",
    },
  ],
});
