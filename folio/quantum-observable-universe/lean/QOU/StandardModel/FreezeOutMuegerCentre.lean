/-
# Freeze-out as de-equivariantisation by the Müger centre (conjecture class)

Issue litlfred/qou#12647; preregistration
`docs/audits/2026-12-07-freeze-out-mueger-centre-preregistration.md`;
results `docs/audits/2026-12-07-freeze-out-mueger-centre.md`.

## What this file states

* `IsTransparent X`: the double braiding of `X` with every object is the
  identity. The transparent objects form the Müger centre `Z₂(C)`
  (Müger, Adv. Math. 150 (2000), arXiv:math/9812040).
* `MuegerReconstruction C`: the cited input of Deligne, *Catégories
  tensorielles* (Moscow Math. J. 2 (2002)) and Doplicher–Roberts (Invent.
  Math. 98 (1989)): the symmetric category `Z₂(C)` is `Rep(G, ε)` for a group
  `G` and a central `ε` with `ε² = 1`. Recorded as data, not proved.
* `FreezeOutIsMuegerDeequivariantisation C G_obs R`: the conjecture class.
  The observable-scale group `G_obs` is the group `R.G` read off the Müger
  centre. **No instance is asserted anywhere.**

## What this file proves (exact, sorry-free)

On the spin-label model of `C_V = ⟨V⟩` (twist `θ_j = ε^j x^{j(j+2)}`,
`x = q^{1/4}`, monodromy on `V_l ⊆ V_j ⊗ V_k` equal to `x^{monoExp j k l}`
by the balancing axiom):

* `monoExp_split`: the channels `V_{j±1} ⊆ V_j ⊗ V_1` have monodromy
  exponents differing by `4 (j + 1)`.
* `not_both_trivial_of_generic`: if `x` has no non-zero power equal to `1`
  (generic `q`), the two channels cannot both have trivial monodromy, so
  `V_j` (`j ≥ 1`) is not transparent and `Z₂(C_V) = Vec`. The
  de-equivariantisation by `Z₂(C_V)` is then the identity, with trivial group.
* `level_twist_trivial_iff`: at level `k` (`x` of order `4(k+2)`), the
  simple current `V_k` has `x^{k(k+2)} = 1` iff `4 ∣ k`: the symmetric
  subcategory `⟨V₀, V_k⟩` is Tannakian exactly when `k ≡ 0 (mod 4)`.
* `all_trivial_at_one`: at `x = 1` every monodromy is `1`, so
  `Z₂(C_V) = C_V`.

The identification of the monodromy with `x^{monoExp j k l}` is the balancing
axiom of a ribbon category (Kassel, GTM 155, ch. XIV); it is the hypothesis
of the spin-label model, not proved here.

`-- Ref: [leitner2026] quantum-observable-universe/appendix-standard-model/sm-gauge-truncation.md`
-/
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace QOU.StandardModel.FreezeOut

open CategoryTheory MonoidalCategory

universe v u w

section Category

variable (C : Type u) [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- `X` is transparent: its double braiding with every `Y` is the identity. -/
def IsTransparent (X : C) : Prop :=
  ∀ Y : C, (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y)

/-- Cited input (Deligne 2002; Doplicher–Roberts 1989): the symmetric Müger
centre of `C` is `Rep(G, ε)`. Recorded as data; nothing here proves that such
a reconstruction exists for the framework category. -/
structure MuegerReconstruction where
  /-- The group read off the Müger centre. -/
  G : Type w
  [grp : Group G]
  /-- The parity element: `ε = 1` for a Vec fibre functor, `ε ≠ 1` for sVec. -/
  ε : G
  ε_central : ∀ g : G, g * ε = ε * g
  ε_sq : ε * ε = 1
  /-- The fibre functor on objects: the underlying space of a transparent object. -/
  space : ∀ X : C, IsTransparent C X → Type w
  /-- The `G`-action on that space. -/
  act : ∀ (X : C) (hX : IsTransparent C X), G → space X hX → space X hX

attribute [instance] MuegerReconstruction.grp

/-- **Conjecture class (no instance).** Freeze-out is de-equivariantisation by
the Müger centre: the observable-scale group `G_obs` is the group that
Deligne / Doplicher–Roberts reconstruction attaches to `Z₂(C)`. -/
class FreezeOutIsMuegerDeequivariantisation (G_obs : Type w) [Group G_obs]
    (R : MuegerReconstruction.{v, u, w} C) : Prop where
  freeze_out : Nonempty (G_obs ≃* R.G)

end Category

section SpinLabel

/-- Twist exponent of `V_j` in units of `x = q^{1/4}`: `θ_j = ε^j x^{j(j+2)}`. -/
def twistExp (j : ℤ) : ℤ := j * (j + 2)

/-- Monodromy exponent on the channel `V_l ⊆ V_j ⊗ V_k`. The sign `ε^{l-j-k}`
is `1` because `l ≡ j + k (mod 2)`. -/
def monoExp (j k l : ℤ) : ℤ := twistExp l - twistExp j - twistExp k

/-- The channels `V_{j+1}` and `V_{j-1}` of `V_j ⊗ V_1` differ by `4 (j+1)`. -/
theorem monoExp_split (j : ℤ) :
    monoExp j 1 (j + 1) - monoExp j 1 (j - 1) = 4 * (j + 1) := by
  unfold monoExp twistExp; ring

/-- **Generic `q`: no `V_j` with `j ≥ 1` is transparent.** If no non-zero
power of `x` is `1`, the two channels of `V_j ⊗ V_1` cannot both carry
trivial monodromy. -/
theorem not_both_trivial_of_generic {G : Type*} [CommGroup G] (x : G)
    (hx : ∀ n : ℤ, n ≠ 0 → x ^ n ≠ 1) {j : ℤ} (hj : 1 ≤ j) :
    ¬ (x ^ monoExp j 1 (j + 1) = 1 ∧ x ^ monoExp j 1 (j - 1) = 1) := by
  rintro ⟨h1, h2⟩
  have hsub : x ^ (monoExp j 1 (j + 1) - monoExp j 1 (j - 1)) = 1 := by
    simp [zpow_sub, h1, h2]
  rw [monoExp_split] at hsub
  exact hx (4 * (j + 1)) (by omega) hsub

/-- **Level `k`: the simple current is Tannakian iff `4 ∣ k`.** For `k ≥ 0`,
`4 (k + 2)` divides `k (k + 2)` exactly when `4` divides `k`. -/
theorem level_twist_trivial_iff (k : ℕ) :
    4 * (k + 2) ∣ k * (k + 2) ↔ 4 ∣ k := by
  have hpos : 0 < k + 2 := by omega
  exact Nat.mul_dvd_mul_iff_right hpos

/-- The same statement for an element `x` of order exactly `4 (k + 2)`. -/
theorem level_twist_one_iff {G : Type*} [Monoid G] (x : G) (k : ℕ)
    (hord : orderOf x = 4 * (k + 2)) :
    x ^ (k * (k + 2)) = 1 ↔ 4 ∣ k := by
  rw [← level_twist_trivial_iff, ← hord]
  exact orderOf_dvd_iff_pow_eq_one.symm

/-- **`q → 1`: every monodromy is trivial**, so `Z₂(C_V) = C_V`. -/
theorem all_trivial_at_one {G : Type*} [Group G] (j k l : ℤ) :
    (1 : G) ^ monoExp j k l = 1 := one_zpow _

end SpinLabel

end QOU.StandardModel.FreezeOut
