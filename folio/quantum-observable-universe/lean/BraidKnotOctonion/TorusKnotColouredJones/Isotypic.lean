import BraidKnotOctonion.TorusKnotColouredJones.FullTwist
import Mathlib.LinearAlgebra.Trace

/-!
# Traces of module maps on the isotypic parts

Let `M` be a module of `U_q(sl₂)` whose identity is a sum of maps `M → V_{a_k} → M` (`p_k`, then `i_k`), and let `X` be a module
endomorphism of `M`. By Schur's lemma `p_k X i_k` is a scalar `ℓ_k(X)`.

* **`trace_hom`**: `tr (X T) = ∑_k ℓ_k(X) tr (T | V_{a_k})` when `T` commutes with the maps `i_k`.
* `amp c X`: the operator of `X` on the free module on the `k` with `a_k = c`; its trace is `∑_{a_k = c} ℓ_k(X)`.
* **`amp_pow`**: if `Y = X^m` is the scalar `r` on the images of `V_c`, then `amp c X ^ (m + 1) = r · amp c X`.

*Why.* `X i_l v_0 = ∑_{a_k = a_l} (p_k X i_l v_0)_0 · i_k v_0`, because `p_k X i_l v_0` is a highest weight vector. So the vectors
`i_k v_0` with `a_k = c` span a space stable under all `X`. ∎
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular Finset
open scoped TensorProduct

universe u

theorem trace_rankOne {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] R) (m : M) : LinearMap.trace R M (f.smulRight m) = f m := by
  have h := LinearMap.trace_eq_contract_apply (R := R) (M := M) (f ⊗ₜ[R] m)
  rw [contractLeft_apply] at h
  rw [← h]; congr 1

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1} {M : Type u} [AddCommGroup M] [Module R M]
  {ρ : WtRep hsi (Module.End R M)} {K : Type} [Fintype K] {a : K → ℕ} {i : ∀ k, V R (a k) →ₗ[R] M} {p : ∀ k, M →ₗ[R] V R (a k)}

/-- The coefficient of `X`. -/
noncomputable def lam (i : ∀ k, V R (a k) →ₗ[R] M) (p : ∀ k, M →ₗ[R] V R (a k)) (X : Module.End R M) (k l : K) : R :=
  p k (X (i l (vb (a l) 0))) 0

variable (hs : UnitGeneric s) (hi : ∀ k, IsWtHom (irrepWt hsi (a k)) ρ (i k)) (hp : ∀ k, IsWtHom ρ (irrepWt hsi (a k)) (p k))
  (h : ∑ k, i k ∘ₗ p k = LinearMap.id)

omit [Fintype K] in
include hs hi hp in
theorem hom_coef {X : Module.End R M} (hX : IsWtHom ρ ρ X) (k l : K) :
    p k (X (i l (vb (a l) 0))) = if a k = a l then lam i p X k l • vb (a k) 0 else 0 := by
  have hF := (hp k).comp (hX.comp (hi l))
  split_ifs with hkl
  · refine hw_irr hs (hsi := hsi) ?_
    have h1 := LinearMap.congr_fun hF.E (vb (a l) 0)
    rw [LinearMap.comp_apply, (irr_top (hsi := hsi) (a l)).1, map_zero] at h1
    exact h1.symm
  · exact LinearMap.congr_fun (schur_ne hs (fun e => hkl e.symm) hF) (vb (a l) 0)

omit [Fintype K] in
include hs hi hp in
theorem hom_diag {X : Module.End R M} (hX : IsWtHom ρ ρ X) (k : K) : p k ∘ₗ X ∘ₗ i k = lam i p X k k • LinearMap.id :=
  schur_eq hs ((hp k).comp (hX.comp (hi k)))

include h in
theorem sum_ip (m : M) : ∑ k, i k (p k m) = m := by
  have := LinearMap.congr_fun h m
  simpa only [LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.id_apply] using this

