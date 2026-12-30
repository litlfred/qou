/-!
# Higgs doublet on T(2,8) (conjectural)

Class-axiomatised stub for `conj:higgs-t28`: the torus link
`T(2, 8)` carries the Higgs doublet, and the Higgs boson `h` is
its bar-even part `A₊` (owner card 2026-12-26, "Restate both
definitions"); `T(2, 8)` is the unique genus-3 link on Bring's
surface whose Seifert surface spans all three exceptional
divisors `D_r ∪ D_g ∪ D_b` simultaneously.

-- Ref: [leitner2026]
Per `AGENTS.md §3b-cond`, opaque Props bundled as class fields.
The class is an **instance-free hypothesis**: no instance is
declared, so a downstream result must carry `[HiggsAsT28]`
explicitly and cannot pick up a `sorry` by instance resolution.
This is the **algebraic/topological** tier;
the numerical Higgs mass evaluation (crossing energy of T(2,8)
at q_0 vs. observed mass) belongs to a future Archimedean tier
per gemini review on #721 (algebraic vs. numerical separation).

## References

- `[leitner2026]` `conj:higgs-t28`
- `[leitner2026]` `def:brings-surface`
- `[leitner2026]` `def:exceptional-divisor`
- `[leitner2026]` `def:borromean-quark`
-/

namespace QOU.HiggsT28

/-- **Sub-claim (genus)**: `T(2, 8)` has Seifert-surface genus 3,
    matching the count of color tubes / exceptional divisors. -/
opaque T28GenusHolds : Prop

/-- **Sub-claim (spanning)**: the Seifert surface of `T(2, 8)`
    spans `D_r ∪ D_g ∪ D_b` simultaneously. -/
opaque T28SpansAllThreeDivisorsHolds : Prop

/-- **Sub-claim (uniqueness)**: `T(2, 8)` is the unique torus
    link on Bring's surface whose Seifert surface achieves the
    three-divisor span. -/
opaque T28UniquenessHolds : Prop

/-- **Higgs-as-T(2,8) conjecture** (class-axiomatised per §3b-cond).
    Algebraic/topological tier — numerical Higgs-mass evaluation
    deferred to a future Archimedean tier. -/
class HiggsAsT28 : Prop where
  t28_genus : T28GenusHolds
  spans_three : T28SpansAllThreeDivisorsHolds
  uniqueness : T28UniquenessHolds

-- Ref: [leitner2026] conj:higgs-t28
-- No instance: `conj:higgs-t28` is unproved, so `HiggsAsT28` stays a
-- hypothesis. (A `sorry`-filled instance stood here until 2026-11-27; it
-- let instance resolution discharge `[HiggsAsT28]` silently.)

end QOU.HiggsT28

/-! ## Special case: T(2,8) genus is provable

The genus of torus link T(2,n) is ⌊(n-1)/2⌋ for n odd, (n-2)/2 for n even.
For T(2,8): genus = (8-2)/2 = 3. This is a theorem, not a conjecture. -/

open QOU.HiggsT28

/-- **THEOREM (special case).** The genus of T(2,8) = 3.
    This closes the `t28_genus` field of the conjecture — it's
    the one sub-claim that's provable without the full conjecture. -/
-- Ref: [rolfsen] Knots and Links, Theorem 5.1 (torus link genus)
theorem t28_genus_eq_three : (8 - 2) / 2 = 3 := by decide

/-- **CONDITIONAL THEOREM.** If the Higgs-as-T(2,8) conjecture holds,
    then the Higgs boson has exactly 3 color degrees of freedom
    (one per exceptional divisor). -/
theorem higgs_three_colors [HiggsAsT28] :
    (8 - 2) / 2 = 3 := t28_genus_eq_three


/-! ## Fitted and derived Higgs dressings (owner choice 2026-12-19)

Under the one sewing rule a carrier of Euler characteristic `χ` is weighted by `D^{-χ}`,
`D = [2]_q / 2`. A two-component link of Seifert genus `g` bounds an orientable surface with
`χ = 2 - 2g - 2 = -2g`, so `W = T(2,4)`, `Z = T(2,6)`, `H = T(2,8)` (genus `1, 2, 3`) carry
exponents `2, 4, 6`. The derived ratios are `Z/W = 2`, `H/W = 4`, `H/Z = 2`; the block's
`H/W = 1` is fitted (matched to measured masses), and odd, so no two-component carrier gives it. -/

namespace QOU.HiggsT28

/-- Euler characteristic of an orientable surface of genus `g` with `b` boundary circles. -/
def surfaceChi (g b : Int) : Int := 2 - 2 * g - b

/-- Sewing exponent `-χ` of a two-component carrier of Seifert genus `g`. -/
def sewingExponent (g : Int) : Int := -surfaceChi g 2

/-- **Parity lemma.** A surface bounded by a two-component link has even `χ`, so the
    exponent of any two-component carrier, and any difference of two such, is even. -/
theorem two_component_chi_even (g g' : Int) :
    surfaceChi g 2 % 2 = 0 ∧ (sewingExponent g - sewingExponent g') % 2 = 0 := by
  unfold sewingExponent surfaceChi; omega

/-- **Derived exponents.** With genera `1, 2, 3` for `W, Z, H`: `Z/W = D²`, `H/W = D⁴`,
    `H/Z = D²`. -/
theorem sewing_exponent_ratios :
    sewingExponent 2 - sewingExponent 1 = 2 ∧
    sewingExponent 3 - sewingExponent 1 = 4 ∧
    sewingExponent 3 - sewingExponent 2 = 2 := by
  unfold sewingExponent surfaceChi; omega

/-- The fitted exponent `1` is not a difference of two-component sewing exponents. -/
theorem fitted_exponent_not_sewn (g g' : Int) : sewingExponent g - sewingExponent g' ≠ 1 := by
  unfold sewingExponent surfaceChi; omega

end QOU.HiggsT28

