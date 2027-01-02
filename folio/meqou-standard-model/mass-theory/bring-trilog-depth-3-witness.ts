import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bring-trilog-depth-3-witness",
  renamedFrom: ["conj:bring-trilog-depth-3-witness"],
  title: "The trilogarithm at $\\zeta_5$ as a depth-3 value (a reading)",
  computation: {
    engine: "mpmath",
    script:
      "computations/bring_trilog_zeta5_depth_3.py",
    witness:
      "computations/bring-trilog-zeta5-depth-3.witness.json",
    status: "verified",
  },
  uses: ["def:two-filtration-bridge-general", "prop:bring-trilog-imaginary-tate-rational"],
  cites: [
    "bloch2000",
    "kontsevich1995",
    "zagier1986",
  ],
  tags: [
    "reading",
    "depth-3",
    "trilogarithm",
    "zeta-5",
    "bring",
    "S5-symmetry",
    "graded-mikusinski",
    "functional-equation-cross-validation",
    "50-digit-precision",
    "numerical-witness",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 10:12Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-readings-2027-01-02): conjecture to remark, marked as a reading. The displayed formula is the definition of the real and the imaginary part; the value of the imaginary part is prop:bring-trilog-imaginary-tate-rational. The Lean ref was a stub and is dropped." },
    {
      kind: "status",
      body: "**Numerically discharged at 50 digits via functional-equation\ncross-validation.** Depth correspondence verified by construction\n(single $\\mathrm{Li}_3$ factor $\\Rightarrow$ depth 3 on both sides).\nGeometric realisation as a hyperbolic 4-manifold volume is **open**.",
    },
  ],
});
