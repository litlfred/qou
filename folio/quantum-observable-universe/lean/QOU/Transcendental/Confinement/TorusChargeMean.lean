import QOU.StandardModel.TorusPlaquetteCharge
import QOU.Transcendental.Confinement.CompactGaugeHaarModel

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The mean square of the plaquette charge, for any compact gauge group with a design

`TorusPlaquetteCharge` bounds two finite averages at each configuration of the links. A mean that
is invariant under multiplying the links turns them into a bound on the mean of `(Q + c)²` with
the weight `W`:

  `r¹² (L⁴ / 9) ⟨W⟩ ≤ ⟨W (Q + c)²⟩`   (`mean_charge_sq_ge`).

`f > 0` is the plaquette weight and `r` bounds its variation: `r f a ≤ f b`. Each configuration has
`L⁴ / 2` even sites, each gives `r⁶ / 6` times a squared norm, and that norm has mean at least
`(4 / 3) r⁶`.

Archimedean step: T3 `mean_charge_sq_ge`
-/

namespace QOU.Transcendental.Confinement.TorusChargeMean

open Finset UnitaryDesign
open QOU.StandardModel.TorusPlaquetteCharge
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A plaquette holonomy is a continuous function of the links. -/
def plC (L : ℕ) (p : Site L × Fin 3 × Bool) : C(Link L → G, G) :=
  ⟨fun U => pl U p, by
    have hl : ∀ l : Link L, Continuous fun U : Link L → G => U l := continuous_apply
    have h : ∀ y i j, Continuous fun U : Link L → G => plaq U y i j := fun y i j =>
      (((hl (y, i)).mul (hl (y + e L i, j))).mul (hl (y + e L j, i)).inv).mul (hl (y, j)).inv
    unfold pl; split_ifs <;> exact h _ _ _⟩

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A] {t : Trace A}
  {ρ : G →* A} {ι : Type*} [Fintype ι] [Nonempty ι]

section continuity

