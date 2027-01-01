import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-observable-universe",
  defines: ["quantum-observable-universe", "nontrivial-quantum-observable-universe", "rank-two-qou"],
  title: "Quantum Observable Universe",
  tags: ["quantum", "observable", "category-theory"],
  lean: { ref: "qou:QOU.Core.FunctorialModels.NoetherUniverse",
    validation: "not_checked",
  },
  // def:rigid-monoidal-category + def:snake-identity added 2026-08-14:
  // rigidity moved down from def:quantum-universe (which is now braided
  // only) and is condition 1 here, so this block now depends directly on
  // the rigid structure and on the snake identities it cites.
  uses: [
    "def:quantum-universe", "def:quantum-universe-model",
    "def:rigid-monoidal-category",
    "def:snake-identity",
    "def:fundamental-object",
    "def:strand-degree",
    "def:tannaka-dual",
    "prop:haar-integral-facts",
    "unital-groebner-bases:def:admissible-system",
  ],
  examples: ["rem:qou-axioms-notes", "ex:qou-su2", "ex:c-quantum-observable-universe", "ex:c-quantum-universe", "rem:yekutieli-stokes"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Option B decoupling: a bare quantum observable universe is defined purely by the category-wide observability axioms W0 (antiparticles / ribbon duals) and W1 (detectability / faithful invariant integral), while adjoining a fundamental strand of degree k >= 2 defines a non-trivial quantum observable universe and k = 2 defines a rank-two quantum observable universe. Existing Lean structures (QOU.Core.CategoricalFoundations.QuantumObservableUniverse, QOU.Core.FunctorialModels.NoetherUniverse, and CompactQuantumMetrics.ObservableUniverse) formalize the rank-two case and remain unchanged." },
    { kind: "status", date: "2026-12-29", body: "N1 moved to def:fundamental-object. Owner card taps 18:17:00Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMNgb7sbJDyQbGuMwLrh2Q4G), \"Each fundamental strand\", and 18:18:45Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMN3suK9awZUJSE8y9xpKCSz), \"Keep it\". Former N1, verbatim: \"The reduced adjoint Ad(A_R) in ker(eps) is not zero and has no non-zero invariant state.\" Lean: MathlibExt/HiddenCharge.lean has the condition (NoHiddenCharge), its form on endomorphisms (noHiddenCharge_iff) and the scalar case (noHiddenCharge_of_scalars). The structure QOUModel still has the former fields adjointObj, adjointIncl and adjoint_vanishing, but the structure of this definition is now NoetherUniverse (CompactQuantumMetrics/NoetherUniverse.lean), whose strand has N0, N1 and N2 as fields." },
    { kind: "status", date: "2026-12-29", body: "Split of the axioms. The conditions on one strand, N0, W2 and W3, moved to def:fundamental-object (fundamental strand); this definition asks for a fundamental strand of degree two. Owner card taps 2026-12-29: 15:22:01Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMRDU7JHBL2SQ3pTk4DMEAen), \"Yes, add it\", on \"Add 'Ad(A) is not zero' to axiom N1 on the page?\"; 15:30:57Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMXY1z4DBFQtonhyYXoFe3fW), \"Split, 'fundamental strand'\"; 15:41:15Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM4zvszpzhpXXcubju7Q87qc), \"Yes, V has degree 2\"; message 15:39:02Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMPo3xk3jyKVEAqxrsoU85rd), \"go ahead and implement those changes and merge\". Degree two does not follow from the other axioms (rem:fundamental-strand-degree-scope). N0 now speaks of all vacuum rings of V; over a Noetherian R this asks nothing new, since the rank is two. Lean: ObservableUniverse (CompactQuantumMetrics/UniverseModels.lean) carries the fields fundamental, strand and strand_degree; the instance is in OqSU2StrandUniverse.lean." },
    { kind: "status", date: "2026-12-29", body: "W0 and W1 take over two conditions of def:quantum-universe. Owner card tap 2026-12-29 13:28:18Z, \"Move it into W1 Detectability\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMSptaEsovHymaVdv6NKc7gY), and owner message 13:31:15Z, \"Ok with 3.\" (cmsg_01CLiYvjTLE97k3bqmy2GDQM9gkcAMZGbTmWzJGYd3vjLx), on the coordinator option \"Move it to QOU beside W0, in the antiparticle form. QU\\'s time axiom is then only the pair rule.\" W1 read: \"If $\\int_{A_R} ab = 0$ for every $b$, then $a = 0$.\" The integral need not be normalisable any more, so W1 is weaker by that condition and the definition gains the time clause of W0 from the quantum universe. Lean: ObservableUniverse (CompactQuantumMetrics/UniverseModels.lean), with instance OqSU2.Transmutation.observableUniverse. QOUModel is the version with a chosen frame and a normalised integral." },
    { kind: "status", date: "2026-12-29", body: "Axioms split into the Noether axioms N0 and N1 and the Wigner axioms W0 to W3 (owner, 2026-12-29: \"I want the QOU observerbailiy axioms to be subtitled (Wigner) and labeled like W0, W1, W2....\"; \"plit the axioms is Wigner and Noethers axioms... W3 -> N0 = Noether's Vaccum axiom\"; card tap 09:17:48Z, option \"Adopt the whole list\"; \"put Noether before Wigner.   Any more apporiate for Neother?\"; card tap 09:49:22Z, option \"Move it to Noether as N1\"). Old number to new label: 1 = W0, 2 = W1, 3(a) = N1, 3(b) = N0, 5 = W2 (antisymmetric volume form) and W3 (two-strand chirality). Old axiom 4, \"(Measurability) The categorical Chern classes of the transcribed adjoint object vanish: c_1(Ad(A_R)) = 0 and c_2(Ad(A_R)) = 0\", is no longer an axiom: it is a condition on a bundle realisation, stated in lem:qou-exists-axiom-3, so the definition is weaker by exactly that clause. The Lean structure QOUModel never carried it. Earlier notes below, and most Lean comments, use the old numbers." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap 2026-12-26 10:11:41Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBJkDwNkWhdA2yowudjXoyA), verbatim option \"Hypercharge is a fibre derivation\". Preservation of ε by monoidal gauge automorphisms (former condition 5, now on def:fundamental-object) holds by naturality rather than as an extra requirement (salvaged from PR #19753)." },
    { kind: "status", date: "2026-12-28", body: "Condition 1 (owner card 2026-12-28 01:07Z, \"Limit rigidity to finite objects\"; bean qou-z3rb): it read \"Every object W has left and right duals\". With that wording no model over a nonzero ring has the fibre O_q(SU(2)) for its Hopf–Haar object (prop:objects-with-duals). lean.ref moved from QOU.QuantumObservableUniverse, whose Hopf object has a global coevaluation and so always finite rank, to QOU.Core.FunctorialModels.QOUModel, which states the condition as here and now also carries condition 3(b). Results in Lean about QOU.QuantumObservableUniverse are about the universes of finite rank." },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Condition 3(b) added on the owner's instruction (thread 'Find what is tractable in the N table', 2026-12-18 18:47Z, verbatim: \"Add that as the axiom. that is PERFECT!! the vacuum ring R⟨τ(V)⟩/(τ(coev)) is Noetherian.\"; 18:48Z: \"thats an observaibility axiom\"). It retires named choice N46 as derived. Lean: QOU.BraidsAndKnots.VacuumRingCupHilbert (finite GK dimension iff n = 2, given the Koszul Hilbert identity as a named hypothesis); Noetherian iff n = 2 is cited (Zhang 1998; Walton–Wang 2016), not formalised. ",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card 2026-12-18 19:15Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVgt5SYUNVkcCMy5xD3RusK, option 'Vacuum algebra Vac(V)'): T(V)/(η) is called the vacuum algebra, since 'vacuum ring' already names End(𝟙). The Lean structure QuantumObservableUniverse now carries condition 3(b) as the fields coform, coform_snake_left, coform_snake_right and vacuumNoetherian (MathlibExt.VacuumAlgebra); both witnesses (ℤ/2 and q-faithful) satisfy it over a Noetherian R, where the transcribed vacuum algebra is R[x, y].",
    },
    {
      kind: "note",
      date: "2026-12-13",
      body:
        "Condition 6 moved off this definition the same day (owner card \"QU site, QU-model axioms\"; owner 19:03Z \"pullback as far as you can on each.  lean prove all\"): the causal vacuum presheaf is axiom (4) of def:quantum-universe and chirality descent is condition (3) on its models; this definition inherits both. Lean: QOU/PreTranscription/T0ChiralityPullback.lean. PR 14117.",
    },
    {
      kind: "note",
      date: "2026-12-13",
      body:
        "Condition 6 (causal chirality descent) added on the owner's instruction 2026-12-13 18:54Z, verbatim: \"do small QOU axiom change...  presheaf and roots on overlap\". Lean: (R) is the structure `QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf`, (G) the class `VacuumPresheaf.ChiralityDescent`; the torsor facts are `partner_ne`, `eq_or_partner`, `partner_res`. The core structure `QuantumObservableUniverse` carries no prefix lattice, so condition 6 is stated over a chosen vacuum presheaf and is not yet a field of that structure. PR 14117.",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body:
        "Lean names moved out of the prose (voice drain, epic `qou-d4kh`): the two table rows are `exteriorSquareDim_ne_zero_iff` and `exteriorSquareDim_eq_one_iff`.",
    },
    { kind: "note", date: "2026-10-11", body: "Relocated from the block prose by the paper-voice commentary audit: earlier statements of this definition wrote ε as a non-degenerate epimorphism; the two dimension rows are proved in `lean/QOU/BraidsAndKnots/VolumeConstraintForcesFibreTwo.lean`." },
    {
      kind: "refined-framing",
      date: "2026-08-22",
      body:
        "Condition 5 now reads as an isomorphism rather than a bare " +
        "'non-degenerate epimorphism'. This is bean qou-n1dj item 2, an " +
        "editorial choice Lean could not settle: the two readings are not " +
        "equivalent, and only the iso forces the fibre dimension N = 2 that " +
        "the D-forcing chain consumes (epi gives only N >= 2, which admits " +
        "the colour fibre N = 3). It is the reading under which condition 5 " +
        "does its stated job, because det(g) is the action on the TOP " +
        "exterior power and Lambda^2 is top exactly when N = 2. Both rows of " +
        "the table are proved in VolumeConstraintForcesFibreTwo.lean.",
    },
    {
      kind: "status",
      date: "2026-08-22",
      body:
        "The formalised condition 5 was vacuous and is no longer (bean " +
        "qou-n1dj item 3). It was two free fields, `exteriorSquare : C` and " +
        "`volumeForm : exteriorSquare -> 1`, with nothing tying " +
        "`exteriorSquare` to Lambda^2(fundamentalObj); since QuantumUniverse " +
        "supplies Preadditive C, `volumeForm := 0` inhabited it for ANY " +
        "exteriorSquare. Now: `exteriorSquareProj : V (x) V -> exteriorSquare` " +
        "with `exteriorSquare_epi`, plus `volumeIso : exteriorSquare = 1`. " +
        "`iso_unit_hom_ne_zero` proves a zero volume form forces End(1_C) " +
        "trivial, hence (via unitEndEquiv) the base ring trivial. " +
        "Deliberately NO braiding-eigenvalue condition on the projection: on " +
        "the q-exterior square the braiding acts by -q^{-1}, not -1, so " +
        "demanding antisymmetry would silently impose q = 1.",
    },
    {
      kind: "caveat",
      date: "2026-08-22",
      body:
        "What this does NOT do. It does not bridge the categorical statement " +
        "to the numeric one: getting from `volumeIso` to " +
        "`exteriorSquareDim N = 1` needs the fibre functor to be monoidal and " +
        "to send exteriorSquare to Lambda^2(tau V), and neither is available " +
        "in QuantumUniverse today, so markovWeights_eq_jones_of_volume_" +
        "constraint still takes `hvol` as a hypothesis on a natural number. " +
        "It also raises the bar for ever exhibiting a QOU, and this tree has " +
        "no instance of QuantumObservableUniverse anywhere — see " +
        "WitnessObstruction.lean, which rules out module categories. " +
        "Downstream, RankOneGaugeData's `volume_nondeg` becomes derivable, " +
        "so that structure now adds nothing to QuantumObservableUniverse.",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/quantum-observable-universe-0.svg", blockIndex: 0, hash: "45d30c460827" },
  ],

});
