import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-spectral-sunset-selection",
  title: "Selection rule for the typed spectral sunset on Bring's surface",
  lean: { ref: "qou:QOU.Transcendental.Brings.SpectralSunset.spectral_sunset_statement" },
  uses: ["prop:bring-harmonic-types", "prop:bring-reflection-parity"],
  tags: ["brings-surface", "harmonics", "representation-theory", "maass", "two-loop", "selection-rule"],
  proofs: ["prf:bring-spectral-sunset-selection"],
  authorNotes: [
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
