import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-spectral-sunset-selection",
  title: "Selection rule for the typed spectral sunset on Bring's surface",
  lean: { ref: "qou:QOU.Transcendental.Brings.SunsetIntegral.spectral_sunset_statement_integral" },
  cites: ["serre1977"],
  uses: ["prop:bring-harmonic-types", "prop:bring-reflection-parity"],
  tags: ["brings-surface", "harmonics", "representation-theory", "maass", "two-loop", "selection-rule"],
  proofs: ["prf:bring-spectral-sunset-selection"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Bean `qou-vyjx`: the two assumptions of the earlier statement are proved. `invariants_eq_zero_of_sum_trace` (module `MathlibExt.InvariantsFromCharacter`): over a domain of characteristic zero in which the group order is a unit, a finite free representation whose character sums to zero has no nonzero invariants. `spectral_sunset_statement_integral` (module `QOU.Transcendental.BringsSurface.BringSunsetIntegral`): the triple integral over a compact metric space of finite area, for the two-dimensional Hausdorff measure, is invariant under isometries, and the selection rule follows. Still taken as given in Lean: that the modes are typed (the statement chooses such an eigenbasis), that $S_5$ and $c$ act on $\\mathcal{B}$ by isometries, that the Hausdorff measure is finite and is the area up to a constant, and that the seven rows of the character table are characters of representations of $S_5$. The version over a commutative ring stays as `spectral_sunset_statement_of_schur`. The expansion of $\\iint G^3$ over the full spectrum is proved in prose only. This supersedes the 2026-12-11 and 2026-11-28 notes where they differ.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fill-lean wave (bean `qou-kmno`): the selection rule (S) is now a conclusion, proved in `QOU/Core/BringSunsetSchur.lean` (`bring_selection`, from `MathlibExt/InvariantTrilinearSchur.lean`: `invariant_functional_eq_zero`, `trilinear_isotypic_eq_zero`, `trilinear_parity_eq_zero`, `SchurTypedDatum.selection`) over a commutative ring with 120 and 2 units. The remaining hypotheses are the invariance of the triple integral under S5 and the reflection (analytic: isometries preserve the area form) and, in Lean, the field `SchurTypedDatum.no_invariants`: a type triple with N = 0 has no invariants in its tensor product (the character formula for the multiplicity, serre1977). The Schur argument formerly in rem:bring-sunset-selection-schur is now the proof.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 3): the selection rule, which the Lean takes as the field `TypedCut.selection`, is now the stated hypothesis (S); its justification (isometry invariance and Schur's lemma) moves to `rem:bring-sunset-selection-schur`. lean.ref names the bundle `spectral_sunset_statement` (`QOU/Core/BringSpectralSunsetStatement.lean`): under (S), the allowed-only sum, the vanishing forbidden partials and the counts. Formalising (S) is tracked by bean `qou-kmno`.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Bean `qou-u81q`. This is the hyperbolic counterpart of the flat-torus sunset in `docs/audits/2026-11-28-alpha-em-two-loop-measure-bring.md` (PR #9860), taken here at the coordinator's request after that thread closed. Lean, sorry-free, standard axioms only: `QOU/BringsSurface/BringTripleSelection.lean` (the table $N$) and `QOU/Transcendental/BringsSurface/BringSpectralSunset.lean` (the cut sunset over opaque labels, with ring-valued weights). The vanishing of $C_{abc}$ on forbidden triples (invariance of the integral and Schur's lemma) is cited and is a structure field, not proved. No closed form is claimed, and no eigenvalue is used.",
    },
  ],
});