include hs hi hp h in
/-- **The trace of a map of modules**, against an operator `T` that commutes with the inclusions. -/
theorem trace_hom [Module.Free R M] [Module.Finite R M] {X : Module.End R M} (hX : IsWtHom ρ ρ X) {T : Module.End R M}
    {T' : ∀ c, Module.End R (V R c)} (hT : ∀ k, T ∘ₗ i k = i k ∘ₗ T' (a k)) :
    LinearMap.trace R M (X * T) = ∑ k, lam i p X k k * LinearMap.trace R (V R (a k)) (T' (a k)) := by
  have h1 : X * T = ∑ k, (X ∘ₗ i k) ∘ₗ (T' (a k) ∘ₗ p k) := by
    refine LinearMap.ext fun m => ?_
    rw [LinearMap.sum_apply, Module.End.mul_apply]
    conv_lhs => rw [← sum_ip h m, map_sum, map_sum]
    exact sum_congr rfl fun k _ => congrArg X (LinearMap.congr_fun (hT k) (p k m))
  rw [h1, map_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [LinearMap.trace_comp_comm', LinearMap.comp_assoc, hom_diag hs hi hp hX k, LinearMap.comp_smul, LinearMap.comp_id, map_smul,
      smul_eq_mul]

/-! ### The part of highest weight `c` -/

/-- The highest weight vectors `i_k v_0` with `a_k = c`. -/
noncomputable def topF (i : ∀ k, V R (a k) →ₗ[R] M) (c : ℕ) : (K → R) →ₗ[R] M :=
  ∑ l, (LinearMap.proj l : (K → R) →ₗ[R] R).smulRight (if a l = c then i l (vb (a l) 0) else 0)

/-- The coordinates at `v_0` of the `p_k m` with `a_k = c`. -/
noncomputable def topG (p : ∀ k, M →ₗ[R] V R (a k)) (c : ℕ) : M →ₗ[R] (K → R) :=
  LinearMap.pi fun k => if a k = c then LinearMap.proj 0 ∘ₗ p k else 0

theorem topF_apply (c : ℕ) (v : K → R) : topF i c v = ∑ l, v l • if a l = c then i l (vb (a l) 0) else 0 := by
  rw [topF, LinearMap.sum_apply]; rfl

omit [Fintype K] in
theorem topG_apply (c : ℕ) (m : M) (k : K) : topG p c m k = if a k = c then p k m 0 else 0 := by
  rw [topG, LinearMap.pi_apply]; split_ifs <;> rfl

/-- The operator of `X` on the part of highest weight `c`. -/
noncomputable def amp (i : ∀ k, V R (a k) →ₗ[R] M) (p : ∀ k, M →ₗ[R] V R (a k)) (c : ℕ) (X : Module.End R M) : Module.End R (K → R) :=
  topG p c ∘ₗ X ∘ₗ topF i c

include hs hi hp h in
theorem topF_topG {X : Module.End R M} (hX : IsWtHom ρ ρ X) (c : ℕ) (v : K → R) :
    topF i c (topG p c (X (topF i c v))) = X (topF i c v) := by
  have key : ∀ l, topF i c (topG p c (X (if a l = c then i l (vb (a l) 0) else 0))) = X (if a l = c then i l (vb (a l) 0) else 0) := by
    intro l
    by_cases hl : a l = c
    · rw [if_pos hl, topF_apply]
      conv_rhs => rw [← sum_ip h (X (i l (vb (a l) 0)))]
      refine sum_congr rfl fun k _ => ?_
      rw [topG_apply, hom_coef hs hi hp hX k l]
      by_cases hk : a k = c
      · rw [if_pos hk, if_pos hk, if_pos (hk.trans hl.symm), map_smul, Pi.smul_apply]
        rw [show (vb (a k) 0 : V R (a k)) 0 = 1 from Pi.single_eq_same (M := fun _ => R) 0 1, smul_eq_mul, mul_one]
      · rw [if_neg hk, if_neg (fun e : a k = a l => hk (e.trans hl)), map_zero, zero_smul]
    · rw [if_neg hl, map_zero, map_zero, map_zero]
  rw [topF_apply c v]
  simp only [map_sum, map_smul]
  exact sum_congr rfl fun l _ => congrArg _ (key l)

include hs hi hp h in
theorem amp_mul (X : Module.End R M) {Y : Module.End R M} (hY : IsWtHom ρ ρ Y) (c : ℕ) :
    amp i p c X * amp i p c Y = amp i p c (X * Y) :=
  LinearMap.ext fun v => congrArg (fun m => topG p c (X m)) (topF_topG hs hi hp h hY c v)

theorem isWtHom_pow {X : Module.End R M} (hX : IsWtHom ρ ρ X) : ∀ m, IsWtHom ρ ρ (X ^ m)
  | 0 => IsWtHom.id _
  | m + 1 => by rw [pow_succ]; exact (isWtHom_pow hX m).comp hX

include hs hi hp h in
theorem amp_pow' {X : Module.End R M} (hX : IsWtHom ρ ρ X) (c m : ℕ) : amp i p c X ^ (m + 1) = amp i p c (X ^ (m + 1)) := by
  induction m with
  | zero => rw [zero_add, pow_one, pow_one]
  | succ m ih => rw [pow_succ, ih, amp_mul hs hi hp h _ hX, ← pow_succ]

include hs hi hp h in
/-- If `X^m` is the scalar `r` on the images of `V_c`, then `B = amp c X` satisfies `B^{m+1} = r B`. -/
theorem amp_pow {X : Module.End R M} (hX : IsWtHom ρ ρ X) {c m : ℕ} {r : R} (hr : ∀ k, a k = c → (X ^ m) ∘ₗ i k = r • i k) :
    amp i p c X ^ (m + 1) = r • amp i p c X := by
  rw [amp_pow' hs hi hp h hX, pow_succ']
  refine LinearMap.ext fun v => ?_
  have h1 : (X ^ m) (topF i c v) = r • topF i c v := by
    rw [topF_apply, map_sum, smul_sum]
    refine sum_congr rfl fun l _ => ?_
    rw [map_smul, smul_comm]
    congr 1
    split_ifs with hl
    · exact LinearMap.congr_fun (hr l hl) _
    · rw [map_zero, smul_zero]
  change topG p c (X ((X ^ m) (topF i c v))) = r • topG p c (X (topF i c v))
  rw [h1, map_smul, map_smul]

theorem trace_amp (X : Module.End R M) (c : ℕ) :
    LinearMap.trace R (K → R) (amp i p c X) = ∑ k, if a k = c then lam i p X k k else 0 := by
  have h1 : amp i p c X = ∑ l, (LinearMap.proj l : (K → R) →ₗ[R] R).smulRight (topG p c (X (if a l = c then i l (vb (a l) 0) else 0))) := by
    refine LinearMap.ext fun v => ?_
    change topG p c (X (topF i c v)) = _
    rw [topF_apply, LinearMap.sum_apply, map_sum, map_sum]
    exact sum_congr rfl fun l _ => by rw [map_smul, map_smul]; rfl
  rw [h1, map_sum]
  refine sum_congr rfl fun l _ => ?_
  rw [trace_rankOne]
  change topG p c _ l = _
  rw [topG_apply]
  split_ifs with hl <;> rfl

end QOU.Mass.QuantumSl2.Alg
