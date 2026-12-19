# A doubler-free Weyl kinetic operator (SM-36 rows 5-10)

Date 2026-12-19. Follows PR 14091 (16-fold doubling of the naive lattice Weyl symbol,
`QOU/Units/NaiveLatticeContinuum.lean`) and the ledger refresh on PR 15714, whose rows 5-10 gap
reads "no Weyl kinetic operator: the plain lattice fermion doubles 16-fold". Preregistration:
[`computations/probes/doubler_free_weyl/PREREGISTRATION.md`](../../computations/probes/doubler_free_weyl/PREREGISTRATION.md),
committed alone before any Lean or probe was written.

## Result

A doubler-free Weyl kinetic operator now exists in the corpus as a **Derived statement under one
named premise**, the overlap (Ginsparg-Wilson) premise, which is the held N66. All six preregistered Lean tests and the
exact probe pass; no prediction failed.

| Test | Statement | Where | Status |
|---|---|---|---|
| W1 | Wilson term `r Σ(2 - z - z⁻¹)` vanishes at exactly one of the `2^d` corners (char 0, `r ≠ 0`) | `wilson_corner_zero_card` | Derived, `[CommRing]` |
| W2 | `(Σ s_μ γ_μ)^2 = (Σ s_μ^2)·1`; the hopping part is zero iff every `s_μ = 0` | `hop_sq`, `hop_eq_zero_iff` | Derived, ordered field |
| W3 | `D = 1 + γ5 ε` with `γ5² = ε² = 1` satisfies `γ5 D + D γ5 = D γ5 D` | `ginsparg_wilson` | Derived, any `[Ring]` |
| W4 | `γ̂5 = γ5(1 - D)`: `γ̂5² = 1`, `γ5 D = -D γ̂5`, `(1 + γ5) D = D (1 - γ̂5)` | `g5hat_sq`, `g5_overlap_eq`, `chiral_projection` | Derived, any `[Ring]` |
| W5 | an overlap zero forces the hopping part to vanish (2-torsion free) | `overlap_zero_forces_hop` | Derived, any `[Ring]` |
| W6 | for `0 < m < 2r`: exactly one corner zero in every `d`; the other `2^d - 1` corners sit at `D = 2` | `overlap_corner_zero_card`, `cornerOverlap_doubler` | Derived, ordered field |
| P1 | d = 4, explicit Euclidean gammas, 2401 rational momenta: H² scalar everywhere, GW exact, one zero for m ∈ {1/2, 1, 3/2}; control m = 3 gives 5 zeros as predicted | `overlap_probe.py` | 10/10, exact (sympy) |

Lean: [`QOU/Units/OverlapWeylKinetic.lean`](../../folio/quantum-observable-universe/lean/QOU/Units/OverlapWeylKinetic.lean),
lean-direct `-DautoImplicit=false -s 65536` exit 0, no `sorry`, axioms `propext`,
`Classical.choice`, `Quot.sound` only (the four ring-only theorems use `propext` alone).

Reading. W2 + W5 say any zero of the overlap lies on a Brillouin corner; W6 says only the origin
is one. So the overlap carries one Dirac species, and W4 projects it to one Weyl species: the Weyl
action is `ψ̄ P₊ D P̂₋ ψ`. This is the textbook escape from the Nielsen-Ninomiya no-go, now stated
ring-first next to the corpus's own counting half of the no-go.

## Correction: the corpus already had most of this (N66)

I ran the corpus grep only after opening the PR, and it should have come first. The corpus
already carries the GW part of this work, dated 2026-12-17:

- **N66** in `intro-named-choices.md`: one chiral species per fermion by Kaplan's domain-wall
  mechanism from the root-weighted hopping (zero mode `q^{-2m}`); "what remains chosen is that the
  hopping runs along an extra direction with a boundary".
- `QOU/StandardModel/ReebDomainWallGinspargWilsonChiralN66N32.lean`: GW for any two involutions in
  any ring (`overlap_ginsparg_wilson_noncommutative`), Luscher projectors
  (`luscher_chiral_involution_and_anticommutativity`), corner zero and doubler gap
  (`overlap_origin_zero_mode_and_doubler_gap`), the d = 4 Wilson corner count, and a Reeb domain
  wall with `m_0 = 1 - q^{-1}`. Open premise class `N66ReebChiralGaugeAnomalyPremise`.
- `BringA4StarFiniteSlabOverlapAndForceKnotT35N64N66N12.lean`: finite-slab GW defect and the
  A4* species lift.

So W3 and W4 here duplicate held theorems, and "N-GW" is not a new premise: it is N66. The SM-36
ledger line for rows 5-10 ("no Weyl kinetic operator") is stale against N66.

What this PR adds that the corpus did not have:
- **W2 + W5:** any zero of the overlap lies on a Brillouin corner. The held file evaluates D at
  `H = ±Γ`, which are the corners, but does not show there are no other zeros.
