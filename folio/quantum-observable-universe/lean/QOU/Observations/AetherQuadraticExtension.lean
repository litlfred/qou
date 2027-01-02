import Mathlib.RingTheory.AdjoinRoot
import MathlibExt.QStepBasic
import Mathlib.Tactic.ComputeDegree
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Intervals

/-!
# QOU.Observations.AetherQuadraticExtension — where `α_EM` lives

Stage `T2` style: a commutative ring, no ground field, no ordering, no measured value.

**Convention (owner ruling 2026-12-22).**  The canonical presentation takes `q` itself as the
root of `x² − δx + 1` (`QOU.Observations.CoulombVacuumRing`).  This file is the half-step
presentation: its base ring must contain the half-step loop value, written `δ` here, which is
the `ε = s + s⁻¹` of `CoulombVacuumRing` (with `ε² = δ_q + 2`).

Let `k` be a commutative ring containing that loop value `δ = s + s⁻¹`.  The aether ring is the quadratic extension `k_s = k[s]/(s² − δ s + 1)`,
modelled here as `AdjoinRoot (X² − C δ X + 1)`.  The bar involution sends `s` to `s̄ = δ − s`.

The assertions of the earlier (2026-12-21) half-step reading of "Where `α_EM` lives":

1. `s_mul_sbar`, `s_add_sbar`: a step followed by its bar image returns to `k`
   (product `1`, sum `δ`); so `s̄ = s⁻¹`.
2. `sbar_sq`: two steps in the same direction, `s⁻² = δ² − 1 − δ s`.
3. `coords_unique`, `exists_coords`: `{1, s}` is a `k`-basis of `k_s` (needs `Nontrivial k`).
4. `sbar_not_vacuum`: one step leaves `k`.  `sbar_sq_not_vacuum`: two same-direction steps
   leave `k` when `δ ≠ 0`.
5. `bar`, `bar_root`, `bar_bar`, `bar_fixed_iff`: the bar involution is a `k`-algebra
   involution and its fixed part is exactly `k`, when `δ` is a non-zero-divisor.
6. `qint_bar`, `qint_vacuum`: the `q`-integers `[n]_q` (with `q = s²`) are bar-invariant, so
   lie in `k`.
7. `alpha_not_vacuum`: in any `k_s`-algebra `L` into which `k_s` embeds (e.g. its fraction
   field), an `α` with `[9]_q [10]_q α = q⁻¹` is not in `k`.
8. `coulomb_vacuum_forces`: if moreover `α · h = κ` with `h, κ ∈ k`, then `h δ = 0`.  So with
   `ħ c` a non-zero-divisor of the vacuum ring, `κ = α ħ c` cannot hold with `κ` in `k`.
-/

set_option autoImplicit false

namespace QOU.Observations.AetherQuadraticExtension

open Polynomial

variable {k : Type*} [CommRing k] (δ : k)

/-- The minimal polynomial `X² − δ X + 1` of the half-step `s = q^{1/2}`. -/
noncomputable abbrev aetherPoly : k[X] := X ^ 2 - C δ * X + 1

/-- The aether ring `k_s = k[s]/(s² − δ s + 1)`. -/
abbrev Ks := AdjoinRoot (aetherPoly δ)

/-- The half-step `s`. -/
noncomputable abbrev s : Ks δ := AdjoinRoot.root (aetherPoly δ)

/-- The vacuum ring inside the aether ring. -/
noncomputable abbrev ι : k →+* Ks δ := algebraMap k (Ks δ)

/-- The bar image of a step, `s̄ = δ − s`. -/
noncomputable abbrev sbar : Ks δ := ι δ δ - s δ

theorem s_sq : s δ ^ 2 = ι δ δ * s δ - 1 := by
  have h := AdjoinRoot.eval₂_root (aetherPoly δ)
  simp only [aetherPoly, eval₂_add, eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C,
    eval₂_one] at h
  rw [← AdjoinRoot.algebraMap_eq] at h
  linear_combination h

/-- A step and its bar image: product `1`. -/
theorem s_mul_sbar : s δ * sbar δ = 1 := by
  linear_combination (-1 : Ks δ) * s_sq δ

/-- A step and its bar image: sum `δ`. -/
theorem s_add_sbar : s δ + sbar δ = ι δ δ := by ring

