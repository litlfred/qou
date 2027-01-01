import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The strand labels now enter the Lean (bean qou-3pw7): `QOU.CategoricalNeutron.exists_labelled` adds to `exists_in_hecke` the quantum traces of the Borromean word on the labels $\\{u,d,d\\}$ and $\\{u,u,d\\}$ and proves that they differ (`QOU/BraidsAndKnots/NucleonStrandLabelTrace.lean`; $d$ is the first basis vector, owner ruling 2026-12-05). The scope paragraph and the narrower title of the same day are no longer needed." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: **Scope.** The Lean result proves that" },
    { kind: "status", date: "2026-12-15", body: "LP stability at $z = q^3/(q^2+1)$ is settled (owner card 13:01Z, option A): `QOU.CategoricalNeutron.lpStable_at_zD` proves, for every $q > 1$, that it is LP-stable exactly when the $\\sigma_0$ numerator $q^{14} - 3q^{12} + \\dots - 1$ is $\\le 0$, that these $q$ form an initial interval, that it is stable for $q \\le 31/20$ and not stable for $q \\ge 311/200$; so it is stable exactly on $1 < q \\le q^*$, $q^* \\approx 1.5548$ (ring-first lemma `borromean_lpStable_zD_iff` in `QOU/MassTheory/BorromeanLPStability.lean`; over ℝ the root $q^* \\in (31/20, 311/200)$ exists by `borromean_lpStable_zD_real`; standard axioms only). The `lean.ref` stays `exists_in_hecke`." },
    { kind: "status", date: "2026-12-11", body: "The statement now says what `exists_in_hecke` proves (result-completeness standing rule 2): the underlying element is the Borromean word, whose normal-form coordinates are well defined in every algebra satisfying the Hecke and braid relations, and the strand weights label the strands without changing the word. The proof no longer speaks of a product of typed crossings, which neither the definition nor the Lean contains." },
    { kind: "note", date: "2026-12-07", body: "[Superseded 2026-12-15 for LP stability: now formalised, see the 2026-12-15 status note.] Lean now backs the well-definedness claim: `QOU.CategoricalNeutron.exists_in_hecke` (via `QOU.BorromeanNF.borromean_word_well_defined`) gives one normal-form coordinate vector of $H_3(q)$ that evaluates to $(\\sigma_1\\sigma_2^{-1})^3$ in every algebra satisfying the Hecke and braid relations. The colour labels do not change the braid word. LP-stability stays unformalised, as the statement says. The older caveats about the zero witness refer to the previous target `CategoricalNeutron.exists`, which is kept." },
    { kind: "caveat", date: "2026-11-29", body: "[Superseded: existence by the 2026-12-07 note, LP stability by the 2026-12-15 status note.] The Lean declaration CategoricalNeutron.exists proves inhabitation by the witness with zero skein data; that 𝔫 = B_3(𝔲, 𝔡, 𝔡) is a well-defined LP-stable element of H_3(q) is not formalised." },
    {
      kind: "caveat",
      date: "2026-08-08",
      body:
        "[Superseded 2026-12-15: the Hecke normal form and LP stability are now formalised, see the 2026-12-07 note and the 2026-12-15 status note.] **Lean sibling proves a degenerate witness.** " +
        "`QOU.CategoricalNeutron.exists` is `Nonempty CategoricalNeutron`, " +
        "discharged by `skein_ud = skein_dd = 0` — a zero-mass neutron. As " +
        "for the proton, the statement above asserts an LP-stable element of " +
        "$H_3(q)$ while `CategoricalNeutron` carries no properties, so the " +
        "claim is *unstatable* against the type rather than merely unproved. " +
        "Blocked on the Hecke NF reduction infrastructure. Class A + " +
        "narrative audit: " +
        "`docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md`.",
      see: "docs/audits/2026-08-08-narrative-lean-equivalence-nonempty-kernels.md",
    },
  ],
  label: "prop:categorical-neutron-exists",
  title: "Existence of the categorical neutron",
  lean: { ref: "qou:QOU.CategoricalNeutron.exists_labelled",
    validation: "not_checked",
  },
  uses: ["def:categorical-neutron", "prop:categorical-proton-exists"],
  proofs: ["prf:categorical-neutron-exists"],
  tags: ["existence", "neutron", "baryon"],
});
