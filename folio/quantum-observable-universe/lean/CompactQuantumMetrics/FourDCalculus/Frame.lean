import CompactQuantumMetrics.FourDCalculus.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

set_option autoImplicit false

/-!
# Separating the two factors of `V ⊗ V`

`V ⊗ V = E₊ E₋ E₊ E₋`. The middle crossing `mid q⁻¹` carries it to `(E₊ E₊) ⊗ (E₋ E₋)`, and there
the action of `O_q(SL_2)` separates: `u 0 1` acts on the first pair, `u 1 0` on the second and
`u 1 1` is diagonal. In this frame Woronowicz's braiding is `cr ⊗ cri` (`sig_eq`).
-/

namespace QOU.FourDCalculus

open Finset QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- `a + cup cap` on the two middle strands. -/
def mid (a : R) : (V × V → R) →ₗ[R] (P × P → R) where
  toFun t := fun x => a * t x +
    cup q (x.1.2, x.2.1) * (t ((x.1.1, 𝟏), (𝟎, x.2.2)) - p * t ((x.1.1, 𝟎), (𝟏, x.2.2)))
  map_add' s t := by funext x; simp only [Pi.add_apply]; ring
  map_smul' c t := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem mid_apply (a : R) (t : V × V → R) (x : P × P) : mid q a t x = a * t x +
    cup q (x.1.2, x.2.1) * (t ((x.1.1, 𝟏), (𝟎, x.2.2)) - p * t ((x.1.1, 𝟎), (𝟏, x.2.2))) := rfl

theorem mid_mid (t : V × V → R) : mid q (q : R) (mid q p t) = t := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
  cases b <;> cases c <;> simp [mid_apply, cup] <;> grind

theorem mid_mid' (t : V × V → R) : mid q p (mid q (q : R) t) = t := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
  cases b <;> cases c <;> simp [mid_apply, cup] <;> grind

/-- `A + B (cup cap ⊗ 1) + C (1 ⊗ cup cap) + D (cup cap ⊗ cup cap)`. -/
def pairs (A B C D : R) : (P × P → R) →ₗ[R] (P × P → R) where
  toFun t := fun x => A * t x
    + B * (cup q x.1 * (t ((𝟏, 𝟎), x.2) - p * t ((𝟎, 𝟏), x.2)))
    + C * (cup q x.2 * (t (x.1, (𝟏, 𝟎)) - p * t (x.1, (𝟎, 𝟏))))
    + D * (cup q x.1 * cup q x.2 * ((t ((𝟏, 𝟎), (𝟏, 𝟎)) - p * t ((𝟎, 𝟏), (𝟏, 𝟎)))
        - p * (t ((𝟏, 𝟎), (𝟎, 𝟏)) - p * t ((𝟎, 𝟏), (𝟎, 𝟏)))))
  map_add' s t := by funext x; simp only [Pi.add_apply]; ring
  map_smul' c t := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem pairs_apply (A B C D : R) (t : P × P → R) (x : P × P) : pairs q A B C D t x = A * t x
    + B * (cup q x.1 * (t ((𝟏, 𝟎), x.2) - p * t ((𝟎, 𝟏), x.2)))
    + C * (cup q x.2 * (t (x.1, (𝟏, 𝟎)) - p * t (x.1, (𝟎, 𝟏))))
    + D * (cup q x.1 * cup q x.2 * ((t ((𝟏, 𝟎), (𝟏, 𝟎)) - p * t ((𝟎, 𝟏), (𝟏, 𝟎)))
        - p * (t ((𝟏, 𝟎), (𝟎, 𝟏)) - p * t ((𝟎, 𝟏), (𝟎, 𝟏))))) := rfl

/-- The operator on `V ⊗ V` given by `pairs` in the separated frame. -/
def tau (A B C D : R) : (V × V → R) →ₗ[R] (V × V → R) :=
  mid q (q : R) ∘ₗ pairs q A B C D ∘ₗ mid q p

/-- The action on `V ⊗ V`. -/
def actVV : Act R (V × V) := actT (actV q) (actV q)

/-- Number of strands in the state `e₁`. -/
def ones : P → ℤ
  | (𝟎, 𝟎) => 0
  | (𝟎, 𝟏) => 1
  | (𝟏, 𝟎) => 1
  | (𝟏, 𝟏) => 2

/-- Integer powers of `q` in `R`. -/
def pw (n : ℤ) : R := ((q ^ n : Rˣ) : R)

/-- Raising and lowering on a pair of strands. -/
def Fr (t : P → R) : P → R
  | (𝟎, 𝟎) => 0
  | (𝟎, 𝟏) => q * t (𝟎, 𝟎)
  | (𝟏, 𝟎) => t (𝟎, 𝟎)
  | (𝟏, 𝟏) => q * t (𝟎, 𝟏) + t (𝟏, 𝟎)

def Er (t : P → R) : P → R
  | (𝟎, 𝟎) => t (𝟎, 𝟏) + p * t (𝟏, 𝟎)
  | (𝟎, 𝟏) => t (𝟏, 𝟏)
  | (𝟏, 𝟎) => p * t (𝟏, 𝟏)
  | (𝟏, 𝟏) => 0

theorem pw_zero : pw q 0 = 1 := by simp [pw]
theorem pw_one : pw q 1 = (q : R) := by simp [pw]
theorem pw_two : pw q 2 = (q : R) ^ 2 := by
  simp only [pw]; norm_cast
theorem pw_neg_one : pw q (-1) = p := by simp [pw]
theorem pw_neg_two : pw q (-2) = p ^ 2 := by
  simp only [pw]; rw [zpow_neg]; norm_cast

theorem frame_act01 (t : P × P → R) (a b : P) :
    mid q p (actVV q 𝟎 𝟏 (mid q (q : R) t)) (a, b) =
      (q - p) * (pw q (-ones b) * Fr q (fun x => t (x, b)) a) := by
  have h : (q : R) * p = 1 := q.mul_inv
  obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp [mid_apply, cup, actVV, actT_apply, tmap_apply, actV_apply, Fr, ones, pw_zero,
      pw_neg_one, pw_neg_two] <;> grind

theorem frame_act10 (t : P × P → R) (a b : P) :
    mid q p (actVV q 𝟏 𝟎 (mid q (q : R) t)) (a, b) =
      (q - p) * (-(pw q (ones a) * Er q (fun x => t (a, x)) b)) := by
  have h : (q : R) * p = 1 := q.mul_inv
  obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp [mid_apply, cup, actVV, actT_apply, tmap_apply, actV_apply, Er, ones, pw_zero,
      pw_one, pw_two] <;> grind

theorem frame_act11 (t : P × P → R) (a b : P) :
    mid q p (actVV q 𝟏 𝟏 (mid q (q : R) t)) (a, b) = pw q (ones a - ones b) * t (a, b) := by
  have h : (q : R) * p = 1 := q.mul_inv
  obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp [mid_apply, cup, actVV, actT_apply, tmap_apply, actV_apply, ones, pw_zero, pw_one, pw_two,
      pw_neg_one, pw_neg_two] <;> grind

end QOU.FourDCalculus