variable (t ρ) [TopologicalSpace A] [IsTopologicalRing A] [ContinuousStar A] [ContinuousSMul ℂ A]
  (hτ : Continuous t.τ) (hρ' : Continuous ρ) (L : ℕ)

/-- The field strength of a plaquette, as a continuous function of the links. -/
noncomputable def skewC (p : Site L × Fin 3 × Bool) : C(Link L → G, A) :=
  ⟨fun U => t.skew (ρ (pl U p)), by
    have h1 : Continuous fun U : Link L → G => ρ (pl U p) := hρ'.comp (plC L p).continuous
    have h2 : Continuous fun U : Link L → G => t.τ (ρ (pl U p)) := hτ.comp h1
    exact (h1.sub (continuous_star.comp h1)).sub
      (((h2.sub (Complex.continuous_conj.comp h2)).div_const 3).smul continuous_const)⟩

/-- The plaquette charge, as a continuous function of the links. -/
noncomputable def chargeC [NeZero L] : C(Link L → G, ℝ) :=
  ⟨fun U => charge t ρ U, by
    refine continuous_finset_sum _ fun y _ => continuous_finset_sum _ fun n _ => ?_
    exact continuous_const.mul (continuous_const.mul (Complex.continuous_re.comp (hτ.comp
      ((skewC t ρ hτ hρ' L (y, n, true)).continuous.mul
        (skewC t ρ hτ hρ' L (y, n, false)).continuous))))⟩

/-- The squared norm of the coefficient of a link, as a continuous function of the links. -/
noncomputable def coeffC (x : Site L) : C(Link L → G, ℝ) :=
  ⟨fun U => t.hs (coeff t ρ U x), by
    have hl : ∀ l : Link L, Continuous fun U : Link L → G => U l := continuous_apply
    have hC : Continuous fun U : Link L → G => coeff t ρ U x := by
      refine continuous_finset_sum _ fun n _ => ?_
      have h1 : Continuous fun U : Link L → G =>
          ρ (pl U (x, n, true)) * t.skew (ρ (pl U (x, n, false))) :=
        (hρ'.comp (plC L (x, n, true)).continuous).mul (skewC t ρ hτ hρ' L (x, n, false)).continuous
      have h2 : Continuous fun U : Link L → G => ρ (U (x, 0) * (pre U x n)⁻¹) :=
        hρ'.comp ((hl (x, 0)).mul ((hl (x - e L n.succ, 0)).mul
          (hl (x - e L n.succ + e L 0, n.succ))).inv)
      have h3 : Continuous fun U : Link L → G => ρ (U (x - e L n.succ, n.succ)) :=
        hρ'.comp (hl _)
      exact (h1.const_smul _).add
        (((h2.mul (skewC t ρ hτ hρ' L (x - e L n.succ, n, false)).continuous).mul h3).const_smul _)
    exact Complex.continuous_re.comp (hτ.comp ((continuous_star.comp hC).mul hC))⟩

/-- The weight, as a continuous function of the links. -/
noncomputable def weightC [NeZero L] (f : C(G, ℝ)) : C(Link L → G, ℝ) :=
  ⟨fun U => weight f U, continuous_finset_prod _ fun p _ => f.continuous.comp (plC L p).continuous⟩

end continuity

/-- **The mean square of the charge about any constant, uniformly in the volume.** -/
theorem mean_charge_sq_ge [TopologicalSpace A] [IsTopologicalRing A] [ContinuousStar A]
    [ContinuousSMul ℂ A] (hτ : Continuous t.τ) (hρ' : Continuous ρ) {L : ℕ} [NeZero L] (h2 : 2 ∣ L) (hL : 2 < L) (I : LinkMean (Link L) G)
    (hρ : ∀ a : G, star (ρ a) = ρ a⁻¹) (d : Design t ι) (g : ι → G) (hg : ∀ i, ρ (g i) = d.h i)
    (f : C(G, ℝ)) {r : ℝ} (hf : ∀ a, 0 < f a) (hr0 : 0 ≤ r) (hr1 : r ≤ 1)
    (hr : ∀ a b, r * f a ≤ f b) (c : ℝ) :
    r ^ 12 * ((L : ℝ) ^ 4 / 9) * I.mean (weightC L f) ≤
      I.mean (weightC L f * (chargeC t ρ hτ hρ' L + algebraMap ℝ C(Link L → G, ℝ) c) ^ 2) := by
  set W' : C(Link L → G, ℝ) := weightC L f with hW'
  set Q' : C(Link L → G, ℝ) :=
    (chargeC t ρ hτ hρ' L + algebraMap ℝ C(Link L → G, ℝ) c) ^ 2 with hQ'
  let N' : Site L → C(Link L → G, ℝ) := coeffC t ρ hτ hρ' L
  have hn : (0 : ℝ) < Fintype.card ι := Nat.cast_pos.2 Fintype.card_pos
  have hmono : ∀ F F' : C(Link L → G, ℝ), (∀ U, F U ≤ F' U) →
      I.mean F ≤ I.mean F' := fun F F' h => by
    have := I.nonneg (F' - F) fun U => sub_nonneg.2 (h U)
    rw [map_sub] at this; linarith
  -- one link: a lower bound for the coefficient
  have step2 : ∀ x : Site L, 4 / 3 * r ^ 6 * I.mean W' ≤ I.mean (W' * N' x) := by
    intro x
    let m : ι → Link L → G := fun i l => if l = (x + e L 2, 3) then g i else 1
    have h := hmono (algebraMap ℝ C(Link L → G, ℝ) (Fintype.card ι * (4 / 3 * r ^ 6)) * W')
      (∑ i, shift (m i) (W' * N' x)) (fun U => by
        have := sum_hs_coeff_ge ρ g U hρ hf hr0 hr1 hr d hg hL x
        rw [ContinuousMap.sum_apply]
        change (Fintype.card ι * (4 / 3 * r ^ 6)) * weight f U ≤
          ∑ i, weight f (m i * U) * t.hs (coeff t ρ (m i * U) x)
        refine le_trans (le_of_eq ?_) this
        ring)
    rw [I.smul, map_sum, sum_congr rfl fun i _ => I.shift_eq _ _, sum_const, card_univ,
      nsmul_eq_mul, mul_assoc] at h
    exact le_of_mul_le_mul_left h hn
  -- all even links
  have hK : (0 : ℝ) < Fintype.card (Even' h2 → ι) := Nat.cast_pos.2 Fintype.card_pos
  let M : C(Link L → G, ℝ) :=
    ∑ x : Even' h2, algebraMap ℝ C(Link L → G, ℝ) (r ^ 6 / 6) * N' x.1
  have step1 : I.mean (W' * M) ≤ I.mean (W' * Q') := by
    let m : (Even' h2 → ι) → Link L → G := fun k l =>
      if hl : par h2 l.1 = 0 ∧ l.2 = 0 then g (k ⟨l.1, hl.1⟩) else 1
    have hM : ∀ U, M U = ∑ x : Even' h2, r ^ 6 / 6 * t.hs (coeff t ρ U x.1) := fun U => by
      change (∑ x : Even' h2, algebraMap ℝ C(Link L → G, ℝ) (r ^ 6 / 6) * N' x.1) U = _
      rw [ContinuousMap.sum_apply]; rfl
    have h := hmono (∑ k, shift (m k) (W' * M)) (∑ k, shift (m k) (W' * Q')) (fun U => by
      have := sum_charge_sq_ge ρ h2 g U hρ hf hr0 hr d hg c
      rw [ContinuousMap.sum_apply, ContinuousMap.sum_apply]
      change ∑ k, weight f (m k * U) * M (m k * U) ≤
        ∑ k, weight f (m k * U) * (charge t ρ (m k * U) + c) ^ 2
      simp only [hM]
      exact this)
    rw [map_sum, map_sum, sum_congr rfl fun k _ => I.shift_eq _ _,
      sum_congr rfl fun k _ => I.shift_eq _ _, sum_const, sum_const, card_univ, nsmul_eq_mul,
      nsmul_eq_mul] at h
    exact le_of_mul_le_mul_left h hK
  refine le_trans ?_ step1
  have h4 : I.mean (W' * M) = ∑ x : Even' h2, r ^ 6 / 6 * I.mean (W' * N' x.1) := by
    rw [mul_sum, map_sum]
    exact sum_congr rfl fun x _ => by rw [mul_left_comm, I.smul]
  rw [h4]
  calc r ^ 12 * ((L : ℝ) ^ 4 / 9) * I.mean W'
      = ∑ _x : Even' h2, r ^ 6 / 6 * (4 / 3 * r ^ 6 * I.mean W') := by
        rw [sum_const, card_univ, nsmul_eq_mul, ← two_mul_card_even h2]; ring
    _ ≤ _ := sum_le_sum fun x _ => mul_le_mul_of_nonneg_left (step2 x.1) (by positivity)

end QOU.Transcendental.Confinement.TorusChargeMean
