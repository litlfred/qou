import { proposition } from "../../schema/builders";

/**
 * JSJ additivity of nucleon braids.
 *
 * On its domain, the pure isotopes (N = 0 or Z = 0), the atom word is a
 * chain of A = Z + N Borromean blocks joined by single crossings; its
 * exterior JSJ-splits into A Borromean exteriors plus Seifert-fibred
 * composing spaces, glued along swallow-follow tori, and the volume class
 * is Vol = Z·Vol_p + N·Vol_n with Vol_p = Vol_n = Vol(𝓑₃) = 8[i] in the
 * Bloch group. Mixed isotopes have no atom word (the p–n connector is a
 * Hecke element, not a braid).
 *
 * Conditional proposition: proved from three cited theorems of 3-manifold
 * topology (Birman; Thurston, Gromov, Soma).
 *
 * Lean: lean/QOU/BraidsAndKnots/LinearJSJVolume.lean (namespace
 * QOU.BraidsKnots, re-encoded 2026-12-11). `JSJ_volume_additivity` is a
 * THEOREM, proved by induction (`vol_chainWord`) from the cited hypothesis
 * structure `JSJVolumeClass` (unknot = 0; Borromean = 8[i]
 * [thurston1978]; connected sum with 𝓑₃ through one crossing + JSJ
 * additivity [birman1974; thurston1978; gromov1982; soma1981]). Also
 * `atomWord_mixed`, the increments, `atomic_volume_additive`,
 * `borromeanClass_mem_blochGroup`, `regVolume_atom`.
 */
export default proposition({
  label: "prop:jsj-decomposition-linearity",
  renamedFrom: ["conj:jsj-decomposition-linearity"],
  title: "JSJ additivity of nucleon braids",
  // The ref carries the MODULE path `QOU/BraidsKnots/LinearJSJVolume.lean`
  // plus the declaration name, which is how `lean.ref` resolves (§0a
  // candidate 2). The bare `QOU.BraidsKnots.JSJ_volume_additivity` did not
  // resolve: there is no `QOU/BraidsKnots.lean` and no
  // `QOU/BraidsKnots/JSJ_volume_additivity.lean`.
  //
  // Target: the theorem `JSJ_volume_additivity` in
  // `lean/QOU/BraidsAndKnots/LinearJSJVolume.lean` (namespace
  // QOU.BraidsKnots): on every isotope whose atom word exists (pure
  // isotopes), `vol w = Z • 8[i] + N • 8[i]`, proved from the cited
  // structure `JSJVolumeClass` (no axiom since the 2026-12-11 re-encoding).
  lean: { ref: "qou:QOU.BraidsKnots.JSJ_volume_additivity" },
  uses: [
    "def:atom-knot",
    "prop:thurston-volume-additivity",
  ],
  cites: ["thurston1978", "gromov1982", "soma1981", "birman1974"],
  proofs: ["prf:jsj-decomposition-linearity"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Kind changed conjecture -> proposition, conditional on cited topology (owner card 2026-12-11, \"Apply all\"): the Lean theorem `JSJ_volume_additivity` proves the law from the cited structure `JSJVolumeClass` (unknot = 0; Borromean = 8[i] [thurston1978]; connected sum with 𝓑₃ through one crossing + JSJ additivity [birman1974; thurston1978; gromov1982; soma1981]). Domain: pure isotopes (`atomWord_mixed`)." },
    {
      kind: "note",
      date: "2026-08-08",
      body: `**Base ring (§7c).** \`Vol\` is read as a class in the Bloch group; the regulator to \`ℝ\` is applied only when real volumes are compared.`,
    },
  ],
  tags: [
    "jsj-decomposition",
    "hyperbolic-volume",
    "atomic-knot",
    "volume-additivity",
    "conditional",
  ],
});
