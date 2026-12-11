# The h-adic Drinfeld category over the tower base, with the Casimir twist

Date 2026-12-07. Ledger lead 9 (`docs/coordination/2026-12-07-open-questions-literature-leads.md`
row 9: "the Drinfeld category D_ℏ is ribbon"); beans `qou-zoyv`, `qou-3fdg`, `qou-tnz5`; consumes the
associators of `qou-rat8` without redoing any of its items. Owner card answer 2026-12-07 07:46Z:
option A, "Twist plus tower-base levels". No number moves.

## Result (Lean, sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound`)

| Claim | Lean |
|---|---|
| exp(log(1 + u)) = 1 + u exactly, for `u ^ M = 0` in a commutative ℚ-algebra; the truncated log is nilpotent of the same order | `HAdicDrinfeld/ExpLogTrunc.lean`: `ExpLog.expTrunc_logTrunc`, `ExpLog.logTrunc_pow` (proof in ℚ[X]: `X^M ∣ exp(log(1+X)) − (1+X)`, `X_pow_dvd_expPoly_logPoly`) |
| Exponential law `E(x + y) = E(x)E(y)` for commuting `c`-multiples, `c^N = 0`, in a non-commutative ℚ-algebra; coefficient identity `C(n,i)/(2ⁿn!) = 1/(2ⁱi!·2ⁿ⁻ⁱ(n−i)!)` (divided-power binomial rule) | `HAdicDrinfeld/ModuleTwist.lean`: `expHalf_add`, `expHalf_smul_add`, `ehc_mul_choose` |
| `Δ E(cC) = (E(cC) ⊗ E(cC)) · R · R` for a Casimir `C` (central, `ΔC = C⊗1 + 1⊗C + 2t`, `εC = 0`) | `TwistData.coprod_elt` |
| The h-adic Drinfeld category is **balanced**, twist `θ_X = ρ_X(E(cC))` | `Rep.balanced` (QOU `MathlibExt.BalancedCategory` over `Rep.braided P`) |
| Over the tower base, `ħ = log q`, `c = 2ħ`: `c^(n+1) = 0` and `E_M(c) = q = 1 + t` at level `n`, every `M ≥ n+1` | `HAdicDrinfeld/TowerBase.lean`: `scale_pow`, `expHalf_scale`, `expHalf_scale_eq_q` |
| Braided and balanced categories over `Level B n`, **unconditional for n ≤ 5** with the explicit rational associator `phi5Poly` (`assocU4_six`); any level from an associator modulo degree `n+1` | `TowerBase.braidData`, `TowerBase.braided`, `TowerBase.balanced`, `TowerBase.braidDataOf`, `TowerBase.balancedOf` |

Every preregistered claim P1–P7 is met (preregistration below, unchanged). Verified with
lean-direct against the restored cache; `#print axioms` on each headline declaration gives only
the three standard axioms.

## What this does not do

* **Duals / the ribbon axiom.** `Rep D` on arbitrary modules is not rigid. A ribbon structure needs
  finite projective representations, an antipode and Drinfeld's associator-corrected evaluation.
  Open; the analytic `D_ℏ` has it (`Transcendental/.../RibbonDH.lean`) only for |ℏ| ≤ 1/12.
* The inverse limit over levels (the category over `B⟦t⟧` itself), and the comparison of this twist
  with the analytic one (a T2 step like `HAdicComparison.tendsto_βmat`).
* Levels `n ≥ 6` unconditionally: they need an associator modulo degree `n + 1` in Lean
  (`qou-rat8` item 1, degree 8, would give `n ≤ 7`).
* No concrete `TwistData` instance (e.g. `U(𝔤𝔩_N)`) is built here; for `U(𝔤)` and the split Casimir,
  `C = m(t)` satisfies the three conditions (remark, not used in any proof).

## Notes

* The scale is `ħ = log(1 + t) = Σ (−1)^{i+1} tⁱ / i`: rational coefficients are intrinsic to the
  logarithm and to the rational associator, so the setting is a commutative ℚ-algebra, as for the
  whole h-adic category. The exponential uses the corpus's divided-power exponential
  (`ExpTrunc.lean`); no `⅟2` or `Invertible 2` enters a statement.
* The balancing axiom involves two objects only, so the associator does not enter it.

## Literature

Drinfeld, *Leningrad Math. J.* 1 (1990) ("On almost cocommutative Hopf algebras") and 2 (1991)
§§2–3: in `(U𝔤⟦ħ⟧, Δ, Φ_KZ, e^{ħt/2})` the element `e^{ħC/2}` satisfies
`Δ(e^{ħC/2}) = (e^{ħC/2} ⊗ e^{ħC/2}) R₂₁R`. Kassel, *Quantum Groups*, GTM 155, ch. XIX–XX
(section numbers from memory, not checked; in the bib, not in `library/`). Bar-Natan,
*Selecta Math.* 4 (1998): any rational associator in place of `Φ_KZ`. The identity is a few lines of
algebra; the literature is cited for the setting.

## Preregistration (written before the Lean, 2026-12-07 07:4xZ)


Date 2026-12-07. Ledger lead: `ledger-tractability-2026-12-07/inventory.md` §A item 9
(literature-leads row 9; beans `qou-zoyv`, `qou-3fdg`, `qou-tnz5`; consumes `qou-rat8`).
Written before any Lean. Nothing here moves a number.