/-- Two steps in the same direction: `s⁻² = δ² − 1 − δ s`. -/
theorem sbar_sq : sbar δ ^ 2 = ι δ δ ^ 2 - 1 - ι δ δ * s δ := by
  linear_combination s_sq δ

theorem aetherPoly_monic [Nontrivial k] : (aetherPoly δ).Monic := by
  unfold aetherPoly; monicity!

theorem aetherPoly_natDegree [Nontrivial k] : (aetherPoly δ).natDegree = 2 := by
  unfold aetherPoly; compute_degree!

/-- `1, s` are linearly independent over `k`. -/
theorem coords_zero [Nontrivial k] (a b : k) (h : ι δ a + ι δ b * s δ = 0) :
    a = 0 ∧ b = 0 := by
  have hmk : ι δ a + ι δ b * s δ = AdjoinRoot.mk (aetherPoly δ) (C a + C b * X) := by
    simp [AdjoinRoot.mk_C, AdjoinRoot.mk_X, AdjoinRoot.algebraMap_eq]
  rw [hmk, AdjoinRoot.mk_eq_zero] at h
  have hg : (C a + C b * X : k[X]) = 0 := by
    by_contra hne
    have hdeg : (C a + C b * X : k[X]).natDegree < (aetherPoly δ).natDegree := by
      rw [aetherPoly_natDegree]
      have : (C a + C b * X : k[X]).natDegree ≤ 1 := by compute_degree
      omega
    exact (aetherPoly_monic δ).not_dvd_of_natDegree_lt hne hdeg h
  have h0 := congrArg (fun p : k[X] => p.coeff 0) hg
  have h1 := congrArg (fun p : k[X] => p.coeff 1) hg
  simp at h0 h1
  exact ⟨h0, h1⟩

/-- Coordinates in the basis `1, s` are unique. -/
theorem coords_unique [Nontrivial k] (a b c d : k)
    (h : ι δ a + ι δ b * s δ = ι δ c + ι δ d * s δ) : a = c ∧ b = d := by
  have h' : ι δ (a - c) + ι δ (b - d) * s δ = 0 := by
    rw [map_sub, map_sub]; linear_combination h
  obtain ⟨h1, h2⟩ := coords_zero δ _ _ h'
  exact ⟨sub_eq_zero.mp h1, sub_eq_zero.mp h2⟩

/-- Every element of `k_s` is `a + b s`. -/
theorem exists_coords (x : Ks δ) : ∃ a b : k, x = ι δ a + ι δ b * s δ := by
  induction x using AdjoinRoot.induction_on with
  | ih p =>
    rw [← AdjoinRoot.aeval_eq]
    induction p using Polynomial.induction_on with
    | C a => exact ⟨a, 0, by simp [AdjoinRoot.algebraMap_eq]⟩
    | add p r hp hr =>
      obtain ⟨a, b, hab⟩ := hp
      obtain ⟨c, d, hcd⟩ := hr
      exact ⟨a + c, b + d, by rw [map_add, hab, hcd, map_add, map_add]; ring⟩
    | monomial n a hn =>
      obtain ⟨c, d, hcd⟩ := hn
      refine ⟨-d, c + d * δ, ?_⟩
      have : aeval (s δ) (C a * X ^ (n + 1)) = aeval (s δ) (C a * X ^ n) * s δ := by
        simp [pow_succ, mul_assoc]
      rw [this, hcd, map_neg, map_add, map_mul]
      linear_combination (ι δ d) * s_sq δ

