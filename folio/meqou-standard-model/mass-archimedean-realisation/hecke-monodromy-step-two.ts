import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-monodromy-step-two",
  renamedFrom: ["conj:hecke-monodromy-step-two"],
  title: "A flat connection on the complement of the discriminant of the colour cubic with Hecke monodromy",
  lean: {
    ref: "qou:QOU.Mass.RootHalfTurn.hecke_monodromy",
    sorryFree: true,
    validation: "not_checked",
  },
  proofs: ["prf:hecke-monodromy-step-two"],
  computation: {
    engine: "python",
    script: "computations/probes/colour_cubic_branch_monodromy_probe.py",
    witness: "computations/probes/colour-cubic-branch-monodromy.witness.json",
    status: "verified",
  },
  uses: ["prop:kz-flat-every-n"],
  cites: ["kohno1987", "drinfeld1990", "jones1987"],
  tags: [
    "step-2",
    "non-abelian-stokes",
    "hecke-quadratic",
    "monodromy",
    "picard-lefschetz",
    "kz-connection",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Cited proposition to proved proposition: Lean QOU/Transcendental/MassTheory/RootHalfTurn/HeckeMonodromy.lean proves items 1 to 3, for every representation of the symmetric group on three letters in a complete normed algebra and every complex coupling. The braid of the roots is a homomorphism from the fundamental group to B_3 (BraidHom.lean), by uniqueness: one Knizhnik-Zamolodchikov representation of B_3 is faithful (ExistsFaithful.lean, from the comparison with the R-matrix at a transcendental q). That B_3 is the fundamental group of the unordered configurations is used only through the generation of the motions by half turns; axioms propext, Classical.choice, Quot.sound. New proof block prf:hecke-monodromy-step-two (bean qou-kz31). The statement and all numbers are unchanged." },
    { kind: "status", date: "2027-01-02", body: "Conjecture to cited proposition and definition. The Knizhnik–Zamolodchikov connection on three points, pulled back along the roots of the colour cubic, has the monodromy the conjecture asked for, for three strands (Kohno 1987, Theorem 1.2.8 and Remark 1.3.14; Drinfeld 1990). That the aether connection is this one is a choice and moved to def:aether-connection-three-strands. The statement for all strand numbers is dropped: three roots give three strands. The remark that the periods of the family do not supply the deformation moved to that definition as well (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): exactly as an instance of `QOU.Mass.KZPullbackGenerators` is on the other." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (probe `colour_cubic_abelian_twist_holonomy_probe`, 8/8)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Constructing the connection itself, and hence an instance of the class, remains open." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): and from that class the Hecke quadratic is derived rather than assumed." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): That hypothesis now has a name, `QOU.Mass.KZPullbackGenerators`: each substrate generator" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean structure\n\nThe class `QOU.Mass.HeckeMonodromy` is stated for a tower over a commutative ring $R$ with a unit $q$, and carries items 1 and 2 as its four fields (`quad`, `braid`, `far_comm`, and `shadow_at_one`, which says $\\varepsilon(q) = 1$). Derived from it without further hypotheses: `hecke_factor` (the eigenvalue factorisation), `shadow_involution`, `shadow_hecke_at_one`, `shadow_kills_h`, and `shadow_coxeter` (the shadow generators satisfy the Coxeter presentation of $S_n$: involution, braid relation, far commutation, so $\\varepsilon \\circ \\varrho$ is a permutation representation, as the computed $S_3$ requires). If $q - q^{-1}$ is a unit of $R$, the shadow ring is zero (`subsingleton_of_isUnit_h`); the rank-one model over $\\mathbb{Z}[q, q^{-1}]$ with $\\varepsilon$ the evaluation at $q = 1$ satisfies every field with shadow ring $\\mathbb{Z}$ (`HeckeMonodromy.LaurentModel`). The classical shadow itself is proved unconditionally in `QOU.Mass.HeckeQuadraticClassicalShadow` (the swap is an involution satisfying the $q = 1$ quadratic), and the unit-modulus obstruction in `QOU.Mass.KZUnitModulusPrune`. Two facts the probe measured about the discriminant are theorems in `ColourCubicDiscriminant` and its archimedean companion: the sextic is reciprocal, $z^6 D(z^{-1}) = D(z)$, and it is the sum of squares $(4z^3 + 3z^2 + 3z + 4)^2 + 2z^2(z^2 + 1)$, so it has no real root and every branch point is non-real (`no_real_branch_point`)." },
    {
      kind: "status",
      date: "2026-09-06",
      body: "Replaces the dangling `prop:hecke-spectral-sequence` that two Lean docstrings cited. Cheat-sheet §2a (2026-08-25) established that the curvature 2-form of Step 2 is stipulated, not computed; this block states the stipulation as a conjecture whose `q = 1` shadow is derived (Picard--Lefschetz on the colour cubic, probe 11/11, `HeckeQuadraticClassicalShadow.lean`) and whose deformation is the open hypothesis. The Lean class carries four content fields; `hecke_factor`, `shadow_hecke_at_one`, `shadow_kills_h` are derived from it sorry-free.",
    },
  ],
});
