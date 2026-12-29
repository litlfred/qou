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
