/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.FormFibre.CubeRank
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.TensorProduct.Free
import Mathlib.Tactic.LinearCombination

/-!
# The rank of an idempotent in the algebra of two cups and two caps

Let `a 0, a 1 : P → W` and `b 0, b 1 : W → P` be linear maps with `a i ∘ b j` a scalar, and let `e = c + ∑ m i j (b i ∘ a j)` be
idempotent, with `c² = c`. Then the rank of `e` is `r * dim W` or `dim P - r * dim W` with `r ≤ 2` (`finrank_range`). Over a commutative
ring this holds for the rank of the image of `e` at every point of the spectrum (`finrank_baseChange_range`).
-/

set_option autoImplicit false

namespace MathlibExt.FactorIdempotent

open Module TensorProduct

section Data

variable {K W P : Type*} [CommRing K] [AddCommGroup W] [Module K W] [AddCommGroup P] [Module K P]

/-- The combination `∑ m i j (b i ∘ a j)`. -/
def comb (a : Fin 2 → P →ₗ[K] W) (b : Fin 2 → W →ₗ[K] P) (m : Fin 2 → Fin 2 → K) : P →ₗ[K] P :=
  ∑ i, ∑ j, m i j • (b i ∘ₗ a j)

theorem finrank_range_comb (hK : IsField K) [Module.Finite K W] {a : Fin 2 → P →ₗ[K] W} {b : Fin 2 → W →ₗ[K] P} {G : Fin 2 → Fin 2 → K}
    (hG : ∀ i j w, a i (b j w) = G i j • w) (m : Fin 2 → Fin 2 → K) (h : comb a b m ∘ₗ comb a b m = comb a b m) :
    ∃ r ≤ 2, finrank K (LinearMap.range (comb a b m)) = r * finrank K W := by
  let S : (Fin 2 → K) ⊗[K] W →ₗ[K] P := TensorProduct.lift (∑ i, (LinearMap.proj i : (Fin 2 → K) →ₗ[K] K).smulRight (b i))
  let R : P →ₗ[K] (Fin 2 → K) ⊗[K] W := ∑ i, (TensorProduct.mk K (Fin 2 → K) W (Pi.single i 1)) ∘ₗ (∑ j, m i j • a j)
  let g : (Fin 2 → K) →ₗ[K] Fin 2 → K := LinearMap.pi fun i => ∑ k, (∑ j, m i j * G j k) • (LinearMap.proj k : (Fin 2 → K) →ₗ[K] K)
  have hS : ∀ v w, S (v ⊗ₜ w) = v 0 • b 0 w + v 1 • b 1 w := fun v w => by
    simp [S, Fin.sum_univ_two]
  have hR : ∀ x, R x = (Pi.single 0 1 : Fin 2 → K) ⊗ₜ[K] (m 0 0 • a 0 x + m 0 1 • a 1 x) +
      (Pi.single 1 1 : Fin 2 → K) ⊗ₜ[K] (m 1 0 • a 0 x + m 1 1 • a 1 x) := fun x => by
    simp [R, Fin.sum_univ_two]
  have hSR : S ∘ₗ R = comb a b m := LinearMap.ext fun x => by
    rw [LinearMap.comp_apply, hR, map_add, hS, hS]
    simp [comb, Fin.sum_univ_two]
  have hRS : R ∘ₗ S = g.rTensor W := TensorProduct.ext' fun v w => by
    rw [LinearMap.comp_apply, hS, hR, LinearMap.rTensor_tmul]
    have hg : g v = (g v 0) • (Pi.single 0 1 : Fin 2 → K) + (g v 1) • (Pi.single 1 1 : Fin 2 → K) := by
      funext i; fin_cases i <;> simp
    rw [hg, add_tmul, smul_tmul, smul_tmul]
    congr 2
    all_goals
      simp only [map_add, map_smul, hG, g, LinearMap.pi_apply, Fin.sum_univ_two, LinearMap.add_apply, LinearMap.smul_apply,
        LinearMap.proj_apply, smul_eq_mul]
      module
  rw [← hSR] at h ⊢
  exact finrank_range_comp hK S R g hRS h

