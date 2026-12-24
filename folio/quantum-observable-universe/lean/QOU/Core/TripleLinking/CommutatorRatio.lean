import QOU.Core.TripleLinking.CommutatorPairing
import Mathlib.Tactic.Abel

/-!
# Quotients of products in a group with a commutator pairing

Let `d` be additive on `C`, unchanged by conjugation, where `C` contains the commutators. If `x x₁⁻¹` and `y y₁⁻¹` are in `C`, then so is
`x^m y^n (x₁^m y₁^n)⁻¹`, and `d` takes the value `m d(x x₁⁻¹) + n d(y y₁⁻¹)` there (`IsCommDeg.ratio`).

-- Ref: [milnor1954] J. Milnor, *Link groups*; the associated central extension.
-/

set_option autoImplicit false

namespace QOU.TripleLinking.IsCommDeg

variable {P A : Type*} [Group P] [AddCommGroup A] {C : Subgroup P} {d : P → A} (h : IsCommDeg C d)

include h

lemma ratio_mul {g g' k k' : P} (hg : g * g'⁻¹ ∈ C) (hk : k * k'⁻¹ ∈ C) :
    g * k * (g' * k')⁻¹ ∈ C ∧ d (g * k * (g' * k')⁻¹) = d (g * g'⁻¹) + d (k * k'⁻¹) := by
  have e : g * k * (g' * k')⁻¹ = g * (k * k'⁻¹) * g⁻¹ * (g * g'⁻¹) := by group
  have m := h.conj_mem g hk
  rw [e]
  exact ⟨C.mul_mem m hg, by rw [h.mul m hg, h.conj _ hk, add_comm]⟩

lemma ratio_inv {g g' : P} (hg : g * g'⁻¹ ∈ C) : g⁻¹ * g'⁻¹⁻¹ ∈ C ∧ d (g⁻¹ * g'⁻¹⁻¹) = -d (g * g'⁻¹) := by
  have e : g⁻¹ * g'⁻¹⁻¹ = g⁻¹ * (g * g'⁻¹)⁻¹ * g⁻¹⁻¹ := by group
  rw [e]
  exact ⟨h.conj_mem _ (C.inv_mem hg), by rw [h.conj _ (C.inv_mem hg), h.inv hg]⟩

/-- The pairs with a quotient in `C`. -/
def ratioGroup : Subgroup (P × P) where
  carrier := {g | g.1 * g.2⁻¹ ∈ C}
  one_mem' := by simp
  mul_mem' := fun ha hb => (h.ratio_mul ha hb).1
  inv_mem' := fun ha => (h.ratio_inv ha).1

/-- The value of `d` at the quotient is a homomorphism. -/
def ratioHom : h.ratioGroup →* Multiplicative A :=
  MonoidHom.mk' (fun g => Multiplicative.ofAdd (d (g.1.1 * g.1.2⁻¹))) fun a b => congrArg _ (h.ratio_mul a.2 b.2).2

/-- **The value at a quotient of two products of powers.** -/
theorem ratio {x x' y y' : P} (hx : x * x'⁻¹ ∈ C) (hy : y * y'⁻¹ ∈ C) (m n : ℤ) :
    x ^ m * y ^ n * (x' ^ m * y' ^ n)⁻¹ ∈ C ∧ d (x ^ m * y ^ n * (x' ^ m * y' ^ n)⁻¹) = m • d (x * x'⁻¹) + n • d (y * y'⁻¹) := by
  let X : h.ratioGroup := ⟨(x, x'), hx⟩
  let Y : h.ratioGroup := ⟨(y, y'), hy⟩
  refine ⟨(X ^ m * Y ^ n).2, ?_⟩
  have e := congrArg Multiplicative.toAdd (map_mul h.ratioHom (X ^ m) (Y ^ n))
  rw [map_zpow, map_zpow] at e
  exact e

/-- **The composition law for two groups.** `T` takes the second group to the first. -/
theorem ratio_law {P' : Type*} [Group P'] (T : P' →* P) {x y W : P} {x' y' W' : P'} (hx : x * (T x')⁻¹ ∈ C) (hy : y * (T y')⁻¹ ∈ C) {m n : ℤ}
    (hW : W * (x ^ m * y ^ n)⁻¹ ∈ C) (hW' : T (W' * (x' ^ m * y' ^ n)⁻¹) ∈ C) :
    d (W * (T W')⁻¹) = d (W * (x ^ m * y ^ n)⁻¹) - d (T (W' * (x' ^ m * y' ^ n)⁻¹)) + (m • d (x * (T x')⁻¹) + n • d (y * (T y')⁻¹)) := by
  obtain ⟨m1, e1⟩ := h.ratio hx hy m n
  have g : W * (T W')⁻¹ = W * (x ^ m * y ^ n)⁻¹ * (x ^ m * y ^ n * (T x' ^ m * T y' ^ n)⁻¹) * (T (W' * (x' ^ m * y' ^ n)⁻¹))⁻¹ := by
    simp only [map_mul, map_inv, map_zpow]; group
  rw [g, h.mul (C.mul_mem hW m1) (C.inv_mem hW'), h.mul hW m1, h.inv hW', e1]
  abel

end QOU.TripleLinking.IsCommDeg
