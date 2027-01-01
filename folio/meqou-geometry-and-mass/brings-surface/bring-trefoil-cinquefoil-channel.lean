import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.GroupTheory.GroupAction.Quotient


/-!
# QOU.BringChiralCinquefoil — the trefoil + cinquefoil channel in Bring's Σ₄

The geometric scaffold behind the H₂S Bring `1/√5`
([`conj:h2s-angle-s3-braid-holonomy`](../../meqou-standard-model/molecular-construction/h2s-angle-s3-braid-holonomy.md)).
Two **distinct** torus knots live in Bring's genus-4 Seifert fibre `Σ₄`,
linked by the ambient `Aut(B) = S₅` — *not* one fibre with two symmetries:

  * **3-fold — the chiral channel.** The color-tube cubic (3 roots `r,g,b`,
    branch monodromy `B₃ ↠ H₃`) is the **trefoil `T_{2,3}`** (Seifert genus 1),
    the `c_λ=0` `(2,1)` chirality cell.
  * **5-fold — the √5.** `S₅` contains a cyclic `ℤ₅`; the hyperelliptic quintic
    `𝒳₅ : y² = x⁵ − 1` is embedded (not a cover) by the first Lagrange resolvent
    `w₁` of that `ℤ₅ ⊂ S₅`, its 5 branch points one `ℤ₅`-orbit. This is the
    **cinquefoil `T_{2,5}`** (Seifert genus 2).

Both embed in `Σ₄` (genus 1, 2 ≤ 4), they are distinct, and the `ℤ₅`-orbit
quadratic Gauss sum `g = Σ_k ζ₅^{k²}` satisfies `g² = 5` (`p = 5 ≡ 1 (mod 4)`),
the unique source of `ζ₅`'s irrationality over `ℚ` — the √5 carried by `w₁`.

LaTeX label: `prop:bring-trefoil-cinquefoil-channel`

**Ground ring**: `ℕ` (genus combinatorics) and `ℂ` (`ζ₅`, Gauss sum).

Self-contained per the block-level convention (`x5-z5-automorphism.lean`): the
genus formula and `ζ₅` are re-defined locally. **All three theorems are proved
sorry-free** — the genus/embedding/distinctness combinatorics by `decide`,
`ζ₅⁵ = 1` and the Gauss-sum `g² = 5` from `Complex.isPrimitiveRoot_exp` plus the
cyclotomic relation. Verified under Lean 4.24.0 + Mathlib.
-/

namespace QOU.BringChiralCinquefoil

open Complex

/-- Genus of Bring's genus-4 Seifert fibre `Σ₄`. -/
def bringsGenus : ℕ := 4

/-- Seifert genus of the torus knot `T_{m,n}`: `g = (m-1)(n-1)/2`. -/
def torusKnotGenus (m n : ℕ) : ℕ := (m - 1) * (n - 1) / 2

/-- **The trefoil + cinquefoil channel** (the provable scaffold).

    The chiral channel is the trefoil `T_{2,3}` (Seifert genus 1) and the `ζ₅`
    carrier is the cinquefoil `T_{2,5}` (Seifert genus 2); both embed in Bring's
    `Σ₄` (genus ≤ 4) and they are **distinct** torus knots. This is the discrete
    content the audit doc records — two torus knots in one `Σ₄`, not one fibre
    with two symmetries. -/
-- Ref: [leitner2026] brings-surface/bring-trefoil-cinquefoil-channel
theorem bring_trefoil_cinquefoil_channel :
    torusKnotGenus 2 3 = 1 ∧ torusKnotGenus 2 5 = 2 ∧
      torusKnotGenus 2 3 ≤ bringsGenus ∧ torusKnotGenus 2 5 ≤ bringsGenus ∧
      torusKnotGenus 2 3 ≠ torusKnotGenus 2 5 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Primitive fifth root of unity `ζ₅ = exp(2πi/5)` (local copy, matching
    `x5-z5-automorphism.lean`). -/
noncomputable def zeta5 : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / 5)

/-- `ζ₅⁵ = 1` — the 5-fold (cinquefoil / `ℤ₅ ⊂ S₅`) symmetry around which the
    chiral residue's monodromy is taken. -/
-- Ref: [bolza1887] https://doi.org/10.2307/2369402
theorem zeta5_pow_five : zeta5 ^ 5 = 1 := by
  unfold zeta5
  rw [← Complex.exp_nat_mul]
  have h5 : (5 : ℕ) * (2 * (Real.pi : ℂ) * Complex.I / 5) =
      2 * (Real.pi : ℂ) * Complex.I := by
    push_cast
    ring
  rw [h5]
  exact Complex.exp_two_pi_mul_I

