# The q of the nuclear bond is q-isospin; the symmetry term's slope is still not derived (2026-12-29)

Target 1 of the accuracy map of 2026-12-29 (`/mnt/project-files/accuracy-map-2026-12-29/accuracy-map.md`): derive the
isospin symmetry term. Builds on `prop:sm-isospin-from-colour` and `prop:sm-isospin-from-strands` (PR 21588, merged
2026-12-29) and on the term-completeness audit `2026-12-29-term-completeness-by-sector.md`. Nothing is wired, no value
is scored, no parameter is chosen, no measured value enters a proof.

## Result

1. **The obstruction `[2]² = 4` is an obstruction for ordinary isospin only.** Both bonds of a row of three, in the
   coordinates of `IsospinFromColour` (`bond q q⁻¹`: `q` on `pn`, `q⁻¹` on `np`, `−1` between them), commute with the
   q-coproduct raising `E⊗K⊗K + 1⊗E⊗K + 1⊗1⊗E` and lowering `F⊗1⊗1 + K⁻¹⊗F⊗1 + K⁻¹⊗K⁻¹⊗F` for every nonzero `q`. At
   `q = 1` the q-raising is ordinary raising. So the `q` of the bond is the `q` of q-isospin; it is not left
   unexplained. Lean: `QOU/Nuclear/RowQIsospinCasimir.lean` (`bondLeft_commutes_raise`, `bondRight_commutes_raise`, the
   two `_lower` twins, `raise3_one`).
2. **This was already on main for every number of strands.** `QOU/Nuclear/HeckeCommutesCoproductEveryN.lean`
   (bean `qou-i9et`, hypothesis (H1) of `conj:strong-charge-symmetric`) proves that the Jimbo `Ř` on any two
   neighbouring strands of `V^{⊗n}` commutes with `Δ⁽ⁿ⁾(E, F, K, K⁻¹)`. The new file only states the case of three in
   the coordinates of `IsospinFromColour`, so that the two pages can be compared entry by entry.
3. **New: the q-Casimir of a row of three, written in the two bonds `e₁, e₂`:**

       (q − q⁻¹)² FE + qK + q⁻¹K⁻¹ = q⁴ + q⁻⁴ − (q − q⁻¹)² [2] (e₁ + e₂) + (q − q⁻¹)² (e₁e₂ + e₂e₁).

   Lean `casimir_in_bonds`. So the operator whose eigenvalue is the isospin Casimir is a sum over neighbouring pairs
   **plus a three-body term** `e₁e₂ + e₂e₁`. The scalars `q^{2T+1} + q^{−2T−1}` are `q⁴ + q⁻⁴` on `T = 3/2` (where
   `e₁ = e₂ = 0`) and `q² + q⁻²` on `T = 1/2`; with the constant `q + q⁻¹` removed this is `(q − q⁻¹)²[T][T+1]`
   (`prop:q-casimir-eigenvalue`). For every `n` the Casimir is the sum of the Jucys–Murphy elements
   (`prop:jucys-murphy-sum-is-casimir`); the three-strand identity says how that sum reads in neighbouring bonds.
4. **Consistent with the `q ≠ 1` statements of PR 21588.** "The bond commutes with isospin only at `q = 1`" is true of
   ordinary isospin and stays true. Under q-isospin there is no breaking: the strong bond is exactly invariant, and
   charge symmetry `pp = nn = np(T=1)` is forced (`2026-12-03-edge-isospin-channels.md`, Schur). The difference from
   classical isospin is only in the Casimir values, `[T][T+1]` against `T(T+1)`.
5. **The slope is not derived, and this note does not derive it.** If the strong isospin energy were proportional to the
   q-Casimir at `q₀`, its shape would be `[T][T+1]`. That was scored on 2026-12-05 (`2026-12-05-q-deformation-audit-of-binding-coefficients.md`,
   trial TA2): fixed-Z curvature −0.607 / −0.779 / −3.586 against AME −0.623 / −0.299 / −0.164 in the bands
   A 17–56 / 57–150 / 151–300. It matches the light band and is 22 times too large at heavy A, because `[T]_q` grows like
   `q^T`. Not re-run here. The coefficient was recorded as not derived on 2026-12-24
   (`2026-12-24-symmetry-term-assumptions.md`): it depends on which nucleons share a bond, and no operator fixes that
   rule. Item 3 does not supply it either: the chain sum `Σ eᵢ` commutes with q-isospin but is not central, so its value
   is not a function of `T` alone (the Pasquier–Saleur chain; see `2026-12-03` isobar ground-state chain, PR 11063).

