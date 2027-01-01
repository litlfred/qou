import { definition } from "../../schema/builders";

/**
 * The colour fundamental W as an axiom datum: a second fundamental strand,
 * of degree three (assumed). Rank three is a result
 * (prop:fundamental-strand-degree).
 *
 * Owner ruling 2026-11-27 (bean qou-j3w6, option A; supersedes owner
 * decision 4d of 2026-10-10): keep axiom W2 of
 * def:quantum-observable-universe (Λ²V ≅ 1, N = 2) and add a second
 * fundamental W with Λ³W ≅ 1 and no invariant self-pairing.
 *
 * This POSTULATES flavour SU(3); it does not derive it. Every result that
 * consumes this block is a consequence of the extended axioms.
 */
export default definition({
  label: "def:flavoured-quantum-observable-universe",
  title: "Flavoured quantum observable universe",
  defines: ["flavoured-quantum-observable-universe", "colour-fundamental", "colour-vacuum-ring"],
  uses: ["meqou-foundations:def:quantum-observable-universe", "meqou-foundations:def:fundamental-object", "meqou-foundations:prop:fundamental-strand-degree", "meqou-foundations:prop:three-fold-quantum-schur-weyl-channels", "meqou-foundations:conj:fibre-polynomial-growth"],
  cites: ["zhang1998", "greenberg1964", "dubois-violette2007-multilinear", "stephenson-zhang1997", "artin-tate-vandenbergh1991", "gurevich-saponov2012-braided-algebras", "phung-ho-hai2003-homological-determinant", "majid-markl1996-glueing", "gurevich1991"],
  lean: {
    ref: "qou:QOU.TwoStrandUniverse",
  },
  tags: ["eightfold", "flavour", "axiom-datum", "volume-form"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_n3flavour_virtualreeb_bargrade_probe.py",
    witness:
      "computations/eightfold_way/eightfold-n3flavour-virtualreeb-bargrade.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "W now has degree three as part of the datum and 'bigger than V' is a result. Owner card taps 17:36:31Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMJ1zXzKwSJc44UhefBA3nqq), \"Say it in S0\", and 17:57:18Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMJTn1duSLvacc8ce4CmnmhL), \"Yes, use these three\". Lean BiggerStrand carries both the degree and the size as data." },
    { kind: "note", date: "2026-12-29", body: "The same datum over any quantum observable universe, with the general degree theorem applied to it, is ObservableUniverse.SecondStrand and second_strand (lean/CompactQuantumMetrics/UniverseModels.lean)." },
    { kind: "status", date: "2026-12-29", body: "The definition no longer lists clauses for W. W is a second fundamental strand, bigger than V, and Lambda^3 W = empty strand, rank three and non-self-duality follow (prop:fundamental-strand-degree). Owner card tap 2026-12-29 15:30:57Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMXY1z4DBFQtonhyYXoFe3fW), \"Split, 'fundamental strand'\"; owner message 15:39:02Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMPo3xk3jyKVEAqxrsoU85rd), \"go ahead and implement those changes and merge\". New with respect to the old clauses: chirality W3 is now asked of W, and the normalisation c^2 t = 1 is part of W2. The old wording is in fsh-guts/retired-blocks/axioms-before-the-split-2026-12-29. Lean: QOU.TwoStrandUniverse (finite rank, with a model in CompactQuantumMetrics/TwoStrandUniverseWitness.lean), ObservableUniverse.SecondStrand for the full definition; TwoStrandUniverse.toFlavoured gives the data of FlavouredQuantumObservableUniverse." },
    { kind: "status", date: "2026-12-22", body: "Owner card tap 10:49:13Z 2026-12-22, verbatim \"Build the Lean instance\" on \"Build a Lean instance of the flavoured universe, the way V's was built?\" (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgXVDLe2ucxKCVpELnHBT9N8). Lean QOU.FlavouredWitness.flavouredQOU builds every field of FlavouredQuantumObservableUniverse on CartanCat R u with an A2 colour plane added to the weight lattice (standard axioms only); QOU.PreTranscription.T2ColourWeightsNotInLorentzPlane.no_colour_triple shows the Lorentzian plane alone cannot carry W. Clause 4 (colour vacuum ring) is not a Lean field and is not checked for this model in Lean." },
    { kind: "status", date: "2026-12-25", body: "Owner taps 17:27Z and 17:28Z (cards cmsg_01CLiYvjTLE97k3bqmy2GDQMU1JzcSuuLivJDEyR4Zs18q, option \"Add the exception, include it\"; cmsg_01CLiYvjTLE97k3bqmy2GDQMC2t1Ak6pBYsVZunv3yuqhs, option \"Keep Noetherian, add remark\"): clause 4 keeps 'is Noetherian'; a remark records that, given N34, it is equivalent to rank tau(W) = Hecke rank, with the rank-three Hecke symmetry on a rank-four module (checked by exact symbolic computation) showing it is a real premise. Golod-Shafarevich inequality in Lean: MathlibExt/GolodShafarevich.lean (field binder, base-ring exception)." },
    { kind: "status", date: "2026-12-25", body: "Owner tap 16:12Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM3vdpWuWSmbvNVcBJtdEaHJ, option \"Swap Koszul for Hecke route\"): clause 4 now asks only that the colour vacuum ring be Noetherian. Rank two is excluded by the colour chirality of N34 (Hecke symmetry, Hecke rank three from the volume form, Koszul Gorenstein of global dimension three by Gurevich-Saponov and Phung Ho Hai). Lean: cubicHilbert_of_heckeKoszul3, epsqW_isNoetherianRing (QOU/BraidsAndKnots/ColourRingNoetherian.lean)." },
    { kind: "status", date: "2026-12-18", body: "Owner 20:29Z (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMPnfDWtLRhZr9nCJZuhVyE8, \"all\", on card \"Extend 3(b) to every fundamental generator, deriving W not self-dual?\"): clause 3 is now generator observability (the quadratic case of condition 3(b) for W); non-self-duality is derived at rank three over every non-zero commutative ring (Lean CupAlgebra.not_isNoetherianRing_of_three_le and its op form, MathlibExt/CupAlgebraNotNoetherianAll.lean, PR 15586). The Lean structure QOU.FlavouredQuantumObservableUniverse still carries the field flavour_not_selfDual; replacing it by the observability field is follow-up work. Audit docs/audits/2026-12-18-generator-observability-n34.md." },
    { kind: "status", date: "2026-12-18", body: "Owner taps 19:33Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMDidyw9tdwpeqr7zh3yMvrw, option \"Colour ring Noetherian + Koszul\") and 19:38Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMSpFkHXJ95PtnmMnDK7xAyK, option \"Extend 3(b), retire rank clause\"): clause 4 added; rank W = 3 derived (Lean QOU.BraidsAndKnots.ColourVacuumRingGrowth); N34 keeps the volume form, non-self-duality and the braiding datum." },
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Under the classical count Λ³W ≅ 𝟙 is consistent only with n = 3 and Λ²V ≅ 𝟙 only with dim V = 2; the rank of V is carried by named choice N46 (conj:fibre-polynomial-growth), that of W by the datum N34. Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix R12." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: Since the 2026-12-05 owner ruling > $W$ is read; (owner ruling 2026-12-05: keep shared, do not split)" },
    {
      kind: "refined-framing",
      date: "2026-12-05",
      body:
        "Owner ruling 2026-12-05 (card option B): W is the colour fundamental; " +
        "flavour is derived from the strand labels (u, d = weights of V; s = the " +
        "generation-two down strand) and flavour SU(3) is approximate. The defined " +
        "term is now 'colour fundamental' (owner card 2026-12-05, option C: reader-facing term only); " +
        "the Lean identifiers (flavourObj, ...) keep their names until the eightfold results are re-based on the derived triple. " +
        "Record: docs/audits/2026-12-05-colour-vs-flavour-w.md.",
    },
    {
      kind: "status",
      date: "2026-11-27",
      body:
        "Owner ruling 2026-11-27 (qou-j3w6 option A). Axiom datum, not a " +
        "derivation: flavour SU(3) is postulated through W.",
    },
  ],
});
