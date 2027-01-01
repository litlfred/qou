import { definition } from "../../schema/builders";

export default definition({
  label: "def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis",
  renamedFrom: ["conj:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis"],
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
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd), under the one-rule relabelling of the same day: the block fixes a choice of the model, so it is a definition. The Lean class is kept as the formal statement of the choice. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`TritonAxialMecAndZeroFitLvapClass` in `QOU/Nuclear/TritonAxialMecAndRow2BondEnergy.lean`, `0` global instances, integer consistency witness `trivialModelTritonAxialMecAndZeroFitLvap`, bean `qou-w7a4`) separating the proved Stage-T2 `64`-state `K_3` spin-isospin, Blatt-Blin-Stoyle-Schiavilla, Pauling sum-of-squares, Slater screening, and Rydberg-factorization theorems of `thm:triton-axial-mec-and-zerofit-h2o-lvap` from the three-body spatial radial wave-function and two-center molecular overlap identifications evaluated in `rem:triton-axial-mec-and-zerofit-h2o-lvap-comparison`.",
    },
  ],
});