## What a derivation of the slope still needs

- An energy readout that is a function of the q-Casimir (or of the Jucys–Murphy elements) on the nucleus, not of `Σ eᵢ`
  over a chosen graph. The three-strand identity shows the Casimir is not a pair sum, so a readout that uses only pair
  bonds cannot be the Casimir.
- A reason why that readout is classical in `T` at heavy A (TA2 excludes `[T][T+1]` at `q₀` there, scope (a): this
  readout alone, at this `q`, does not reproduce the curvature; no ingredient is excluded).
- The coefficient, from the bond weights, with the sharing rule derived rather than chosen (2026-12-24).

## Literature (first, before the work)

- M. Jimbo, "A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation", Lett. Math. Phys. 11 (1986) 247
  (`jimbo1986`): the Hecke generators commute with the U_q coproduct on `V^{⊗n}` (q-Schur–Weyl duality). Item 1 is its
  `n = 3` case.
- V. Pasquier, H. Saleur, "Common structures between finite systems and conformal field theories through quantum
  groups", Nucl. Phys. B 330 (1990) 523 (`pasquier-saleur1990`): the open XXZ chain `Σ eᵢ` with boundary terms is
  U_q(sl₂)-invariant. This is the chain of item 5.
- D. Bonatsos et al., nucl-th/9512017 and nucl-th/0311097 (`bonatsos-daskaloyannis-kolokotronis-lenis1995`,
  `bonatsos-kotsos-raychev-terziev2003`): in nuclear spectroscopy the q-Casimir `[J][J+1]` is used with `q = e^{iτ}` on the
  unit circle and `τ` fitted. A phase-type `q` makes `[T][T+1]` grow more slowly than `T(T+1)`; the real `q₀ > 1` of
  the model makes it grow faster. No literature route takes the q-Casimir at a real `q > 1` as the nuclear symmetry
  energy. Records checked; full texts not read in this session.
- Ordinary isospin keeps the identity and the exchange: Miller, Nefkens, Šlaus 1990 (`miller-nefkens-slaus1990`), cited in
  PR 21588.

## Verification

`lean -DautoImplicit=false -s 65536 folio/quantum-observable-universe/lean/QOU/Nuclear/RowQIsospinCasimir.lean`, v4.24.0,
Mathlib oleans restored from `cat/folio-assistant-sci/lake-cache/qou-v4-24-0`: exit 0, no warnings, about 45 s.
`#print axioms` on all six theorems: `[propext, Classical.choice, Quot.sound]`. The file imports Mathlib only and
restates the bond of `IsospinFromStrands` with `q' = q⁻¹`; importing that module was not possible in this container
because the new `mathlibContrib` dependency of its cone is not in the olean cache. The identities were also checked
exactly in sympy before the Lean was written.

## Addendum: the Casimir / Jucys–Murphy readout route (owner card 2026-12-29)

Corpus check first; the route is already largely worked, and what it settles is below.

- **The shape is derived.** The log readout of the Murphy product (the full twist) is
  `Σ_j ln L_j = 2 ln q · [T(T+1) + A(A−4)/4]` on a two-row shape
  (`IsospinCasimirTwist.lean`, `four_contentSum_twoRow`; audit 2026-11-27-isospin-casimir-twist-g2).
  The q-deformation cancels under the log: the T part is exactly classical `T(T+1)` at every A.
  So "classical in T at heavy A" holds for this readout. The bare q-Casimir eigenvalue
  `(q−q⁻¹)²[T][T+1]` does not: it grows like `q^{2T}`, which is why the 2026-12-05 TA2 trial
  came out 22× too large at heavy A.