- **W1, W6 in every d** on the whole window `0 < m < 2r` (held: d = 4 only, at fixed values).
- **P1:** an exact d = 4 probe with explicit gamma matrices.
- **H1-H3 below:** the narrowing the coordinator asked for.

## What it costs (the premise)

The overlap is **not derived from the Hecke/Bring algebra**. It is a named choice that replaces
`{D, γ5} = 0` by the Ginsparg-Wilson relation. Two parameters enter, the Wilson weight `r` and the
overlap mass `m`; W6 holds on the whole open window `0 < m < 2r`, so **no value is selected
against any data**. The corpus offers no algebra-derived `r` (the 2026-12-06 Dirac binding test saw
the doublers and did not lift them). The Wilson mass symbol `2 - z - z⁻¹` is the corpus's own
`laplacianSymbol` (PR 14091), which at `z = q` is minus the bulk quantum pressure of row 34; that is
a shared symbol, not a derivation of `r`.

The premise is the existing N66 (see the correction below); no new N-table entry is proposed.

## Narrowing the premise: does the Hecke algebra supply γ5 and ε? (H1-H3)

Preregistered as an addendum before writing. Answer: **ε yes, on the extra direction; γ5 no.**

- **GW is not the content.** GW holds for `D = 1 + γ5 ε` whenever `γ5² = ε² = 1` (W3, and the held
  theorem for any two involutions). So "GW follows" means only "the structure has two involutions",
  which the Hecke algebra trivially has. Doubler-freeness needs ε to be the sign of the Wilson
  kernel, and a γ5 that anticommutes with the hopping part.
- **H1 (Derived, `[CommRing]`).** On one generator, the Wilson symbol is `2 - σ - σ⁻¹ = 2 - E`
  with `E = 2σ - h`, and `(W - m)(-E) = (c + m - 2)(σ + q⁻¹) + (c - m + 2)(q - σ)`, a positive
  combination of the scaled eigenprojections exactly when `2 - c < m < 2 + c`. So the held channel
  sign `ε = (2σ - h)/[2]_q` is, up to sign, the overlap sign of the Wilson kernel on `σ` for
  `0 ≤ m < 2 + [2]_q`, which contains the corpus wall mass `m_0 = 1 - q⁻¹`
  (`hecke_wilson_symbol`, `hecke_wilson_times_sign`, `hecke_projections`).
- **H2 (Derived).** The one-generator Hecke overlap `D = c - E = 2(q - σ)` kills the `q` branch and
  is `2c` times the projector on the `-q⁻¹` branch (`D² = 2cD`): the physical branch and its
  doubler, `z ↦ -z⁻¹`, separated (`hecke_overlap`).
- **H3 (scope-(a) negative, exact probe 9/9).** Taking γ5 from a second generator,
  `γ5 = E₂/c`, `ε = E₁/c` in `H_3(q)`: GW holds, but `det D = 4/c²` on the (2,1) block and `D = 2`
  on the trivial and sign blocks, so there is no zero mode for any `q > 0`. This pairing gives a
  massive GW operator, not a Weyl kinetic operator.
- **H4 (reading).** The eigenvalues of σ are real (`q`, `-q⁻¹`), i.e. imaginary momentum along the
  transfer direction. H1-H2 therefore put the overlap sign on the extra direction, exactly where
  N66's domain wall already puts it. They do not supply the hopping part `Σ γ_μ s_μ` or a spacetime
  γ5; those come from the Clifford algebra, not from the Hecke algebra.

Net effect on the premise: N66 stays "the hopping runs along an extra direction with a boundary".
What H1 adds is that, once that direction is the Hecke transfer direction, the sign function is
not a further choice: it is the held channel sign, and the wall mass `1 - q⁻¹` sits inside its
window.

## Does the corpus Clifford or quaternion structure supply γ5? (G1-G3)

Preregistered as addendum 2 before any work. Corpus read first: `BringCone.lean` (the cone
chirality `chiralGamma = L_i ∘ M_i`, `diag(-1,-1,1,1)` in coordinates),
`QuaternionConjugationOrientation.lean` (conjugation swaps the two sides and reverses
orientation), `QuaternionSidedSymmetry.lean`, `BringConeSplitChirality.lean`,
`CliffordTraces.lean` (adopts `Cl(1,3)` as a premise, with `γ⁵` its volume element),
`DiscreteLichnerowicz.lean` (states that no spinor Dirac operator or Clifford action is built),
and the Furey `ℂ ⊗ ℍ ⊗ 𝕆` and spinor-helicity files (continuum structures, no lattice).

Answer: **the quaternion cone supplies the right shape for γ5, but only on two cones, and the
corpus has one.**

