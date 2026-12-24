import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# `QOU.BringsSurface.BringG2OddTwist` — which `G₂`-structures Bring's symmetry can carry (bean `qou-mdod`)

Audit: `docs/audits/2026-12-04-bring-g2-odd-twist.md`, issue #11184. Follows
`QOU.BringsSurface.BringG2WeylOctonion`.

Question. Is there a `G₂`-structure built on Bring's curve on which the odd elements of `S₅` act
through the non-`W(A₂)` coset of `W(G₂)`?

The finite arithmetic behind the answer is proved here (sorry-free, all by `decide` or `omega`):

1. **`S₅` cannot act on the octonions through `G₂` except through its sign.** An element of order 5 in
   `G₂` lies in a maximal torus, which is the torus of `SU(3) = Stab(e₁)`, so on the 7-dimensional
   imaginary octonions it has eigenvalues `1, ζⁱ, ζʲ, ζᵏ, ζ⁻ⁱ, ζ⁻ʲ, ζ⁻ᵏ` with `i + j + k = 0` in
   `ZMod 5`. `g2_order5_not_galois_stable`: unless `i = j = k = 0`, the six exponents are never
   spread equally over `1, 2, 3, 4`, so the characteristic polynomial is not rational. Every
   character of `S₅` is rational, so any homomorphism `S₅ → G₂` sends every 5-cycle to `1`, hence
   kills `A₅` (the normal closure of a 5-cycle), and its image has order at most 2.
2. **The odd twist through `N(T)` comes with a 5-torsion class.** Bring's orbifold group is the
   triangle group `Δ(2,4,5)`. `triangle_245_d10` gives `a, b, c` in the dihedral group of order 10
   with `a² = b⁴ = c⁵ = 1`, `abc = 1`, `a, b` reflections and `c` a nontrivial rotation, generating
   the group (`d10_generated`). `abelian_two_five`: in a commutative group, `u² = 1` and `u⁵ = 1`
   force `u = 1` (the step that makes `D₁₀` the only nonabelian shape for a reflection-type twist).
3. **The class is invisible over `ℂ` and visible mod 5.** `onesVec_sum_zero_mod5`: the all-ones
   vector of `(ZMod 5)⁵` lies in the sum-zero hyperplane, so the standard 4-dimensional
   representation of `S₅` contains the trivial line mod 5 (over `ℂ` it does not).
4. `rotation_conj_square_trivial`: in `D₁₀`, an element of order dividing 5 conjugate to its own
   square is `1`. Every 5-cycle of `S₅` is conjugate to its square, so no homomorphism
   `S₅ → D₁₀` hits a nontrivial rotation; together with the classical fact that `S₅` has no
   quotient of order 10, the `D₁₀` local system on Bring does not come from the `S₅` action.
5. `cover_genus`: the unramified 5-fold cover cut out by the `D₁₀` class has genus 16 and an action
   of a group of order 600: `2g − 2 = 600·(1 − 1/2 − 1/4 − 1/5)`.

Nothing here is physics. The identification of the odd twist with colour conjugation stays a
Reading (see the audit doc).
-/

namespace QOU.BringsSurface.BringG2OddTwist

open DihedralGroup

/-- The six non-unit exponents of an order-5 torus element of `G₂` on the imaginary octonions. -/
def g2Exps (i j k : ZMod 5) : List (ZMod 5) := [i, j, k, -i, -j, -k]

/-- An order-5 element of `G₂` whose spectrum on `Im 𝕆` is Galois-stable (equivalently, whose
character value is rational) is the identity. -/
theorem g2_order5_not_galois_stable :
    ∀ i j k : ZMod 5, i + j + k = 0 →
      (g2Exps i j k).count 1 = (g2Exps i j k).count 2 →
      (g2Exps i j k).count 2 = (g2Exps i j k).count 3 →
      (g2Exps i j k).count 3 = (g2Exps i j k).count 4 →
      i = 0 ∧ j = 0 ∧ k = 0 := by
  decide

