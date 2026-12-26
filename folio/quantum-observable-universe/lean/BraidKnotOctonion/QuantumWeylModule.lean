import BraidKnotOctonion.QuantumWeylOnMonomials
import MathlibExt.QuantumWeightIntertwiner

/-!
# Lusztig's operators on a weight module of `U_q(𝔤)`

`lusztigT ρ N i` acts on the weight `μ` by `Σ_{r,t < N} (−1)^j q_i^{j − rt} E_i^{(r)} F_i^{(j)} E_i^{(t)}`, `j = r + t + μ_i`. It does not depend
on `N` once `E_i^N = 0` (`lusztigT_stable`), and maps of modules commute with it (`lusztigT_intertwine`).

Base ring: any commutative ring.

-- Ref: [lusztig1993introduction] Lusztig, Introduction to Quantum Groups, §5.2.
-/

set_option autoImplicit false

namespace QuantumWeight.QWt

open QOU.Mass.QuantumSl2

variable {R : Type*} [CommRing R] {I : Type*} [DecidableEq I] [Fintype I] {q : Rˣ} {a : I → I → ℤ} {d : I → ℕ}

/-- The quantum Weyl group element on the weight `n`, for two elements `E`, `F` of an algebra. -/
noncomputable def wop {A : Type*} [Ring A] [Algebra R A] (q qi : R) (E F : A) (N : ℕ) (n : ℤ) : A :=
  ∑ i ∈ Finset.range N, ∑ k ∈ Finset.range N, if 0 ≤ (i : ℤ) + k + n then
    ((-q) ^ ((i : ℤ) + k + n).toNat * qi ^ (i * k)) • (divPow q qi E i * divPow q qi F ((i : ℤ) + k + n).toNat * divPow q qi E k) else 0

theorem weylOp_eq_wop {A : Type*} [Ring A] [Algebra R A] {q qi : R} (ρ : Alg.RepIn q qi A) (N : ℕ) (n : ℤ) :
    weylOp ρ N n = wop q qi ρ.E ρ.F N n := rfl

theorem wop_stable {A : Type*} [Ring A] [Algebra R A] {q qi : R} {E F : A} {N N' : ℕ} (h : E ^ N = 0) (hN : N ≤ N') (n : ℤ) :
    wop q qi E F N' n = wop q qi E F N n := by
  have h0 : ∀ r, N ≤ r → divPow q qi E r = 0 := fun r hr => by rw [divPow, pow_eq_zero_of_le hr h, smul_zero]
  have hs : Finset.range N ⊆ Finset.range N' := Finset.range_subset_range.2 hN
  symm
  refine (Finset.sum_congr rfl fun i _ => Finset.sum_subset hs fun k _ hk => ?_).trans (Finset.sum_subset hs fun i _ hi => ?_)
  · rw [h0 k (by simpa using hk), mul_zero, smul_zero, ite_self]
  · exact Finset.sum_eq_zero fun k _ => by rw [h0 i (by simpa using hi), zero_mul, zero_mul, smul_zero, ite_self]

/-- **Lusztig's operator `T_i`** on a weight module. -/
noncomputable def lusztigT {𝓔 : Type*} [Ring 𝓔] [Algebra R 𝓔] (ρ : QWt q a d 𝓔) (N : ℕ) (i : I) : 𝓔 :=
  ∑ μ ∈ ρ.S, wop ((q ^ d i : Rˣ) : R) (((q ^ d i)⁻¹ : Rˣ) : R) (ρ.E i) (ρ.F i) N (μ i) * ρ.P μ

theorem lusztigT_stable {𝓔 : Type*} [Ring 𝓔] [Algebra R 𝓔] (ρ : QWt q a d 𝓔) {N N' : ℕ} {i : I} (h : ρ.E i ^ N = 0) (hN : N ≤ N') :
    ρ.lusztigT N' i = ρ.lusztigT N i := Finset.sum_congr rfl fun μ _ => by rw [wop_stable h hN]

section Modules

variable {M M' : Type*} [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']

theorem wop_intertwine {q qi : R} {E F : Module.End R M} {E' F' : Module.End R M'} {f : M →ₗ[R] M'} (hE : ∀ x, f (E x) = E' (f x))
    (hF : ∀ x, f (F x) = F' (f x)) (N : ℕ) (n : ℤ) (x : M) : f (wop q qi E F N n x) = wop q qi E' F' N n (f x) := by
  have h : ∀ {X : Module.End R M} {X' : Module.End R M'}, (∀ x, f (X x) = X' (f x)) → ∀ r x, f (divPow q qi X r x) = divPow q qi X' r (f x) :=
    fun {X X'} hX r x => by
      have hp : ∀ r x, f ((X ^ r) x) = (X' ^ r) (f x) := fun r => by
        induction r with
        | zero => exact fun _ => rfl
        | succ r ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, hX]
      rw [divPow, divPow, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, hp]
  rw [wop, wop, LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  split_ifs
  · rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul, Module.End.mul_apply, Module.End.mul_apply, Module.End.mul_apply,
      Module.End.mul_apply, h hE, h hF, h hE]
  · rw [LinearMap.zero_apply, LinearMap.zero_apply, map_zero]

/-- On a vector of weight `μ`. -/
theorem lusztigT_weight (ρ : QWt q a d (Module.End R M)) (N : ℕ) (i : I) {μ : I → ℤ} {x : M} (hx : ρ.P μ x = x) :
    ρ.lusztigT N i x = wop ((q ^ d i : Rˣ) : R) (((q ^ d i)⁻¹ : Rˣ) : R) (ρ.E i) (ρ.F i) N (μ i) x := by
  have h : ∀ κ, ρ.P κ x = if κ = μ then x else 0 := fun κ => by
    have := LinearMap.congr_fun (ρ.P_mul κ μ) x
    rw [Module.End.mul_apply, hx] at this
    rw [this]; split_ifs with h
    · rw [h, hx]
    · rfl
  rw [lusztigT, LinearMap.sum_apply]
  by_cases hμ : μ ∈ ρ.S
  · rw [Finset.sum_eq_single_of_mem μ hμ fun κ _ hκ => by rw [Module.End.mul_apply, h, if_neg hκ, map_zero], Module.End.mul_apply, hx]
  · have h0 : x = 0 := by rw [← hx, ρ.P_eq_zero hμ]; rfl
    rw [h0, map_zero]
    exact Finset.sum_eq_zero fun κ _ => map_zero _

/-- **Maps of modules commute with `T_i`.** -/
theorem lusztigT_intertwine {ρ : QWt q a d (Module.End R M)} {σ : QWt q a d (Module.End R M')} {f : M →ₗ[R] M'} (hf : Intertwines ρ σ f)
    (N : ℕ) (i : I) (x : M) : f (ρ.lusztigT N i x) = σ.lusztigT N i (f x) := by
  refine ρ.weight_induction (p := fun x => f (ρ.lusztigT N i x) = σ.lusztigT N i (f x)) ?_ ?_ ?_ x
  · simp only [map_zero]
  · intro x y hx hy; simp only [map_add] at hx hy ⊢; rw [hx, hy]
  · intro μ x hx
    beta_reduce
    rw [lusztigT_weight ρ N i hx, lusztigT_weight σ N i (by rw [← hf.P, hx]), wop_intertwine (hf.E i) (hf.F i)]

end Modules

end QuantumWeight.QWt