- **The 1/A is not derived.** The Murphy-product coefficient is `κ = 2α ln q = 0.7814` MeV,
  independent of A. With the writhe scaling (`IsospinTwistWrithe.lean`) the coefficient is
  `e(w)/(N(N−1))`: a chain word gives at most `2κ/(9A)` (about 1/540 of the classical term), and
  a γγ word, writhe 0, gives exactly zero. A central readout fixes the T dependence and says
  nothing about how the coefficient scales with A. The `1/A` has to come from how often two
  strands meet, which is the contact graph (the card's backup option), not from the Casimir.
- **Nothing is wired.** No new number, no new compute row.

## Addendum: the contact-graph route (backup option, preregistered)

- **Lean, sorry-free:** `QOU/Nuclear/SymmetrisedBondSum.lean`. Averaged over strand
  relabellings, a bond sum on any edge set `E` equals `|E|/|offDiag|` times the complete-graph
  sum, and the complete-graph sum is relabelling-invariant (`symmetrised_bond_sum'`; axioms
  propext, Classical.choice, Quot.sound only). With the isospin exchange on each bond, the
  complete-graph sum is the Jucys–Murphy sum, so the averaged bond sum carries
  `g·2|E|/(A(A−1))` on `T(T+1)`. A bounded-degree graph (`2|E| = kA`) gives `g·k/(A−1)`.
  **This is the first route in the corpus that produces the classical `T(T+1)/A` law**, and it
  needs no q-deformation: the `1/A` is the edge density of a saturating graph.
- **The inputs are choices, flagged as such:** the averaging over relabellings, the graph
  (degree `k = 12`, FCC), the bond energy `g = κ = 2α ln q₀`, and the sign.
- **Preregistered test** (`computations/probes/contact_graph_symmetry_term/`, preregistration
  committed before the run): `a_pred = g·k/4 = 2.344` MeV against the cited SEMF `a_A ≈ 23` MeV,
  short by **9.81×**. Pass band (11.5–46 MeV) missed: **scope-(a) negative.** These inputs,
  alone, give the right law and about a tenth of the size. No input was adjusted after the run.
- **Reading:** the shortfall sits in `g`, the per-bond exchange energy, which is the same
  order-h⁰ bond gap the corpus records elsewhere (deuteron and ¹⁴N gaps). The slope stays
  not derived. Nothing is wired.

## Addendum: what the bond energy g would have to be

The preregistered test compared against the whole classical coefficient (23 MeV). That stands.
The corpus, though, already derives half of the term: the kinetic part
`a_kin = ε_F/3 = 11.6732 MeV` (scorecard row A16, #13387, `PauliKineticSymmetryShape.lean`).
The other half, `a_kin·D(D+4)/A`, is in production as a **Reading** (a virial argument, owner card
2026-12-11), not derived. The contact-graph bond sum is a candidate for exactly that second half.
This is a secondary observation; the preregistered verdict is not revised.

| target for the bond half | g needed (MeV) | g/α | g/κ |
|---|---|---|---|
| production virial Reading, 11.673 MeV on D²/A | 3.891 | 1.039 | 4.98 |
| whole classical term, 23 MeV | 7.667 | 2.048 | 9.81 |

(`a = g·k/4` with `k = 12`; `α = 3.744`, `κ = 2α ln q₀ = 0.7813` MeV.)

So the shortfall is a statement about the size of one bond's exchange energy. Under the log
readout `B = −α ln μ`, the two exchange channels of one bond would have to differ by about
**one unit of `ln μ`** (`g ≈ α`). The ruled bond letter differs by `2 ln q₀ ≈ 0.209` (giving κ), and
its isospin projection is of order h³ (bean qou-jlyg, issue #11077). This is the corpus's
"gap A", an order-h⁰ channel difference, also seen in the deuteron and ¹⁴N gaps.

**`g ≈ α` is a target, not a result.** It fits suspiciously well, and nothing in the corpus
derives an order-1 log ratio between exchange channels. Choosing a bond letter because it gives
`ln μ ≈ 1` would be selection against the target. What a derivation needs is a reason, from the
braid word, for an order-h⁰ difference between the symmetric and antisymmetric channels of one
contact.

## Note: ring-first restatement

`RowQIsospinCasimir.lean` is now stated over any commutative ring, with `q` a unit and `qi` its
inverse (`q * qi = 1`), instead of over a field. This clears the pre-transcription ratchet
(a new module may not sit at the Field stage). The theorems are unchanged in content. The
contact-graph probe now computes the closed form exactly and cuts to decimals once, at the end.
