import QOU.MathlibExt.RiemannHurwitz.CyclicCover

/-!
# Curves with a function of degree 2 have few Weierstrass points

`ncard_weierstrass_le`: let `E = k(w, s)` be the function field of a curve of genus `g ≥ 1` over an
algebraically closed field of characteristic zero, with `w` transcendental and `s² = b s + c` for
some `b, c ∈ k(w)`. Then the curve has at most `2 g + 2` Weierstrass points.

Proof. `E / k(w)` has degree 2: degree 1 would give genus 0. So it is Galois, and its nontrivial
automorphism `t` has a quotient of genus 0. It fixes all Weierstrass points, and by Riemann–Hurwitz
it has `2 g + 2` fixed points.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- A quadratic extension in characteristic 0 has an involution with the base as fixed field. -/
theorem exists_involution [CharZero k] (K : IntermediateField k E) {s : E} (hs : s ∉ K) {b c : E}
    (hb : b ∈ K) (hc : c ∈ K) (hrel : s ^ 2 = b * s + c) (hgen : K ⊔ IntermediateField.adjoin k {s} = ⊤) :
    ∃ t : E ≃ₐ[k] E, orderOf t = 2 ∧ (∀ f ∈ K, t f = f) ∧ ∀ f, t f = f → f ∈ K := by
  haveI : CharZero K := charZero_of_injective_algebraMap (algebraMap k K).injective
  have hint : IsIntegral K s := by
    refine ⟨X ^ 2 - (C (⟨b, hb⟩ : K) * X + C (⟨c, hc⟩ : K)), ?_, ?_⟩
    · monicity!
    · simp only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_add, eval₂_mul, eval₂_C]
      exact sub_eq_zero.2 hrel
  have htop : IntermediateField.adjoin K {s} = ⊤ := by
    have hle : K ⊔ IntermediateField.adjoin k {s} ≤
        (IntermediateField.adjoin K {s}).restrictScalars k := by
      refine sup_le (fun f hf => ?_) (IntermediateField.adjoin_simple_le_iff.2 ?_)
      · exact (IntermediateField.adjoin K {s}).algebraMap_mem ⟨f, hf⟩
      · exact IntermediateField.mem_adjoin_simple_self K s
    rw [eq_top_iff]
    intro f _
    exact hle (hgen ▸ IntermediateField.mem_top)
  have hdeg : (minpoly K s).natDegree ≤ 2 := by
    have h1 : aeval s (X ^ 2 - (C (⟨b, hb⟩ : K) * X + C (⟨c, hc⟩ : K))) = 0 := by
      simp only [map_sub, map_pow, aeval_X, map_add, map_mul, aeval_C]
      exact sub_eq_zero.2 hrel
    have h2 : (X ^ 2 - (C (⟨b, hb⟩ : K) * X + C (⟨c, hc⟩ : K))).Monic := by monicity!
    have h3 := natDegree_le_of_dvd (minpoly.dvd K s h1) h2.ne_zero
    refine h3.trans ?_
    compute_degree
  have hfr : Module.finrank K E = (minpoly K s).natDegree := by
    rw [← IntermediateField.adjoin.finrank hint, htop, IntermediateField.finrank_top']
  haveI : FiniteDimensional K E := by
    have := IntermediateField.adjoin.finiteDimensional hint
    rw [htop] at this
    exact Module.Finite.equiv (IntermediateField.topEquiv (F := K) (E := E)).toLinearEquiv
  have h2 : Module.finrank K E = 2 := by
    refine le_antisymm (hfr ▸ hdeg) ?_
    by_contra h
    have h1 : Module.finrank K E = 1 := by
      have : 0 < Module.finrank K E := Module.finrank_pos
      omega
    have h3 := (finrank_eq_one_iff_of_nonzero' (1 : E) one_ne_zero).1 h1 s
    obtain ⟨a, ha⟩ := h3
    rw [Algebra.smul_def, mul_one] at ha
    exact hs (ha ▸ a.2)
  haveI : Algebra.IsQuadraticExtension K E := ⟨h2⟩
  haveI : IsGalois K E := inferInstance
  have hcard : Nat.card (E ≃ₐ[K] E) = 2 := by rw [IsGalois.card_aut_eq_finrank, h2]
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  haveI : Finite (E ≃ₐ[K] E) := Nat.finite_of_card_ne_zero (by omega)
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' (G := E ≃ₐ[K] E) 2 (by rw [hcard])
  have hall : ∀ τ : E ≃ₐ[K] E, τ = 1 ∨ τ = t := fun τ => by
    have h4 : Subgroup.zpowers t = ⊤ :=
      Subgroup.eq_top_of_card_eq _ (by rw [Nat.card_zpowers, ht, hcard])
    have h5 : τ ∈ Subgroup.zpowers t := h4 ▸ Subgroup.mem_top τ
    obtain ⟨j, hj⟩ := (isOfFinOrder_of_finite t).mem_powers_iff_mem_zpowers.2 h5
    obtain ⟨i, hi, rfl⟩ : ∃ i < 2, t ^ i = τ :=
      ⟨j % 2, Nat.mod_lt _ two_pos, by rw [← ht, pow_mod_orderOf]; exact hj⟩
    interval_cases i
    · exact .inl (pow_zero t)
    · exact .inr (pow_one t)
  refine ⟨t.restrictScalars k, ?_, fun f hf => t.commutes ⟨f, hf⟩, fun f hf => ?_⟩
  · refine orderOf_eq_prime ?_ fun h => ?_
    · have h6 : t ^ 2 = 1 := ht ▸ pow_orderOf_eq_one t
      ext f
      have := DFunLike.congr_fun h6 f
      rw [pow_two] at this ⊢
      exact this
    · have : t = 1 := AlgEquiv.ext fun f => DFunLike.congr_fun h f
      rw [this, orderOf_one] at ht
      omega
  · obtain ⟨a, ha⟩ := (IsGalois.mem_range_algebraMap_iff_fixed (F := K) f).2 fun τ => by
      rcases hall τ with rfl | rfl
      · rfl
      · exact hf
    exact ha ▸ a.2

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- **A function of degree 2 gives an involution with a quotient of genus 0.** -/
theorem exists_hyperelliptic (hg : genus k E ≠ 0) {w s b c : E} (hw : Transcendental k w)
    (hb : b ∈ IntermediateField.adjoin k {w}) (hc : c ∈ IntermediateField.adjoin k {w})
    (hrel : s ^ 2 = b * s + c) (hgen : IntermediateField.adjoin k {w, s} = ⊤) :
    ∃ t : E ≃ₐ[k] E, orderOf t = 2 ∧
      IsQuotientGenus k (Subgroup.zpowers t) (genus k E) 0 ∧
      (fixedBy (curvePoints k E) t).Finite ∧ fixCount t = 2 * genus k E + 2 := by
  have hgen' : IntermediateField.adjoin k {w} ⊔ IntermediateField.adjoin k {s} = ⊤ := by
    rw [← IntermediateField.adjoin_union, Set.singleton_union, hgen]
  have hs : s ∉ IntermediateField.adjoin k {w} := fun hs => by
    have h1 : IntermediateField.adjoin k {w} = ⊤ := by
      rw [← hgen', left_eq_sup]
      exact IntermediateField.adjoin_simple_le_iff.2 hs
    have h2 : IsRational k w := ⟨hw, h1⟩
    exact hg (genus_rational h2).1
  obtain ⟨t, ht, h1, h2⟩ := exists_involution _ hs hb hc hrel hgen'
  obtain ⟨g', hq, h3, h4⟩ := hurwitz_powers (k := k) (by norm_num) ht
  have h8 : t w = w := h1 w (IntermediateField.mem_adjoin_simple_self k w)
  have h9 : ∀ f : E, (∀ σ ∈ Subgroup.zpowers t, σ f = f) →
      f ∈ IntermediateField.adjoin k {w} := fun f hf => h2 f (hf t (Subgroup.mem_zpowers t))
  have h5 : g' = 0 := hq.rational w hw (mem_zpowers_fix h8) h9
  have h6 := h3 1 (by simp)
  rw [pow_one] at h6
  simp only [show Finset.Ico 1 2 = {1} from rfl, Finset.sum_singleton, pow_one, h5] at h4
  push_cast at h4
  exact ⟨t, ht, h5 ▸ hq, h6, by omega⟩

/-- **A curve with a function of degree 2 has at most `2 g + 2` Weierstrass points.** -/
theorem ncard_weierstrass_le (hg : genus k E ≠ 0) {w s b c : E} (hw : Transcendental k w)
    (hb : b ∈ IntermediateField.adjoin k {w}) (hc : c ∈ IntermediateField.adjoin k {w})
    (hrel : s ^ 2 = b * s + c) (hgen : IntermediateField.adjoin k {w, s} = ⊤) :
    (weierstrassSet k E (genus k E)).ncard ≤ 2 * genus k E + 2 := by
  obtain ⟨t, ht, -, -, h4⟩ := exists_hyperelliptic hg hw hb hc hrel hgen
  by_contra hW
  push_neg at hW
  obtain ⟨-, g'', h6, h7⟩ := hurwitz_involution ht hW
  rw [h4] at h7
  push_cast at h7
  omega

end RiemannRoch
