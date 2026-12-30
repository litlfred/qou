import { identification } from "../../schema/builders";

/**
 * Conditional hypothesis behind the pre-fibre H_3(q) Borromean diquark-quadrupole companion rows
 * (`m_n_borromean_quadrupole`, `delta_m_np_borromean_quadrupole`, and `q_beta_borromean_quadrupole`)
 * of the accuracy scorecard. Formalised as `BorromeanDiquarkQuadrupoleSplitClass` with no global instance.
 */
export default identification({
  label: "ident:borromean-diquark-quadrupole-split",
  title:
    "Pre-fibre $H_3(q)$ Borromean diquark polarization and $q^{-1/2}$ trace-free charge-quadrupole framing scale for the nucleon mass split",
  lean: {
    ref: "qou:QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass",
  },
  uses: [
    "meqou-standard-model:prop:borromean-diquark-quadrupole-split",
    "meqou-standard-model:conj:decay-energy-scale",
    "meqou-standard-model:conj:proton-borromean-assembly",
  ],
  cites: ["borsanyi-et-al-2015", "cottingham1963", "codata2022"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/borromean_diquark_quadrupole_split_probe.py",
    witness:
      "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: ["hecke-algebra", "isospin", "diquark", "quadrupole", "beta-decay"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Tracked by bean qou-5p2n: packages the hypothesis class `QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass` (`0` global instances, constructive rational consistency `borromeanDiquarkQuadrupoleSplitClass_consistent` at `q_half = 2, q = 4`, and conditional `NucleonSplitScale` discharge theorem `nucleonSplitScale_of_borromeanDiquarkQuadrupole`) in `QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean` and 85-dps witness `computations/probes/borromean-diquark-quadrupole-split-probe.witness.json`.",
    },
  ],
});
