import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.Submodule.Map

/-!
# QOU.StochasticMechanics.ReverseCrystal — the bar image of a crystal base

Lean side of [`prop:reverse-crystal-bar-image`](reverse-limit-q-to-infinity.md).
The three algebraic steps of the proof, stated for an abstract module `V` over a
commutative ring `R` with a ring automorphism `σ` (the bar map `q ↦ q⁻¹`) and an
additive, `σ`-semilinear map `ψ : V → V` (the bar involution of the module).

* `kashiwara_commute`: if `ψ` commutes with the divided powers `F^{(n)}` and with
  `E`, then it commutes with any Kashiwara operator `f̃` defined through
  `E`-string decompositions.
* `weight_preserved`: if `ψ ∘ K = K⁻¹ ∘ ψ` and `σ c * c = 1`, then `ψ` maps the
  `c`-eigenspace of `K` into itself: the bar image keeps weights.
* `smul_mem_image`: `ψ` carries a lattice `L` stable under `a ∈ A₀` to a set
  stable under `σ a`: an `A₀`-lattice becomes an `A_∞`-lattice.
-/

namespace QOU.StochasticMechanics.ReverseCrystal

open Finset

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- **Kashiwara operators commute with the bar involution.** `ft` is any
    function that sends `Σ F^{(n)} u_n` to `Σ G_n u_n` whenever every `u_n` is
    killed by `E`, where each `G_n` commutes with `ψ`; every vector has such a
    decomposition. `G n = F (n + 1)` gives `f̃`. (`ẽ` needs the decomposition
    restricted to non-zero terms and is not covered.) -/
theorem kashiwara_commute (F G : ℕ → V →+ V) (E : V →+ V) (ψ : V →+ V)
    (hF : ∀ n v, ψ (F n v) = F n (ψ v)) (hG : ∀ n v, ψ (G n v) = G n (ψ v))
    (hE : ∀ v, ψ (E v) = E (ψ v))
    (ft : V → V)
    (hft : ∀ (s : Finset ℕ) (u : ℕ → V), (∀ n ∈ s, E (u n) = 0) →
      ft (∑ n ∈ s, F n (u n)) = ∑ n ∈ s, G n (u n))
    (hdec : ∀ v, ∃ (s : Finset ℕ) (u : ℕ → V), (∀ n ∈ s, E (u n) = 0) ∧
      v = ∑ n ∈ s, F n (u n)) :
    ∀ v, ft (ψ v) = ψ (ft v) := by
  intro v
  obtain ⟨s, u, hu, rfl⟩ := hdec v
  have hu' : ∀ n ∈ s, E (ψ (u n)) = 0 := fun n hn => by rw [← hE, hu n hn, map_zero]
  have h1 : ψ (∑ n ∈ s, F n (u n)) = ∑ n ∈ s, F n (ψ (u n)) := by
    rw [map_sum]; exact sum_congr rfl fun n _ => hF n _
  rw [h1, hft s _ hu', hft s u hu, map_sum]
  exact sum_congr rfl fun n _ => (hG n _).symm

/-- **The bar image keeps weights.** If `ψ (K v) = K' (ψ v)` with `K ∘ K' = id`,
    `ψ` is `σ`-semilinear, and `σ c * c = 1`, then `K v = c • v` implies
    `K (ψ v) = c • ψ v`. -/
theorem weight_preserved (σ : R ≃+* R) (K K' : V →ₗ[R] V) (ψ : V →+ V)
    (hψ : ∀ (r : R) v, ψ (r • v) = σ r • ψ v)
    (hK : ∀ v, ψ (K v) = K' (ψ v)) (hKK' : ∀ v, K (K' v) = v)
    (c : R) (hc : σ c * c = 1) (v : V) (hv : K v = c • v) :
    K (ψ v) = c • ψ v := by
  have h : σ c • ψ v = K' (ψ v) := by rw [← hψ, ← hv, hK]
  have h2 : K (σ c • ψ v) = ψ v := by rw [h, hKK']
  rw [map_smul] at h2
  calc K (ψ v) = (c * σ c) • K (ψ v) := by rw [mul_comm, hc, one_smul]
    _ = c • (σ c • K (ψ v)) := by rw [mul_smul]
    _ = c • ψ v := by rw [h2]

/-- **The lattice goes to the opposite point.** If `L` is stable under `a`, its
    `ψ`-image is stable under `σ a`. -/
theorem smul_mem_image (σ : R ≃+* R) (ψ : V →+ V)
    (hψ : ∀ (r : R) v, ψ (r • v) = σ r • ψ v) (L : Set V) (a : R)
    (hL : ∀ x ∈ L, a • x ∈ L) : ∀ y ∈ ψ '' L, σ a • y ∈ ψ '' L := by
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨a • x, hL x hx, hψ a x⟩

end QOU.StochasticMechanics.ReverseCrystal