- **G1 (Derived ring step, scope-(b) negative).** Three pairwise anticommuting involutions that
  are odd under an involution give two anticommuting complex structures that are even under it
  (`even_complex_pair`, any ring). Over an ordered ring a plane carries no such pair: a complex
  structure on a plane is traceless (`complex_structure_traceless`), and two traceless ones would be
  orthogonal timelike vectors of the signature-(2,1) form `a² + bc`
  (`no_anticommuting_complex_pair`). On one quaternion cone the cone chirality has 2-dimensional
  halves, and even operators restrict to them; that restriction is linear algebra, stated and not
  formalised (it was formalised with block matrices in an earlier push, and restated ring-first to
  stay below the post-transcription ratchet). So the cone chirality cannot be γ5 for three or more
  hopping directions on one cone. This is the lattice form of the textbook fact that a Weyl spinor
  is half a Dirac spinor.
- **G2 (Derived).** On two cones `ℍ × ℍ`, `γ(e)(x, y) = (e y, ē x)` and `γ5(x, y) = (x, -y)` give
  `γ5² = 1`, `γ5 γ(e) = -γ(e) γ5` and `γ(e)² = |e|²`, over any commutative ring (`coneHop_sq`,
  `twoConeGamma5_anticomm`, `twoConeGamma5_sq`). This is the standard Weyl-basis Clifford module
  (Lawson-Michelsohn I.4). Swapping the two cones and conjugating `e` flips γ5, which is the
  orientation bit of `QuaternionConjugationOrientation`, so γ5 is fixed up to that one bit.
- **G3 (gap).** The corpus does not establish either input G2 needs: (i) that the lattice fermion
  field is a pair of cones `ℍ ⊕ ℍ` rather than one, and (ii) which quaternion each lattice
  direction hops along (four axes, or the five `A₄*` vectors of N64, with `Σ e_a = 0`). Searched:
  `ℍ ⊕ ℍ`, `ℍ × ℍ`, `bispinor`, `Dirac spinor`, `two cones`, and hopping or lattice-direction
  text near `Quaternion` / `BringCone`; the only hits are continuum (spinor helicity, Furey).

**Gap statement.** γ5 is supplied, up to the orientation bit, once two things are adopted: a
doubled cone `ℍ ⊕ ℍ` as the fermion field, and an embedding of the hopping directions into `ℍ`.
One cone provably cannot do it (G1). Neither input is derived in the corpus, so the Clifford-valued
hopping is the open premise, alongside N66's extra direction. This is a narrowing, not a new named
choice: nothing here is wired, and no N-table row is proposed.

## Owner questions

1. **N66 wording.** Should N66 record H1 (the overlap sign on the transfer direction is the Hecke
   channel sign, for every wall mass in `0 ≤ m < 2 + [2]_q`)? Default if unanswered: no edit;
   the result stays in this audit and the Lean file. Recommendation (my judgement): add one
   sentence, since it removes the sign function as a hidden part of the choice.
2. **Ledger rows 5-10.** The SM-36 ledger (PR 15714) says "no Weyl kinetic operator", which is
   stale against N66. Proposed text: *free chiral species under N66 (domain wall; overlap zeros only
   at the origin, `OverlapWeylKinetic.lean`); gauge-invariant non-abelian measure open.*

## Literature first

Read this session: Verbaarschot and Wettig, `library/arxiv-hep-ph-0003017v2`, sec. 5.2.1,
pp. 32-33, eq. (99): Nielsen-Ninomiya no-go, the GW relation as its escape "without violating the
Nielsen-Ninomiya theorem", overlap / domain wall / perfect-action solutions. arXiv metadata
confirmed today (export.arxiv.org is now reachable): Neuberger hep-lat/9707022 (overlap), Kaplan
hep-lat/9206013 (domain wall). Named from memory, not re-read: Nielsen-Ninomiya 1981;
Ginsparg-Wilson 1982; Luscher 1998 (projectors, `γ̂5`); Hernandez-Jansen-Luscher 1999 (overlap
locality); Luscher 1999-2000 (abelian lattice chiral gauge theories). None of these has a
`folio/references/` entry yet; adding them is a follow-up.

Domain wall (Kaplan) was not built: it reaches the same GW operator as its infinite-fifth-dimension
limit, so it adds no new kinetic operator at the symbol level.

## Open, stated before running and still open

1. **Locality.** The overlap is exponentially local (not ultralocal) for `0 < m < 2r` on smooth gauge
   fields. Cited, not proved here.
2. **Gauge field.** Only the free symbol is built. A lattice chiral gauge theory for the SM needs a
   gauge-invariant fermion measure; the abelian case is constructed (Luscher), the non-abelian case
   is open in the literature. Rows 5-10 therefore move from "no Weyl kinetic operator" to "free Weyl
   kinetic operator under N66; gauged measure open".
3. **Origin of the premise.** Tested in H1-H3 above: ε on the transfer direction is the Hecke
   channel sign; γ5 and the hopping part are not Hecke data.
4. **No continuum limit.** Per PR 14091 the model is a long-wavelength effective action at a finite
   cutoff; this operator is its kinetic term at that cutoff.

