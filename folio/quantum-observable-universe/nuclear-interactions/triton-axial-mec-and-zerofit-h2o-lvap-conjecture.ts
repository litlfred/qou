import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis",
  lean: {
    ref: "qou:QOU.Nuclear.TritonAxialMecAndRow2BondEnergy.TritonAxialMecAndZeroFitLvapClass",
  },
  title:
    "Equilateral $K_3$ $\\Delta(1232)$ axial meson-exchange coupling for ${}^3\\mathrm{H} \\to {}^3\\mathrm{He}$ beta decay and two-center Rydberg coupling for $\\mathrm{O\\text{--}H}$ bond dissociation and water latent heat",
  uses: ["thm:triton-axial-mec-and-zerofit-h2o-lvap"],
  cites: [
    "schiavilla1998",
    "baroni2016",
    "ericson-weise1988",
    "sirlin1967",
    "slater1930",
    "clementi-raimondi1963",
    "heitler-london1927",
    "cusachs1965",
    "bent1961",
  ],
  tags: [
    "tritium",
    "beta-decay",
    "meson-exchange-currents",
    "covalent-bonding",
    "slater-screening",
    "open-problem",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`TritonAxialMecAndZeroFitLvapClass` in `QOU/Nuclear/TritonAxialMecAndRow2BondEnergy.lean`, `0` global instances, integer consistency witness `trivialModelTritonAxialMecAndZeroFitLvap`, bean `qou-w7a4`) separating the proved Stage-T2 `64`-state `K_3` spin-isospin, Blatt-Blin-Stoyle-Schiavilla, Pauling sum-of-squares, Slater screening, and Rydberg-factorization theorems of `thm:triton-axial-mec-and-zerofit-h2o-lvap` from the three-body spatial radial wave-function and two-center molecular overlap identifications evaluated in `rem:triton-axial-mec-and-zerofit-h2o-lvap-comparison`.",
    },
  ],
});