/-- **The quintic √5 — `g² = 5` (proved).** The quadratic Gauss sum over the
    cinquefoil's `ℤ₅`-orbit, `g = Σ_{k=0}^{4} ζ₅^{k²}` (written out as the five
    powers `0,1,4,9,16`), squares to `5`. This is the unique source of `ζ₅`'s
    irrationality over `ℚ` and the √5 the H₂S Bring constant `1/√5` is built
    from; the first Lagrange resolvent `w₁` of `ℤ₅ ⊂ S₅` carries it.

    Proof: `ζ₅` is a primitive 5th root (`Complex.isPrimitiveRoot_exp`), so
    `1 + ζ₅ + ζ₅² + ζ₅³ + ζ₅⁴ = 0` (`geom_sum_eq_zero`) and `ζ₅⁵ = 1`. Reducing
    `ζ₅⁹ = ζ₅⁴`, `ζ₅¹⁶ = ζ₅` gives `g = 1 + 2ζ₅ + 2ζ₅⁴`, and
    `g² − 5 = (4ζ₅³+8)(ζ₅⁵−1) + 4(1+ζ₅+ζ₅²+ζ₅³+ζ₅⁴)` — a polynomial identity
    closed by `linear_combination`. The archimedean root `g = +√5`
    (`p = 5 ≡ 1 mod 4`) is the sign refinement; `g² = 5` is the field-theoretic
    core that fixes the irrational scale. -/
-- Ref: [washington1997] Washington, *Introduction to Cyclotomic Fields* (GTM 83),
--   quadratic Gauss sum g_p² = (−1)^{(p−1)/2}·p; p = 5 ≡ 1 (mod 4) ⇒ g² = 5.
theorem quintic_gauss_sum_sq_eq_five :
    (1 + zeta5 ^ 1 + zeta5 ^ 4 + zeta5 ^ 9 + zeta5 ^ 16) ^ 2 = 5 := by
  have hprim : IsPrimitiveRoot zeta5 5 := by
    have key : zeta5 = Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (↑(5 : ℕ))) := by
      unfold zeta5; norm_num
    rw [key]
    exact Complex.isPrimitiveRoot_exp 5 (by norm_num)
  have h5 : zeta5 ^ 5 = 1 := zeta5_pow_five
  have hsum : 1 + zeta5 + zeta5 ^ 2 + zeta5 ^ 3 + zeta5 ^ 4 = 0 := by
    have hg := hprim.geom_sum_eq_zero (by norm_num)
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
        Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_zero] at hg
    linear_combination hg
  have e9 : zeta5 ^ 9 = zeta5 ^ 4 := by
    have h : zeta5 ^ 9 = zeta5 ^ 5 * zeta5 ^ 4 := by ring
    rw [h, h5, one_mul]
  have e16 : zeta5 ^ 16 = zeta5 := by
    have h : zeta5 ^ 16 = (zeta5 ^ 5) ^ 3 * zeta5 := by ring
    rw [h, h5, one_pow, one_mul]
  rw [e9, e16]
  linear_combination (4 * zeta5 ^ 3 + 8) * h5 + 4 * hsum

theorem zeta5_add_pow_four : zeta5 + zeta5 ^ 4 = 2 * (Real.cos (2 * Real.pi / 5) : ℂ) := by
  have hz : zeta5 = Complex.exp (((2 * Real.pi / 5 : ℝ) : ℂ) * Complex.I) := by
    unfold zeta5; congr 1; push_cast; ring
  have h4 : zeta5 ^ 4 = Complex.exp (-(((2 * Real.pi / 5 : ℝ) : ℂ) * Complex.I)) := by
    have : zeta5 ^ 4 * Complex.exp (((2 * Real.pi / 5 : ℝ) : ℂ) * Complex.I) = 1 := by
      rw [← hz, ← pow_succ, zeta5_pow_five]
    rw [Complex.exp_neg]
    exact eq_inv_of_mul_eq_one_left this
  rw [h4, Complex.ofReal_cos, Complex.cos, hz, neg_mul]
  ring

theorem cos_two_pi_div_five : Real.cos (2 * Real.pi / 5) = (Real.sqrt 5 - 1) / 4 := by
  have h : 2 * Real.pi / 5 = 2 * (Real.pi / 5) := by ring
  rw [h, Real.cos_two_mul, Real.cos_pi_div_five]
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  nlinarith [h5]

