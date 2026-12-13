import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import QOU.Nuclear.MirrorPlacementSymmetry

/-!
# Charge symmetry of the strong readout without Schur's block form

Bean `qou-i9et`. `EdgeIsospinChannelSymmetry` derives `T_z ↦ −T_z` symmetry of the strong readout
from the block form `1 ⊗ M` on each isotypic part (Schur's lemma for the Jimbo representation),
which was checked only numerically. This file replaces that input by two standard facts and
proves one of them on its local piece.

1. `trace_eq_of_intertwiner`, `weightTrace_neg`: if a linear isomorphism `W_m ≃ W_{−m}`
   intertwines the operator on the two weight spaces, the two weight-space traces agree. For the
   `U_q(sl₂)` action on `(R²)^{⊗n}` the isomorphism is the lowering power `F^{m₂}`, which commutes
   with every element of the Hecke image because `Δ(F)` does.
2. `strongChargeSymmetric_of_intertwiner`: any strong readout built from such weight traces at
   `m₂ = n − z` is `StrongChargeSymmetric`.
3. `jimboR_comm_coprodE`, `jimboR_comm_coprodF`, `jimboR_comm_KK`: the two-strand Jimbo `Ř`
   commutes with `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F` and `K ⊗ K`, over any
   commutative ring with `q·q⁻¹ = 1` (the conventions of `computations/probes/edge_isospin_channels`).

## Named, not proved here

* Locality: extending (3) from two strands to `Ř_i` on `n` strands (the other sites are spectators).
* Bijectivity of `F^{m₂} : W_{m₂} → W_{−m₂}` (q-analogue of the `sl₂` hard-Lefschetz property;
  holds when `q` is not a root of unity, [kassel1995] Ch. VII, [jantzen2003] Ch. 2).

Generic commutative ring; no measured value; no `sorry`.

-- Ref: [jimbo1986] Lett. Math. Phys. 11 (1986) 247–252
-- Ref: [kassel1995] Ch. VI–VII
-/

namespace QOU.Nuclear.LoweringIntertwiner

open QOU.Nuclear.MirrorPlacement

section Trace

variable {R : Type*} [CommRing R]

/-- Intertwined operators have equal traces. -/
theorem trace_eq_of_intertwiner {M N : Type*} [AddCommGroup M] [Module R M] [Module.Free R M]
    [Module.Finite R M] [AddCommGroup N] [Module R N] [Module.Free R N] [Module.Finite R N]
    (X : M →ₗ[R] M) (Y : N →ₗ[R] N) (e : M ≃ₗ[R] N)
    (h : e.toLinearMap ∘ₗ X = Y ∘ₗ e.toLinearMap) :
    LinearMap.trace R M X = LinearMap.trace R N Y := by
  have hY : Y = e.conj X := by
    ext v
    have := congrArg (fun f => f (e.symm v)) h
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this
    simp [LinearEquiv.conj_apply, this]
  rw [hY, LinearMap.trace_conj']

variable {W : ℤ → Type*} [∀ m, AddCommGroup (W m)] [∀ m, Module R (W m)]
  [∀ m, Module.Free R (W m)] [∀ m, Module.Finite R (W m)]

/-- Weight-space trace of a family of operators on the weight spaces `W m` (`m = 2T_z`). -/
noncomputable def weightTrace (X : ∀ m, W m →ₗ[R] W m) (m : ℤ) : R :=
  LinearMap.trace R (W m) (X m)

/-- With an intertwining isomorphism `W_m ≃ W_{−m}` for every `m`, the weight trace is even. -/
theorem weightTrace_neg (X : ∀ m, W m →ₗ[R] W m) (low : ∀ m, W m ≃ₗ[R] W (-m))
    (hint : ∀ m, (low m).toLinearMap ∘ₗ X m = X (-m) ∘ₗ (low m).toLinearMap) (m : ℤ) :
    weightTrace X (-m) = weightTrace X m :=
  (trace_eq_of_intertwiner (X m) (X (-m)) (low m) (hint m)).symm

/-- Any strong readout built from weight traces of a numerator and a denominator family at
`m₂ = n − z`, each intertwined by lowering isomorphisms, is charge symmetric. -/
theorem strongChargeSymmetric_of_intertwiner {α : Type*} (g : ℕ → R → R → α)
    (XN XD : ∀ m, W m →ₗ[R] W m) (low : ∀ m, W m ≃ₗ[R] W (-m))
    (hN : ∀ m, (low m).toLinearMap ∘ₗ XN m = XN (-m) ∘ₗ (low m).toLinearMap)
    (hD : ∀ m, (low m).toLinearMap ∘ₗ XD m = XD (-m) ∘ₗ (low m).toLinearMap) :
    StrongChargeSymmetric
      (fun z n : ℕ => g (z + n) (weightTrace XN ((n : ℤ) - z)) (weightTrace XD ((n : ℤ) - z))) where
  symm z n := by
    have h : ((z : ℤ) - n) = -((n : ℤ) - z) := by ring
    rw [Nat.add_comm z n, h, weightTrace_neg XN low hN, weightTrace_neg XD low hD]

end Trace

section TwoStrand

variable {R : Type*} [CommRing R] (q qi : R)

/-- Jimbo `Ř` in the basis `(uu, ud, du, dd)`, `h = q − q⁻¹`. -/
def jimboR : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0; 0, 0, 1, 0; 0, 1, q - qi, 0; 0, 0, 0, q]

/-- `Δ(E) = E ⊗ K + 1 ⊗ E`, `E : d ↦ u`, `K = diag(q, q⁻¹)`. -/
def coprodE : Matrix (Fin 4) (Fin 4) R :=
  !![0, 1, q, 0; 0, 0, 0, qi; 0, 0, 0, 1; 0, 0, 0, 0]

/-- `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, `F : u ↦ d`. -/
def coprodF : Matrix (Fin 4) (Fin 4) R :=
  !![0, 0, 0, 0; qi, 0, 0, 0; 1, 0, 0, 0; 0, 1, q, 0]

/-- `K ⊗ K`. -/
def kk : Matrix (Fin 4) (Fin 4) R :=
  !![q * q, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, qi * qi]

theorem jimboR_comm_coprodE (hq : q * qi = 1) :
    jimboR q qi * coprodE q qi = coprodE q qi * jimboR q qi := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [jimboR, coprodE, Matrix.mul_apply, Fin.sum_univ_four] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem jimboR_comm_coprodF (hq : q * qi = 1) :
    jimboR q qi * coprodF q qi = coprodF q qi * jimboR q qi := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [jimboR, coprodF, Matrix.mul_apply, Fin.sum_univ_four] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

theorem jimboR_comm_KK : jimboR q qi * kk q qi = kk q qi * jimboR q qi := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [jimboR, kk, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

end TwoStrand

end QOU.Nuclear.LoweringIntertwiner