/-- One step leaves the vacuum ring. -/
theorem sbar_not_vacuum [Nontrivial k] (c : k) : sbar δ ≠ ι δ c := by
  intro h
  have h' : ι δ (δ - c) + ι δ (-1) * s δ = ι δ 0 + ι δ 0 * s δ := by
    simp only [map_sub, map_neg, map_one, map_zero]; linear_combination h
  exact one_ne_zero (neg_eq_zero.mp (coords_unique δ _ _ _ _ h').2)

/-- Two steps in the same direction leave the vacuum ring, when `δ ≠ 0`. -/
theorem sbar_sq_not_vacuum [Nontrivial k] (hδ : δ ≠ 0) (c : k) : sbar δ ^ 2 ≠ ι δ c := by
  intro h
  have h' : ι δ (δ ^ 2 - 1 - c) + ι δ (-δ) * s δ = ι δ 0 + ι δ 0 * s δ := by
    simp only [map_sub, map_neg, map_one, map_zero, map_pow]
    linear_combination h - sbar_sq δ
  exact hδ (neg_eq_zero.mp (coords_unique δ _ _ _ _ h').2)

theorem sbar_root : aeval (sbar δ) (aetherPoly δ) = 0 := by
  simp only [aetherPoly, map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C, map_one]
  linear_combination s_sq δ

/-- The bar involution `s ↦ s̄`, a `k`-algebra map. -/
noncomputable def bar : Ks δ →ₐ[k] Ks δ := AdjoinRoot.liftAlgHom (aetherPoly δ) (Algebra.ofId k (Ks δ)) (sbar δ) (sbar_root δ)

@[simp] theorem bar_root : bar δ (s δ) = sbar δ := AdjoinRoot.liftAlgHom_root _ _ _ _

@[simp] theorem bar_vacuum (a : k) : bar δ (ι δ a) = ι δ a := (bar δ).commutes a

@[simp] theorem bar_sbar : bar δ (sbar δ) = s δ := by
  simp only [sbar, map_sub, bar_vacuum, bar_root]; ring

/-- The bar map is an involution. -/
theorem bar_bar (x : Ks δ) : bar δ (bar δ x) = x := by
  have : (bar δ).comp (bar δ) = AlgHom.id k (Ks δ) :=
    AdjoinRoot.algHom_ext (by simp)
  exact congrArg (fun f : Ks δ →ₐ[k] Ks δ => f x) this

/-- The fixed part of the bar involution is the vacuum ring, when `δ` is a non-zero-divisor. -/
theorem bar_fixed_iff [Nontrivial k] (hreg : ∀ b : k, b * δ = 0 → b = 0) (x : Ks δ) :
    bar δ x = x ↔ ∃ c : k, x = ι δ c := by
  constructor
  · intro hx
    obtain ⟨a, b, rfl⟩ := exists_coords δ x
    refine ⟨a, ?_⟩
    have h' : ι δ (a + b * δ) + ι δ (-b) * s δ = ι δ a + ι δ b * s δ := by
      rw [← hx]; simp only [map_add, map_mul, map_neg, bar_vacuum, bar_root, sbar]; ring
    obtain ⟨h1, -⟩ := coords_unique δ _ _ _ _ h'
    have hb : b = 0 := hreg b (by linear_combination h1)
    simp [hb]
  · rintro ⟨c, rfl⟩; exact bar_vacuum δ c

/-- `q = s²` and `q⁻¹ = s̄²`. -/
noncomputable abbrev q : Ks δ := s δ ^ 2
noncomputable abbrev qinv : Ks δ := sbar δ ^ 2

theorem q_mul_qinv : q δ * qinv δ = 1 := by
  rw [q, qinv, ← mul_pow, s_mul_sbar, one_pow]

/-- `[n]_q` is bar-invariant. -/
theorem qint_bar (n : ℕ) : bar δ (QStep.qIntSym (q δ) (qinv δ) n) = QStep.qIntSym (q δ) (qinv δ) n := by
  have h := QStep.map_qIntSym (bar δ : Ks δ →+* Ks δ) (q δ) (qinv δ) n
  simp only [RingHom.coe_coe] at h
  rw [h, ← QStep.qIntSym_swap]
  simp [q, qinv]

/-- `[n]_q` lies in the vacuum ring. -/
theorem qint_vacuum [Nontrivial k] (hreg : ∀ b : k, b * δ = 0 → b = 0) (n : ℕ) :
    ∃ c : k, QStep.qIntSym (q δ) (qinv δ) n = ι δ c :=
  (bar_fixed_iff δ hreg _).mp (qint_bar δ n)

/-- `α_EM` is not a scalar of the vacuum ring: in any ring `L` into which `k_s` embeds, an `α`
with `[9]_q [10]_q α = q⁻¹` is not the image of an element of `k`. -/
theorem alpha_not_vacuum [Nontrivial k] (hδ : δ ≠ 0) (hreg : ∀ b : k, b * δ = 0 → b = 0)
    {L : Type*} [CommRing L] [Algebra (Ks δ) L]
    (hinj : Function.Injective (algebraMap (Ks δ) L)) (α : L)
    (hα : algebraMap (Ks δ) L (QStep.qIntSym (q δ) (qinv δ) 9 * QStep.qIntSym (q δ) (qinv δ) 10) * α = algebraMap (Ks δ) L (qinv δ))
    (a : k) : α ≠ algebraMap (Ks δ) L (ι δ a) := by
  intro h
  obtain ⟨b9, hb9⟩ := qint_vacuum δ hreg 9
  obtain ⟨b10, hb10⟩ := qint_vacuum δ hreg 10
  rw [h, ← map_mul, hb9, hb10, ← map_mul, ← map_mul] at hα
  exact sbar_sq_not_vacuum δ hδ _ (hinj hα).symm

/-- The Coulomb reading `κ = α h` with `h, κ` in the vacuum ring forces `h δ = 0`.  So when
`h = ħ c` and `δ` are non-zero-divisors of `k`, the coupling `κ = α ħ c` of a Coulomb balance
cannot lie in the vacuum ring. -/
theorem coulomb_vacuum_forces [Nontrivial k] (hreg : ∀ b : k, b * δ = 0 → b = 0)
    {L : Type*} [CommRing L] [Algebra (Ks δ) L]
    (hinj : Function.Injective (algebraMap (Ks δ) L)) (α : L)
    (hα : algebraMap (Ks δ) L (QStep.qIntSym (q δ) (qinv δ) 9 * QStep.qIntSym (q δ) (qinv δ) 10) * α = algebraMap (Ks δ) L (qinv δ))
    (h κ : k) (hκ : α * algebraMap (Ks δ) L (ι δ h) = algebraMap (Ks δ) L (ι δ κ)) :
    h * δ = 0 := by
  obtain ⟨b9, hb9⟩ := qint_vacuum δ hreg 9
  obtain ⟨b10, hb10⟩ := qint_vacuum δ hreg 10
  have hL : algebraMap (Ks δ) L (qinv δ * ι δ h) = algebraMap (Ks δ) L (ι δ (b9 * b10 * κ)) := by
    rw [map_mul, ← hα, hb9, hb10, map_mul, map_mul, map_mul, map_mul, map_mul, ← hκ]; ring
  have hK := hinj hL
  have h' : ι δ ((δ ^ 2 - 1) * h) + ι δ (-(δ * h)) * s δ
      = ι δ (b9 * b10 * κ) + ι δ 0 * s δ := by
    rw [← hK]
    simp only [qinv, sbar_sq, map_sub, map_neg, map_one, map_zero, map_pow, map_mul]
    ring
  have := (coords_unique δ _ _ _ _ h').2
  linear_combination -this

/-! ### The weak exchange `h = q − q⁻¹` -/

/-- `q + q⁻¹ = δ² − 2` lies in the vacuum ring. -/
theorem q_add_qinv : q δ + qinv δ = ι δ (δ ^ 2 - 2) := by
  simp only [q, qinv, map_sub, map_pow, map_ofNat]
  linear_combination s_sq δ + sbar_sq δ

/-- Coordinates of the weak exchange: `q − q⁻¹ = −δ² + 2δ s`. -/
theorem h_coords : q δ - qinv δ = ι δ (-δ ^ 2) + ι δ (2 * δ) * s δ := by
  simp only [q, qinv, map_neg, map_pow, map_mul, map_ofNat]
  linear_combination s_sq δ - sbar_sq δ

/-- The bar involution reverses the sign of the weak exchange. -/
theorem bar_h : bar δ (q δ - qinv δ) = -(q δ - qinv δ) := by
  simp only [q, qinv, sbar, map_sub, map_pow, bar_root, bar_vacuum]; ring

/-- The weak exchange is not in the vacuum ring when `2δ ≠ 0`. -/
theorem h_not_vacuum [Nontrivial k] (h2 : 2 * δ ≠ 0) (c : k) : q δ - qinv δ ≠ ι δ c := by
  intro hc
  rw [h_coords] at hc
  have h' : ι δ (-δ ^ 2) + ι δ (2 * δ) * s δ = ι δ c + ι δ 0 * s δ := by
    rw [hc, map_zero, zero_mul, add_zero]
  exact h2 (coords_unique δ _ _ _ _ h').2

/-- Its square, the round trip, lies in the vacuum ring: `(q − q⁻¹)² = δ⁴ − 4δ²`. -/
theorem h_sq_vacuum : (q δ - qinv δ) ^ 2 = ι δ (δ ^ 4 - 4 * δ ^ 2) := by
  have e : (q δ - qinv δ) ^ 2 = (q δ + qinv δ) ^ 2 - 4 * (q δ * qinv δ) := by ring
  rw [e, q_add_qinv, q_mul_qinv]
  simp only [map_sub, map_pow, map_mul, map_ofNat]; ring

/-! ### The open Coulomb gap (former item 4 of `rem:bohr-model-closure`, a conjecture until 2027-01-01; bean qou-okca)

Tracked as a named statement with no proof.  The Coulomb coefficient `κ` of the scale balance is
an element of the aether ring, and `ħ c` a scalar of the vacuum ring; the gap is that the aether
produce `κ` with `κ = α_EM ħ c` in a ring `L` into which `k_s` embeds.  This is the field
`coulomb` of `QOU.Observations.BohrModel.BohrScaleHypotheses`.  What is proved about it:
`coulombScaleGap_not_vacuum` (κ cannot be a vacuum-ring scalar) and `coulomb_round_trip`
(its round trip `κ κ̄` is `α ᾱ (ħ c)²`, which differs from `α² (ħ c)²` by `q²`). -/

/-- The Coulomb data of the balance: the coefficient `κ` in the aether ring and `ħ c` in the
vacuum ring. -/
structure CoulombData where
  κ : Ks δ
  hbarc : k

/-- **Open (the Coulomb gap).**  `κ = α ħ c` in `L`, for the `α` of `[9]_q[10]_q α = q⁻¹`. -/
def CoulombScaleGap {L : Type*} [CommRing L] [Algebra (Ks δ) L] (D : CoulombData δ) (α : L) :
    Prop :=
  algebraMap (Ks δ) L D.κ = α * algebraMap (Ks δ) L (ι δ D.hbarc)

/-- Any solution of the gap has `κ` outside the vacuum ring, when `ħ c δ ≠ 0`. -/
theorem coulombScaleGap_not_vacuum [Nontrivial k] (hreg : ∀ b : k, b * δ = 0 → b = 0)
    {L : Type*} [CommRing L] [Algebra (Ks δ) L]
    (hinj : Function.Injective (algebraMap (Ks δ) L)) (α : L)
    (hα : algebraMap (Ks δ) L (QStep.qIntSym (q δ) (qinv δ) 9 * QStep.qIntSym (q δ) (qinv δ) 10) * α = algebraMap (Ks δ) L (qinv δ))
    (D : CoulombData δ) (hD : CoulombScaleGap δ D α) (hne : D.hbarc * δ ≠ 0) (c : k) :
    D.κ ≠ ι δ c := by
  intro hc
  exact hne (coulomb_vacuum_forces δ hreg hinj α hα D.hbarc c (by rw [← hc]; exact hD.symm))

/-- The round trip under the bar (Wick-type) return: with `[9][10] α = q⁻¹` and
`[9][10] ᾱ = q`, `α² = q⁻² · α ᾱ` (after clearing `([9][10])²`).  So the bar round trip
`κ κ̄ = α ᾱ (ħ c)²` differs from `α² (ħ c)²` by exactly `q²`. -/
theorem alpha_sq_eq_qinv_sq_mul_norm {L : Type*} [CommRing L] [Algebra (Ks δ) L] (α αbar : L)
    (hα : algebraMap (Ks δ) L (QStep.qIntSym (q δ) (qinv δ) 9 * QStep.qIntSym (q δ) (qinv δ) 10) * α = algebraMap (Ks δ) L (qinv δ))
    (hαbar : algebraMap (Ks δ) L (QStep.qIntSym (q δ) (qinv δ) 9 * QStep.qIntSym (q δ) (qinv δ) 10) * αbar = algebraMap (Ks δ) L (q δ)) :
    algebraMap (Ks δ) L (QStep.qIntSym (q δ) (qinv δ) 9 * QStep.qIntSym (q δ) (qinv δ) 10) ^ 2 *
      (α ^ 2 - algebraMap (Ks δ) L (qinv δ) ^ 2 * (α * αbar)) = 0 := by
  set d := algebraMap (Ks δ) L (QStep.qIntSym (q δ) (qinv δ) 9 * QStep.qIntSym (q δ) (qinv δ) 10)
  set a := algebraMap (Ks δ) L (qinv δ)
  set b := algebraMap (Ks δ) L (q δ)
  have hab : a * b = 1 := by
    simp only [a, b, ← map_mul, mul_comm (qinv δ), q_mul_qinv, map_one]
  linear_combination (d * α + a - a ^ 2 * d * αbar) * hα - a ^ 3 * hαbar - a ^ 2 * hab

end QOU.Observations.AetherQuadraticExtension