### What exists on main (fd61df16e)

* `HAdicDrinfeld/ModuleHexagon.lean`: `Rep.braided P`, a Mathlib `BraidedCategory` on
  representations of a `CasimirData D` over any commutative ℚ-algebra `k`, for
  `P : BraidData D` (scale `c` with `c^N = 0`, exponential `E`, associator `Φ` with `AssocU4 N E Φ`).
  Braiding `σ ∘ ρ(E(c t))`, associator `ρ(Φ(c t₁₂, c t₂₃))`.
* `RationalAssociator`: exact rational associators `assocU4_six : AssocU4 6 (expHalfTrunc 6) phi5Poly`
  (also levels 3, 4, 5). `qou-rat8` works on the degree-8 certificate (AssocU4 9).
* `HAdicDrinfeld/ExpTrunc.lean`: divided-power exponential law `dpExpTrunc_mul`, no factorial inverted.
* `StandardModel/PhotonBase.lean` (#12767): `towerBase A = A⟦t⟧`, `q = 1 + t`,
  `Level A n = A⟦t⟧ ⧸ (t^(n+1))`, `towerBase_q_level`.
* Missing: any twist / balanced structure on the h-adic category (the analytic `D_ℏ` has one,
  `Transcendental/.../RibbonDH.lean`, over ℂ with |ℏ| ≤ 1/12 and ℏ transcendental), and any
  instance of the h-adic category over the tower base.

### Literature

Drinfeld, "On almost cocommutative Hopf algebras", Leningrad Math. J. 1 (1990), and
Leningrad Math. J. 2 (1991) §§2–3: in the quasi-triangular quasi-Hopf algebra (U𝔤⟦ħ⟧, Δ, Φ_KZ, e^{ħt/2})
the element e^{ħC/2} (C the Casimir) satisfies Δ(e^{ħC/2}) = (e^{ħC/2} ⊗ e^{ħC/2}) R₂₁R, which is the
balancing axiom. Kassel, *Quantum Groups*, GTM 155, ch. XIX–XX (Drinfeld category; section numbers from
memory, not checked: the book is in the bib, not in `library/`). Bar-Natan, Selecta 4 (1998)
(held): any rational associator works in place of Φ_KZ. The identity itself is three lines of algebra;
the literature is cited for the setting, not for a hard step.

### Claims (to be proved in Lean, sorry-free)

Setting: `D : CasimirData k A`, `k` a commutative ℚ-algebra, `P : BraidData D` with
`E = expHalfTrunc M`, `N ≤ M`. **Twist data** `C ∈ A` with
(T1) `C` central, (T2) `Δ C = C ⊗ 1 + 1 ⊗ C + 2t`, (T3) `ε C = 0`.
(For U(𝔤) and the split Casimir, C = m(t) satisfies T1–T3; recorded as a remark, not used.)

* **P1** `θ_X := ρ_X(E(c C))` is an isomorphism (constant term 1, `c` nilpotent).
* **P2** naturality: `θ_X ≫ f = f ≫ θ_Y` for every morphism of representations.
* **P3** `θ_𝟙 = 𝟙` (from T3).
* **P4** balancing: `θ_{X⊗Y} = β_{X,Y} ≫ β_{Y,X} ≫ (θ_X ⊗ θ_Y)`. Key algebra:
  `Δ E(cC) = (E(cC) ⊗ E(cC)) · E(ct)²` in `A ⊗ A`, by the exponential law for commuting nilpotents
  (T1 makes `C⊗1`, `1⊗C`, `t` commute) and `τ(R)R = R²` (t symmetric).
* **P5** `Rep.balanced P T : BalancedCategory (Rep D)` (QOU's `MathlibExt.BalancedCategory`).
* **P6 (tower base)** For a ℚ-algebra `A` and level `n`: `ħ := log(1+t) = Σ_{1≤i≤n} (−1)^{i+1} tⁱ/i` in
  `Level A n`, `c := 2ħ`, then `c^{n+1} = 0` and `E_M(c) = 1 + t = q` for `M ≥ n+1`
  (exp∘log = id on nilpotents, proved exactly). So Jimbo's `q` of the braiding is the tower-base `q`.
* **P7** For `n ≤ 5`: an unconditional braided balanced category over `Level A n` with the explicit
  rational `Φ = phi5Poly` (from `assocU4_six`, truncated). For `n ≥ 6`: the same with `AssocU4 (n+1)` as
  data; `qou-rat8`'s degree-8 certificate would extend the unconditional range to `n ≤ 8`.

Pass: all of P1–P7 sorry-free, `#print axioms` ⊆ {propext, Classical.choice, Quot.sound}, no analysis
import, no numerical value. Divided powers: P4 goes through `dpExpTrunc_mul`.
Fail / report as such: if P6 (exp∘log) cannot be proved, P7 is NOT delivered with `c` as an
unconstrained hypothesis; it is reported open.

### Out of scope (next steps, not claimed)

* Ribbon: duals. `Rep D` on arbitrary modules is not rigid; needs finite projective modules, an
  antipode and Drinfeld's Φ-corrected evaluation. Separate lead.
* The inverse limit over all levels (the category over `A⟦t⟧` itself), and comparison with the
  analytic `D_ℏ` twist (would be a T2 step like `HAdicComparison.tendsto_βmat`).