/-- **The sign: `g = +√5`.** `g = 1 + 2(ζ₅ + ζ₅⁴) = 1 + 4 cos(2π/5)` and
`cos(2π/5) = (√5 − 1)/4`. -/
theorem quintic_gauss_sum_eq_sqrt_five :
    1 + zeta5 ^ 1 + zeta5 ^ 4 + zeta5 ^ 9 + zeta5 ^ 16 = (Real.sqrt 5 : ℂ) := by
  have h5 := zeta5_pow_five
  have e9 : zeta5 ^ 9 = zeta5 ^ 4 := by
    have h : zeta5 ^ 9 = zeta5 ^ 5 * zeta5 ^ 4 := by ring
    rw [h, h5, one_mul]
  have e16 : zeta5 ^ 16 = zeta5 := by
    have h : zeta5 ^ 16 = (zeta5 ^ 5) ^ 3 * zeta5 := by ring
    rw [h, h5, one_pow, one_mul]
  rw [e9, e16, pow_one]
  have hs := zeta5_add_pow_four
  rw [cos_two_pi_div_five] at hs
  have : (1 : ℂ) + zeta5 + zeta5 ^ 4 + zeta5 ^ 4 + zeta5 = 1 + 2 * (zeta5 + zeta5 ^ 4) := by ring
  rw [this, hs]; push_cast; ring

/-- **A group of order `5` acts trivially on any three-point set**: an orbit has size dividing
`5` and at most `3`, so size `1`; equivalently, the permutation it induces has order dividing
both `5` and `|S₃| = 6`. -/
theorem order_five_acts_trivially_on_three {G X : Type*} [Group G] [Fintype G] [MulAction G X]
    [Fintype X] [DecidableEq X] (hG : Fintype.card G = 5) (hX : Fintype.card X = 3) (g : G) (x : X) :
    g • x = x := by
  -- The permutation `x ↦ g • x` satisfies `σ⁵ = 1` (since `g⁵ = 1`) and `σ⁶ = 1`
  -- (since `|Perm X| = 3! = 6`), hence `σ = 1`.
  have h5 : g ^ 5 = 1 := hG ▸ pow_card_eq_one
  have hp : Fintype.card (Equiv.Perm X) = 6 := by rw [Fintype.card_perm, hX]; rfl
  have h6 : (MulAction.toPermHom G X g) ^ 6 = 1 := hp ▸ pow_card_eq_one
  have h5' : (MulAction.toPermHom G X g) ^ 5 = 1 := by rw [← map_pow, h5, map_one]
  have h1 : MulAction.toPermHom G X g = 1 := by
    rw [pow_succ, h5', one_mul] at h6; exact h6
  have := congrArg (fun σ : Equiv.Perm X => σ x) h1
  simpa using this

/-- **`prop:bring-trefoil-cinquefoil-channel`, as stated.** (1) the genus chain of the two torus
knots; (2) a group of order `5` fixes every point of a three-point set; (3) the quadratic Gauss
sum of `ℤ₅` is `+√5`, so its square is `5`. -/
theorem bring_trefoil_cinquefoil_channel_statement :
    (torusKnotGenus 2 3 = 1 ∧ torusKnotGenus 2 5 = 2 ∧
      torusKnotGenus 2 3 ≤ bringsGenus ∧ torusKnotGenus 2 5 ≤ bringsGenus ∧
      torusKnotGenus 2 3 ≠ torusKnotGenus 2 5)
    ∧ (∀ {G X : Type} [Group G] [Fintype G] [MulAction G X] [Fintype X] [DecidableEq X],
        Fintype.card G = 5 → Fintype.card X = 3 → ∀ (g : G) (x : X), g • x = x)
    ∧ (1 + zeta5 ^ 1 + zeta5 ^ 4 + zeta5 ^ 9 + zeta5 ^ 16 = (Real.sqrt 5 : ℂ))
    ∧ (1 + zeta5 ^ 1 + zeta5 ^ 4 + zeta5 ^ 9 + zeta5 ^ 16) ^ 2 = 5 :=
  ⟨bring_trefoil_cinquefoil_channel, fun hG hX g x => order_five_acts_trivially_on_three hG hX g x,
    quintic_gauss_sum_eq_sqrt_five, quintic_gauss_sum_sq_eq_five⟩

/-- **`lem:quintic-gauss-sum-sqrt5`.** The quadratic Gauss sum of `ℤ₅` is `+√5`, and its square
is `5`. -/
-- Ref: [washington1997] Washington, *Introduction to Cyclotomic Fields* (GTM 83)
theorem quintic_gauss_sum_statement :
    1 + zeta5 ^ 1 + zeta5 ^ 4 + zeta5 ^ 9 + zeta5 ^ 16 = (Real.sqrt 5 : ℂ) ∧
    (1 + zeta5 ^ 1 + zeta5 ^ 4 + zeta5 ^ 9 + zeta5 ^ 16) ^ 2 = 5 :=
  ⟨quintic_gauss_sum_eq_sqrt_five, quintic_gauss_sum_sq_eq_five⟩

end QOU.BringChiralCinquefoil
