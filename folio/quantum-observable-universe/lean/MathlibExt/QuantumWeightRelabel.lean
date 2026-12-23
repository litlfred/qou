import MathlibExt.QuantumWeightModule

/-!
# A weight module with the simple roots renamed

A permutation `e` of the simple roots that keeps the Cartan matrix and the numbers `d_i` turns a weight module `ρ` of `U_q(𝔤)` into the module in which
`E_i`, `F_i` act as `E_{e(i)}`, `F_{e(i)}` (`relabel`).

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QuantumWeight.QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ} {A 𝓔 : Type*} [CommRing A] [Ring 𝓔] [Algebra A 𝓔] {q : Aˣ}

/-- The module in which `E_i`, `F_i` act as `E_{e(i)}`, `F_{e(i)}`. -/
def relabel (ρ : QWt q a d 𝓔) (e : I ≃ I) (ha : ∀ i j, a (e i) (e j) = a i j) (hd : ∀ i, d (e i) = d i) : QWt q a d 𝓔 :=
  have hr : ∀ i (μ : I → ℤ), (μ + root a i) ∘ e.symm = μ ∘ e.symm + root a (e i) := fun i μ => funext fun j => by
    change μ (e.symm j) + a (e.symm j) i = μ (e.symm j) + a j (e i)
    rw [← ha (e.symm j) i, e.apply_symm_apply]
  have hr' : ∀ i (μ : I → ℤ), (μ - root a i) ∘ e.symm = μ ∘ e.symm - root a (e i) := fun i μ => funext fun j => by
    change μ (e.symm j) - a (e.symm j) i = μ (e.symm j) - a j (e i)
    rw [← ha (e.symm j) i, e.apply_symm_apply]
  { E := fun i => ρ.E (e i)
    F := fun i => ρ.F (e i)
    S := ρ.S.image fun μ => μ ∘ e
    P := fun μ => ρ.P (μ ∘ e.symm)
    P_mul := fun μ ν => by
      rw [ρ.P_mul]; exact if_congr (e.symm.surjective.injective_comp_right.eq_iff) rfl rfl
    P_sum := by
      rw [Finset.sum_image fun _ _ _ _ h => e.surjective.injective_comp_right h]
      simpa only [Function.comp_assoc, Equiv.self_comp_symm, Function.comp_id] using ρ.P_sum
    E_P := fun i μ => by rw [ρ.E_P, hr]
    F_P := fun i μ => by rw [ρ.F_P, hr']
    EF := fun i j μ => by
      rw [ρ.EF, hd, Function.comp_apply, e.symm_apply_apply]
      exact if_congr e.injective.eq_iff rfl rfl
    serre_E := fun i j h => by have := ρ.serre_E (e i) (e j) (e.injective.ne h); rwa [hd, ha] at this
    serre_F := fun i j h => by have := ρ.serre_F (e i) (e j) (e.injective.ne h); rwa [hd, ha] at this }

end QuantumWeight.QWt