theorem finrank_range (hK : IsField K) [Module.Finite K W] [Module.Finite K P] {a : Fin 2 → P →ₗ[K] W} {b : Fin 2 → W →ₗ[K] P}
    {G : Fin 2 → Fin 2 → K} (hG : ∀ i j w, a i (b j w) = G i j • w) (m : Fin 2 → Fin 2 → K) {c : K} (hc : c * c = c) {e : P →ₗ[K] P}
    (he : e = c • LinearMap.id + comb a b m) (h : e ∘ₗ e = e) :
    ∃ r ≤ 2, finrank K (LinearMap.range e) = r * finrank K W ∨ finrank K (LinearMap.range e) + r * finrank K W = finrank K P := by
  letI := hK.toField
  haveI := hK.isDomain
  have hc' : c = 0 ∨ c = 1 := by
    rcases mul_eq_zero.1 (by linear_combination hc : c * (c - 1) = 0) with h0 | h0
    exacts [Or.inl h0, Or.inr (sub_eq_zero.1 h0)]
  rcases hc' with rfl | rfl
  · rw [zero_smul, zero_add] at he
    subst he
    obtain ⟨r, hr, h1⟩ := finrank_range_comb hK hG m h
    exact ⟨r, hr, Or.inl h1⟩
  · have hm : LinearMap.id - e = comb a b (-m) := by
      rw [he, one_smul]
      simp [comb, Fin.sum_univ_two]
      abel
    have h2 : (LinearMap.id - e) ∘ₗ (LinearMap.id - e) = LinearMap.id - e := by
      refine LinearMap.ext fun x => ?_
      have hx : e (e x) = e x := LinearMap.congr_fun h x
      simp [hx]
    rw [hm] at h2
    obtain ⟨r, hr, h1⟩ := finrank_range_comb hK hG (-m) h2
    refine ⟨r, hr, Or.inr ?_⟩
    rw [← h1, ← hm]
    have hk : LinearMap.range (LinearMap.id - e) = LinearMap.ker e := by
      ext x
      constructor
      · rintro ⟨y, rfl⟩
        rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.id_apply, map_sub]
        exact sub_eq_zero.2 (LinearMap.congr_fun h y).symm
      · intro hx
        exact ⟨x, by rw [LinearMap.sub_apply, LinearMap.mem_ker.1 hx, sub_zero]; rfl⟩
    rw [hk]
    exact LinearMap.finrank_range_add_finrank_ker e

end Data

section BaseChange

variable {K W P : Type*} [CommRing K] [AddCommGroup W] [Module K W] [AddCommGroup P] [Module K P]

/-- The image of an idempotent commutes with base change. -/
theorem finrank_baseChange_range (L : Type*) [CommRing L] [Algebra K L] {e : P →ₗ[K] P} (h : e ∘ₗ e = e) :
    finrank L (L ⊗[K] LinearMap.range e) = finrank L (LinearMap.range (e.baseChange L)) := by
  have h1 : e.rangeRestrict ∘ₗ (LinearMap.range e).subtype = LinearMap.id := LinearMap.ext fun x => by
    obtain ⟨_, y, rfl⟩ := x
    exact Subtype.ext (LinearMap.congr_fun h y)
  have h2 : (LinearMap.range e).subtype.baseChange L ∘ₗ e.rangeRestrict.baseChange L = e.baseChange L := by
    rw [← LinearMap.baseChange_comp, LinearMap.subtype_comp_codRestrict]
  have h3 : Function.LeftInverse (e.rangeRestrict.baseChange L) ((LinearMap.range e).subtype.baseChange L) := fun x => by
    rw [← LinearMap.comp_apply, ← LinearMap.baseChange_comp, h1, LinearMap.baseChange_id, LinearMap.id_apply]
  rw [← h2, LinearMap.range_comp_of_range_eq_top _ (LinearMap.range_eq_top.2 h3.surjective), LinearMap.finrank_range_of_inj h3.injective]

/-- **The rank at every point.** Over a commutative ring, for every ring map to a field. -/
theorem finrank_baseChange (L : Type*) [CommRing L] (hL : IsField L) [Algebra K L] [Module.Finite K W] [Module.Finite K P]
    {a : Fin 2 → P →ₗ[K] W} {b : Fin 2 → W →ₗ[K] P} {G : Fin 2 → Fin 2 → K} (hG : ∀ i j w, a i (b j w) = G i j • w)
    (m : Fin 2 → Fin 2 → K) {c : K} (hc : c * c = c) {e : P →ₗ[K] P} (he : e = c • LinearMap.id + comb a b m) (h : e ∘ₗ e = e) :
    ∃ r ≤ 2, finrank L (L ⊗[K] LinearMap.range e) = r * finrank L (L ⊗[K] W) ∨
      finrank L (L ⊗[K] LinearMap.range e) + r * finrank L (L ⊗[K] W) = finrank L (L ⊗[K] P) := by
  rw [finrank_baseChange_range L h]
  refine finrank_range hL (a := fun i => (a i).baseChange L) (b := fun i => (b i).baseChange L)
    (G := fun i j => algebraMap K L (G i j)) (fun i j w => ?_) (fun i j => algebraMap K L (m i j)) (c := algebraMap K L c)
    (by rw [← map_mul, hc]) ?_ (by rw [← LinearMap.baseChange_comp, h])
  · have h1 : a i ∘ₗ b j = G i j • LinearMap.id := LinearMap.ext (hG i j)
    rw [← LinearMap.comp_apply, ← LinearMap.baseChange_comp, h1, LinearMap.baseChange_smul, LinearMap.baseChange_id]
    exact (algebraMap_smul L (G i j) w).symm
  · refine LinearMap.ext fun x => ?_
    induction x using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | tmul l x =>
      rw [he]
      simp [comb, Fin.sum_univ_two, algebraMap_smul]

end BaseChange

end MathlibExt.FactorIdempotent
