import { remark } from "../../schema/builders";

export default remark({
  label: "rem:noble-gas-characterization",
  renamedFrom: ["prop:noble-gas-characterization"],
  lean: { ref: "qou:QOU.MassTheory.noble_gas_characterization", validation: "not_checked" },
  title:
    "Noble gases and closed sub-Hopf partitions: a comparison",
  tags: [
    "noble-gas",
    "hopf-link",
    "sub-link",
    "braid-word",
    "closed-shell",
    "linking-site",
    "helium",
    "neon",
    "argon",
  ],
  uses: ["rem:helium-hopf-diagram"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from prop: to rem: (owner card 2026-12-07, 'Draft all fixes as PRs'). As stated the iff was false: with strictly increasing levels the admissible electron counts are the sums of distinct 2n^2, which include 18 but exclude 36, 54 and 86 (Kr, Xe, Rn) and admit 8 and 20 (O, Ca); the table used repeated shells, which breaks monotone nesting; chemical inertness had no definition in linking terms; the reverse direction rested on an unstated shell conjecture. Dropping monotone nesting does not repair it, since repeated 2-shells then admit every even p. The old proof block is now rem:noble-gas-characterization-sketch." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration noble_gas_characterization proves the equivalence by projecting the field claim_noble_iff_curls of the hypothesis class AtomLike, so it assumes the conclusion; the characterisation of noble gases by a partition of the electron cloud into closed sub-Hopf links is not formalised." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner choice 2026-11-21, 'rebuild the rest on sigma_0 sigma_1 sigma_0'; issue #8822): rebuilt on the electron word sigma_0 sigma_1 sigma_0 in B_3, whose closure is the Hopf link. Photon absorption is the strand-adding curl (Markov stabilisation), so the level is n = w - 2 (QOU.BraidKnot.ElectronLevelWord). Where a statement was built on the trefoil's own geometry it is now stated as not re-derived; the trefoil is kept as the backup reading." },
    {
      kind: "caveat",
      date: "2026-06-16",
      body:
        "**Categorical σ_F does not reproduce the stated ionization mechanism.** " +
        "An exploratory 50-dps computation of the confinement shadow price " +
        "σ_F(k) along the electron-dressing chain (auditOnly witness " +
        "`sigma-f-electron-shell-chain`) does **not** support the *Relation to " +
        "ionization energy* mechanism as written: σ_F(k) *decays* monotonically " +
        "along the chain rather than peaking at closed shells, and the " +
        "Wedderburn degeneracy μ≥2 (the categorical analogue of 'full curls') " +
        "is *generic* across Hecke levels, not specific to closed shells. " +
        "Separately, the pure 2n² cumulative-closure series (2,10,28,60,…) " +
        "reproduces the observed noble-gas Z (2,10,18,36,54,86) only for He and " +
        "Ne — the C1 'magic numbers observed, not derived' gap (see " +
        "`shell-construction-rules`), made precise for electron shells. The " +
        "topological characterization (full shell = full curls) stands as a " +
        "definition; the ionization-energy and shell-closure claims are " +
        "*interpretations* pending a categorical derivation, not results. " +
        "See docs/audits/2026-06-16-gram-q-approximation-audit.md context.",
    },
  ],
});
