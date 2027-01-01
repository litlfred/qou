import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-14 BH seed mass distribution and high-z LRD comoving number density (#22048): added clear plain-language Vol 3 summary of Pop-III shortfall (35.3x GN-z11, 469x UHZ1, 1,031x GHZ9), in-situ dense-cocoon halo peak at z = 4-8 (1.39e-4 to 1.59e-5 cMpc^-3) and 17.5x drop by z = 2, trans-aeon 10^4-10^5 M_sun Hawking survival cutoff (333x-33,307x below Planck CMB bounds, F26 explicitly open), and sharp z > 10 discriminator (72x at z = 12, 8,098x at z = 15). Backed by QOU.StandardModel.QOUSeedMassDistributionAndLRDNumberDensityBridge and 128/120/85-dps dual-engine witness qou-seed-mass-distribution-and-lrd-density.witness.json (max_rel_diff 5.70e-107, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol34-wave14-bhseeds-superrad-ftable.md",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE; INTENT-MISMATCH.** Part 1 is already proved unconditionally for every q>1 (`qou_lqg_partition_pole_instance`); part 2 is a restatement and part 3 a definition (γ := s*/2π). The q→1 limit does not reproduce the cited count: with exponent τ(C_q(V_j)) = Casimir j(j+1), the root of Σ(2j+1)e^{-s j(j+1)} = 1 gives γ(1) = 0.20829 (mpmath, 20 digits), whereas Domagała–Lewandowski/Meissner use area ∝ √(j(j+1)) and give 0.23753 (Ghosh–Mitra counting gives 0.27407). Matching S = A/4 needs the exponent to be the area eigenvalue √(j(j+1)), not the Casimir. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:lqg-entropy-qdim-partition-pole",
  title: "Horizon entropy as the $q$-dimension partition-function pole",
  lean: {
    ref: "qou:QOU.GravitySpacetime.LQGEntropyQDimPartitionPole",
  },
  uses: [
    "meqou-foundations:prop:reeb-u1-chart-swap",
    "meqou-foundations:def:projective-line-object",
    "meqou-foundations:prop:hecke-three-strand-wedderburn",
  ],
  cites: [
    "domagala-lewandowski-2004",
    "meissner2004",
    "ashtekar-baez-corichi-krasnov-1998",
  ],
});
