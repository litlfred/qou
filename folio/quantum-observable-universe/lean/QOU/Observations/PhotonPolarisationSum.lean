import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.PhotonPolarisationSum — the transverse projector and its angular factor

Over a commutative ring:

* `conserved_sum`: for currents with `k·J = 0`, the exchange `−J₀J₀′ + Σ J_i J_i′` is the transverse sum
  `Σ_{ij} J_i (δ_ij − k_i k_j) J_j′` (`k₀ = 1`): the projector in the Bethe sum is forced.
* `average_projector`: an average that does not distinguish the `d` axes gives
  `d · ⟨J (1 − k_i²)⟩ = (d − 1) ⟨J⟩`, the factor `2/3` at `d = 3`.

No division, no `2` inverted. What is assumed, not proved: that the current is conserved. The count of
polarisations is `QOU.Observations.PhotonPolarisationCount`. No measured value.
-/

set_option autoImplicit false

namespace QOU.Observations.PhotonPolarisationSum

open Finset

variable {R : Type*} [CommRing R] {d : ℕ}

/-- **Current conservation gives the transverse projector.** With `k = (1, κ)` and `J₀ = Σ κ_i J_i`,
`−J₀J₀′ + Σ J_i J_i′ = Σ_{ij} J_i (δ_ij − κ_i κ_j) J_j′`. -/
theorem conserved_sum (κ J J' : Fin d → R) (J₀ J₀' : R)
    (h : J₀ = ∑ i, κ i * J i) (h' : J₀' = ∑ i, κ i * J' i) :
    -(J₀ * J₀') + ∑ i, J i * J' i
      = ∑ i, ∑ j, J i * ((if i = j then 1 else 0) - κ i * κ j) * J' j := by
  have e : ∀ i j, J i * ((if i = j then 1 else 0) - κ i * κ j) * J' j
      = (if i = j then J i * J' j else 0) - (κ i * J i) * (κ j * J' j) := by
    intro i j; split_ifs <;> ring
  simp only [e, sum_sub_distrib, sum_ite_eq, mem_univ, if_true, ← mul_sum, ← sum_mul]
  rw [h, h']; ring

/-- **The angular factor.** An additive average blind to the axes gives `(d − 1)/d`, cleared. -/
theorem average_projector {S : Type*} (avg : (S → R) →+ R) (w : S → R) (κ : Fin d → S → R)
    (hκ : ∀ s, ∑ i, κ i s ^ 2 = 1)
    (hsym : ∀ i j, avg (fun s => w s * (1 - κ i s ^ 2)) = avg (fun s => w s * (1 - κ j s ^ 2)))
    (i : Fin d) :
    (d : R) * avg (fun s => w s * (1 - κ i s ^ 2)) = (d : R) * avg w - avg w := by
  have h1 : ∑ j, avg (fun s => w s * (1 - κ j s ^ 2))
      = (d : R) * avg (fun s => w s * (1 - κ i s ^ 2)) := by
    rw [sum_congr rfl fun j _ => hsym j i, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  have h2 : ∑ j, (fun s => w s * (1 - κ j s ^ 2)) = d • w - w := by
    funext s
    rw [Pi.sub_apply, Pi.smul_apply]
    simp only [Finset.sum_apply, ← mul_sum, sum_sub_distrib, hκ, sum_const, card_univ,
      Fintype.card_fin, nsmul_eq_mul]
    ring
  rw [← h1, ← map_sum, h2, map_sub, map_nsmul, nsmul_eq_mul]

end QOU.Observations.PhotonPolarisationSum
