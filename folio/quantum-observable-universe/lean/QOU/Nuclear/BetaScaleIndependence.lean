/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.BraidGroup
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
# The factor `ħ_q` in `3c = ħ_q m_e` is a choice

Bean qou-78fk, `conj:beta-transfer-matrix-per-quark-scale`. No measured value appears here.

**Additive energies on braids.** An energy that adds along composition is a hom
`E : B_{n+1} → A` to an additive group. For `n ≥ 1` such homs are exactly `c · e(β)`, with
`e` the exponent sum (`energy_eq_smul_exponentSum`), and every `c ∈ A` occurs (`exists_energy`).
So the braid structure leaves one free scalar per crossing, and nothing in it ties that scalar
to `q`: for any unit `m` and any factor `f`, the scale `3c = f·m` is realised as soon as `3` is
invertible (`exists_scale`). In particular `f = 1 − q⁻¹`, `q − 1`, `(q − q⁻¹)/2` and `1` all
occur; the Hecke relations and the Markov trace constrain the braid group's image in the
algebra, not the values of a hom on the braid group.

**What `ħ_q` pairs with.** With `x = q⁻¹`, the Habiro factor `ħ_q = 1 − x` times the
`q`-logarithm `[k]_x = 1 + x + ⋯ + x^{k−1}` of `r = q^k` is `1 − x^k = 1 − r⁻¹`, a function of `r`
alone (`hbar_mul_qlog`), as `ln q · log_q r = ln r` is for the ordinary logarithm. The
conjecture pairs `ħ_q` with the ordinary `log_q r = k`. For `0 < x < 1` and `k ≥ 2`,
`k(1 − x) > 1 − x^k` (`hbar_mul_log_gt`), so that product is not a function of `r` alone; the
two pairings agree only at `k = 1` (`hbar_mul_log_one`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.BetaScaleIndependence

open QOU.MathlibExt.Braid

/-! ## Additive energies -/

section Energy

variable {A : Type*} [AddCommGroup A] {n : ℕ}

/-- The energy of a braid, written additively. -/
def en (E : BraidGroup n →* Multiplicative A) (β : BraidGroup n) : A :=
  Multiplicative.toAdd (E β)

theorem en_mul (E : BraidGroup n →* Multiplicative A) (β γ : BraidGroup n) :
    en E (β * γ) = en E β + en E γ := by simp [en]

theorem braid_rel {n : ℕ} (i : Fin n) (h : (i : ℕ) + 1 < n) :
    σ i * σ ⟨(i : ℕ) + 1, h⟩ * σ i = σ ⟨(i : ℕ) + 1, h⟩ * σ i * σ ⟨(i : ℕ) + 1, h⟩ := by
  apply PresentedGroup.mk_eq_mk_of_mul_inv_mem
  exact Or.inr ⟨i, h, rfl⟩

/-- **The braid relation forces one energy per crossing.** -/
theorem en_σ_eq (E : BraidGroup n →* Multiplicative A) (i j : Fin n) :
    en E (σ i) = en E (σ j) := by
  have step : ∀ (k : ℕ) (hk : k + 1 < n), en E (σ ⟨k + 1, hk⟩) = en E (σ ⟨k, by omega⟩) := by
    intro k hk
    have e := congrArg (en E) (braid_rel (n := n) ⟨k, by omega⟩ hk)
    simp only [en_mul] at e
    have : en E (σ ⟨k, by omega⟩) + en E (σ ⟨k + 1, hk⟩) + en E (σ ⟨k, by omega⟩) =
        en E (σ ⟨k, by omega⟩) + en E (σ ⟨k + 1, hk⟩) + en E (σ ⟨k + 1, hk⟩) := by
      rw [e]; abel
    exact (add_left_cancel this).symm
  have to0 : ∀ (k : ℕ) (hk : k < n), en E (σ ⟨k, hk⟩) = en E (σ ⟨0, by omega⟩) := by
    intro k
    induction k with
    | zero => intro hk; rfl
    | succ k ih => intro hk; rw [step k hk, ih]
  rw [show i = ⟨i, i.2⟩ from rfl, show j = ⟨j, j.2⟩ from rfl, to0 _ i.2, to0 _ j.2]

/-- **Every additive energy is a multiple of the exponent sum.** -/
theorem energy_eq_smul_exponentSum (E : BraidGroup n →* Multiplicative A) (i₀ : Fin n)
    (β : BraidGroup n) :
    en E β = Multiplicative.toAdd (exponentSum n β) • en E (σ i₀) := by
  set c := en E (σ i₀)
  let F : BraidGroup n →* Multiplicative A :=
    (AddMonoidHom.toMultiplicative (zmultiplesHom A c)).comp (exponentSum n)
  have hEF : E = F := by
    refine PresentedGroup.ext fun i => ?_
    show E (σ i) = F (σ i)
    simp only [F, MonoidHom.comp_apply, exponentSum_σ]
    apply Multiplicative.toAdd.injective
    show en E (σ i) = _
    rw [en_σ_eq E i i₀]
    simp [c]
  rw [hEF]
  simp [en, F]

/-- **Every energy per crossing occurs.** -/
theorem exists_energy (c : A) : ∃ E : BraidGroup n →* Multiplicative A, ∀ i, en E (σ i) = c :=
  ⟨(AddMonoidHom.toMultiplicative (zmultiplesHom A c)).comp (exponentSum n),
    fun i => by simp [en]⟩

end Energy

/-! ## No factor is forced -/

section Scale

variable {K : Type*} [CommRing K]

/-- **Every factor occurs.** If `3` is invertible, then for every `f` and `m` some additive
energy on braids has `3c = f·m`. -/
theorem exists_scale {n : ℕ} (three : Kˣ) (h3 : (three : K) = 3) (f m : K) :
    ∃ E : BraidGroup n →* Multiplicative K, ∀ i, 3 * en E (σ i) = f * m := by
  obtain ⟨E, hE⟩ := exists_energy (n := n) (↑three⁻¹ * (f * m))
  refine ⟨E, fun i => ?_⟩
  rw [hE, ← h3, ← mul_assoc, Units.mul_inv, one_mul]

/-- Two different factors cannot both hold for one energy and a unit `m`. -/
theorem scale_unique {n : ℕ} (E : BraidGroup n →* Multiplicative K) (i : Fin n) (f g : K)
    (m : Kˣ) (hf : 3 * en E (σ i) = f * m) (hg : 3 * en E (σ i) = g * m) : f = g := by
  have h : f * m = g * m := hf.symm.trans hg
  simpa using congrArg (· * (↑m⁻¹ : K)) h

end Scale

/-! ## What `ħ_q` pairs with -/

section Pairing

variable {K : Type*} [CommRing K]

/-- The `q`-logarithm `[k]_x = 1 + x + ⋯ + x^{k−1}` of `q^k`, with `x = q⁻¹`. -/
def qlog (x : K) (k : ℕ) : K := ∑ j ∈ Finset.range k, x ^ j

/-- **`ħ_q` times the `q`-logarithm of `r = q^k` is `1 − r⁻¹`.** -/
theorem hbar_mul_qlog (x : K) (k : ℕ) : (1 - x) * qlog x k = 1 - x ^ k :=
  mul_neg_geom_sum x k

/-- At one step the two pairings agree. -/
theorem hbar_mul_log_one (x : K) : (1 - x) * (1 : ℕ) = 1 - x ^ 1 := by simp

/-- **For two or more steps, `ħ_q` times the ordinary logarithm exceeds `1 − r⁻¹`.** -/
theorem hbar_mul_log_gt {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]
    (x : L) (hx0 : 0 < x) (hx1 : x < 1) (k : ℕ) (hk : 2 ≤ k) :
    1 - x ^ k < (1 - x) * k := by
  rw [← hbar_mul_qlog]
  apply mul_lt_mul_of_pos_left _ (by linarith)
  have hlt : ∀ j ∈ Finset.range k, x ^ j ≤ 1 := fun j _ => pow_le_one₀ hx0.le hx1.le
  have h1 : x ^ 1 < 1 := by simpa using hx1
  calc qlog x k = ∑ j ∈ Finset.range k, x ^ j := rfl
    _ < ∑ _j ∈ Finset.range k, (1 : L) :=
        Finset.sum_lt_sum hlt ⟨1, Finset.mem_range.2 (by omega), h1⟩
    _ = k := by simp

end Pairing

end QOU.Nuclear.BetaScaleIndependence