/-- What `S₅` would need: a rational 7-dimensional character with value `2` on a 5-cycle has
spectrum `1, 1, 1, ζ, ζ², ζ³, ζ⁴` (`a` ones, `b` full Galois orbits). -/
theorem s5_spectrum_on_fivecycle (a b : ℕ) (hdim : a + 4 * b = 7) (htr : (a : ℤ) - b = 2) :
    a = 3 ∧ b = 1 := by
  omega

/-- The triangle-group data for `Δ(2,4,5)` in the dihedral group of order 10. -/
theorem triangle_245_d10 :
    (sr 0 : DihedralGroup 5) ^ 2 = 1 ∧ (sr 1 : DihedralGroup 5) ^ 4 = 1 ∧
      (r (-1) : DihedralGroup 5) ^ 5 = 1 ∧ sr 0 * sr 1 * r (-1) = (1 : DihedralGroup 5) ∧
      (r (-1) : DihedralGroup 5) ≠ 1 := by
  decide

/-- `sr 0` and `sr 1` generate the dihedral group of order 10. -/
theorem d10_generated :
    Subgroup.closure ({sr 0, sr 1} : Set (DihedralGroup 5)) = ⊤ := by
  rw [eq_top_iff]
  intro x _
  have h0 : (sr 0 : DihedralGroup 5) ∈ Subgroup.closure ({sr 0, sr 1} : Set (DihedralGroup 5)) :=
    Subgroup.subset_closure (by simp)
  have h1 : (sr 1 : DihedralGroup 5) ∈ Subgroup.closure ({sr 0, sr 1} : Set (DihedralGroup 5)) :=
    Subgroup.subset_closure (by simp)
  have hr : (r 1 : DihedralGroup 5) ∈ Subgroup.closure ({sr 0, sr 1} : Set (DihedralGroup 5)) := by
    have : (r 1 : DihedralGroup 5) = sr 0 * sr 1 := by decide
    rw [this]; exact Subgroup.mul_mem _ h0 h1
  have hrk : ∀ k : ZMod 5, (r k : DihedralGroup 5) ∈
      Subgroup.closure ({sr 0, sr 1} : Set (DihedralGroup 5)) := by
    intro k
    have hk : (r k : DihedralGroup 5) = r 1 ^ k.val := by
      rw [r_one_pow, ZMod.natCast_zmod_val]
    rw [hk]
    exact Subgroup.pow_mem _ hr _
  rcases x with k | k
  · exact hrk k
  · have : (sr k : DihedralGroup 5) = sr 0 * r k := by simp
    rw [this]; exact Subgroup.mul_mem _ h0 (hrk k)

/-- In a commutative group, `u² = 1` and `u⁵ = 1` force `u = 1`. -/
theorem abelian_two_five {A : Type*} [CommGroup A] (u : A) (h2 : u ^ 2 = 1) (h5 : u ^ 5 = 1) :
    u = 1 := by
  have : u = u ^ 5 * (u ^ 2)⁻¹ ^ 2 := by group
  rw [this, h5, h2]; simp

/-- Mod 5 the all-ones vector has coordinate sum zero. -/
theorem onesVec_sum_zero_mod5 : (∑ _i : Fin 5, (1 : ZMod 5)) = 0 := by decide

/-- In `D₁₀`, an element of order dividing 5 that is conjugate to its square is trivial. -/
theorem rotation_conj_square_trivial :
    ∀ x y : DihedralGroup 5, x ^ 5 = 1 → y * x * y⁻¹ = x ^ 2 → x = 1 := by
  decide

/-- The genus of the 5-fold unramified cover: `2g − 2 = 600·(1 − 1/2 − 1/4 − 1/5)` gives `g = 16`. -/
theorem cover_genus : (2 * 16 - 2 : ℚ) = 600 * (1 - 1 / 2 - 1 / 4 - 1 / 5) := by norm_num

end QOU.BringsSurface.BringG2OddTwist
