import QOU.MathlibExt.RiemannHurwitz.TransitiveCases
import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder60PowerSums
import QOU.MathlibExt.RiemannHurwitz.CyclicStabilizer

/-!
# Divisors of invariant differentials in genus 3

`E / k(w)` is a Galois extension of function fields with group `G`, and `L(δ)` is the space of
regular differentials (`cotraceDiv`).

* `card_dvd_of_fixed`: at a point with stabiliser `H_ν` the order of an `H`-invariant function is
  divisible by `|H_ν|`.
* `eq_zero_of_fixed`: if more than `2 g - 2` points have a nontrivial stabiliser in `H ≤ G`, then
  no regular differential except `0` is `H`-invariant.
* `quartic_line`: **in genus 3, if 8 points have a stabiliser of order 3, then the invariant quartic
  differentials form a line.** The divisor of such a differential has degree 16, and it is at least
  2
  at each of these 8 points, so it is twice their sum (`quartic_divisor`).

-- Ref: [reyes-carocca-2022] Reyes-Carocca, §4, Theorem 2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch.KleinFourQuartic

section divisibility

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

set_option maxHeartbeats 1000000 in
/-- **Orders of invariant functions.** At a point with stabiliser `H_ν`, the order of an
`H`-invariant function is divisible by `|H_ν|`. -/
theorem card_dvd_of_fixed (H : Subgroup (E ≃ₐ[k] E)) [Finite H] {f : E}
    (hf : ∀ σ ∈ H, σ f = f) (ν : curvePoints k E) : (Nat.card (stabilizer H ν) : ℤ) ∣ ν.1 f := by
  rcases eq_or_ne f 0 with h0 | h0
  · rw [h0, ν.2.2.1]; exact dvd_zero _
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  let F : IntermediateField k E := FixedPoints.intermediateField H
  haveI : Module.Finite F E := inferInstanceAs (Module.Finite (FixedPoints.subfield H E) E)
  haveI : IsGalois F E := inferInstanceAs (IsGalois (FixedPoints.subfield H E) E)
  have hH : ∀ σ : E ≃ₐ[k] E, σ ∈ H ↔ ∀ x : F, σ (algebraMap F E x) = algebraMap F E x := by
    intro σ
    constructor
    · intro hσ x
      exact x.2 ⟨σ, hσ⟩
    · intro h
      obtain ⟨τ, hτ⟩ := (FixedPoints.toAlgAut_bijective H E).2
        (AlgEquiv.ofRingEquiv (f := σ.toRingEquiv) h)
      have : σ = τ.1 := AlgEquiv.ext fun x => (DFunLike.congr_fun hτ x).symm
      rw [this]
      exact τ.2
  obtain ⟨x, hx⟩ : ∃ x : F, Transcendental k x := by
    by_contra h
    push_neg at h
    haveI : Algebra.IsAlgebraic k F := ⟨fun x => not_not.1 (h x)⟩
    haveI : Algebra.IsAlgebraic k E := Algebra.IsAlgebraic.trans k F E
    have hinj : Function.Injective (algebraMap k[X] E) := by
      rw [injective_iff_map_eq_zero]
      intro p hp
      by_contra h0
      exact algebraMap_poly_ne_zero h0 hp
    exact (transcendental_algebraMap_iff hinj).2 (transcendental_X k)
      (Algebra.IsAlgebraic.isAlgebraic _)
  haveI : Fact (Transcendental k x) := ⟨hx⟩
  haveI hxE : Fact (Transcendental k (x : E)) :=
    ⟨(transcendental_algebraMap_iff (algebraMap F E).injective).2 hx⟩
  let F' := Rebase k F x
  let E' := Rebase k E (x : E)
  haveI : FiniteDimensional (RatFunc k) E' := finiteDimensional_rebase (k := k) (x : E)
  haveI : FiniteDimensional (RatFunc k) F' := FiniteDimensional.left (RatFunc k) F' E'
  haveI : FiniteDimensional F' E' := inferInstanceAs (Module.Finite F E)
  haveI : IsGalois F' E' := inferInstanceAs (IsGalois F E)
  obtain ⟨P, hP⟩ := (toPoint_bijective (k := k) (E := E')).2 ν
  have hcard := fun (H' : Subgroup (Rebase k E (x : E) ≃ₐ[k] Rebase k E (x : E))) h =>
    card_stabilizer (k := k) (F := Rebase k F x) (H := H') h
  have h1 : Nat.card (stabilizer H ν) = placeIdx k F' E' (under k F' P) := hP ▸ hcard H hH P
  let f' : F' := (⟨f, fun σ => hf σ.1 σ.2⟩ : F)
  have hf' : f' ≠ 0 := fun h => h0 (congrArg (algebraMap F E) h)
  have h2 := pord_algebraMap (k := k) (F := F') (E := E') P hf'
  have h3 : ν.1 f = pord P (algebraMap F' E' f') := by rw [← hP]; rfl
  rw [h3, h2]
  change (Nat.card (stabilizer H ν) : ℤ) ∣ _
  exact Dvd.intro _ (by rw [← h1])

end divisibility

section degree

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F] [IsAlgClosed k]

/-- The coefficients of an effective divisor on a finite set add up to at most its degree. -/
theorem sum_le_deg {Q : Divisor (chart₁ k F) (chart₂ k F)} (hQ : 0 ≤ Q)
    (T : Finset (Place (chart₁ k F) (chart₂ k F))) : ∑ p ∈ T, dcoeff Q p ≤ deg k Q := by
  set f := (divEquiv k F).symm Q with hf
  have hQf : Q = divEquiv k F f := by rw [hf, AddEquiv.apply_symm_apply]
  have hfp : ∀ p, f p = dcoeff Q p := fun p => by rw [hQf, dcoeff_divEquiv]
  have h0 : ∀ p, 0 ≤ f p := fun p => by
    have := (dcoeff_le.1 hQ) p
    rw [dcoeff_zero'] at this
    rw [hfp]; exact this
  have h1 : deg k Q = ∑ p ∈ f.support, f p := by
    rw [hQf, deg_divEquiv, Finsupp.sum]
    exact Finset.sum_congr rfl fun p _ => by rw [placeDeg_eq_one, Nat.cast_one, mul_one]
  rw [h1]
  rw [Finset.sum_congr rfl fun p _ => (hfp p).symm, ← Finset.sum_filter_ne_zero]
  exact Finset.sum_le_sum_of_subset_of_nonneg
    (fun p hp => Finsupp.mem_support_iff.2 (Finset.mem_filter.1 hp).2) fun p _ _ => h0 p

/-- A function without zeros and poles is constant. -/
theorem const_of_pord {f : F} (hf0 : f ≠ 0) (h : ∀ P : Place (chart₁ k F) (chart₂ k F),
    pord P f = 0) : f ∈ Set.range (algebraMap k F) := by
  have hk := closed_of_isAlgClosed' (k := k) (F := F)
  have h1 : f ∈ L k F (0 : Divisor (chart₁ k F) (chart₂ k F)) := by
    rw [mem_L_iff_pord hf0]
    intro p
    rw [dcoeff_zero', h p, neg_zero]
  rw [L_zero_eq k F hk, Submodule.mem_span_singleton] at h1
  obtain ⟨c, hc⟩ := h1
  exact ⟨c, by rw [← hc, Algebra.smul_def, mul_one]⟩

end degree

section galois

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E] [IsGalois (RatFunc k) E]
  {G : Subgroup (E ≃ₐ[k] E)}
  (hH : ∀ σ : E ≃ₐ[k] E, σ ∈ G ↔
    ∀ x : RatFunc k, σ (algebraMap (RatFunc k) E x) = algebraMap (RatFunc k) E x)
  {ω₀ : Module.Dual k (RatFunc k)}
  {W₀ : Divisor (chart₁ k (RatFunc k)) (chart₂ k (RatFunc k))} (hω₀ : ω₀ ≠ 0)
  (hW₀ : ∀ D, ω₀ ∈ Ω k (RatFunc k) D ↔ D ≤ W₀)

include hω₀ hW₀

theorem deg_cotraceDiv : deg k (cotraceDiv k E W₀) = 2 * genus k E - 2 := by
  have hk := closed_of_isAlgClosed' (k := k) (F := E)
  obtain ⟨P₀⟩ := nonempty_place₁ k E
  have := deg_canonical _ (eulerChar_genus k E hk) (L_zero_eq k E hk) P₀
    (cotrace_ne_zero (E := E) hω₀) (cotrace_canonical hW₀)
  rw [this]; ring

/-- `L(δ)` has dimension `g`. -/
theorem finrank_L_cotraceDiv : Module.finrank k (L k E (cotraceDiv k E W₀)) = genus k E := by
  have hk := closed_of_isAlgClosed' (k := k) (F := E)
  obtain ⟨P₀⟩ := nonempty_place₁ k E
  obtain ⟨_, hH1, -⟩ := riemann k E (0 : Divisor (chart₁ k E) (chart₂ k E))
  have h := (LinearEquiv.ofBijective _ (toΩ_bijective _ (eulerChar_genus k E hk) (L_zero_eq k E hk)
    P₀ (cotrace_ne_zero (E := E) hω₀) (cotrace_canonical hW₀)
    (0 : Divisor (chart₁ k E) (chart₂ k E)))).finrank_eq
  rw [sub_zero, finrank_Ω] at h
  exact h

/-- The divisor `j δ + div f` of a function in `L(j δ)`. -/
theorem effective {f : E} (hf : f ≠ 0) {j : ℕ} (hj : f ∈ L k E (j • cotraceDiv k E W₀)) :
    ∃ Q : Divisor (chart₁ k E) (chart₂ k E), 0 ≤ Q ∧ deg k Q = j * (2 * genus k E - 2) ∧
      ∀ P, dcoeff Q P = j * dcoeff (cotraceDiv k E W₀) P + pord P f := by
  have hQP : ∀ P, dcoeff (j • cotraceDiv k E W₀ + -pdiv (chart₁ k E) (chart₂ k E) f) P =
      j * dcoeff (cotraceDiv k E W₀) P + pord P f := fun P => by
    rw [dcoeff_add', dcoeff_neg', dcoeff_nsmul, Plucker.dcoeff_pdiv, neg_neg]
  refine ⟨_, ?_, ?_, hQP⟩
  · rw [dcoeff_le]
    intro P
    rw [dcoeff_zero', hQP]
    have := (mem_L_iff_pord hf).1 hj P
    rw [dcoeff_nsmul] at this
    linarith
  · rw [deg_add, deg_neg, deg_nsmul', deg_pdiv k E hf, deg_cotraceDiv hω₀ hW₀]
    ring

include hH

/-- **Invariant differentials vanish at fixed points.** If more than `2 g - 2` points have a
nontrivial stabiliser in `H ≤ G`, then no `f ≠ 0` in `L(δ)` is fixed by `H`. -/
theorem eq_zero_of_fixed (H : Subgroup (E ≃ₐ[k] E)) [Finite G] (hHG : H ≤ G) {f : E}
    (hf : f ∈ L k E (cotraceDiv k E W₀)) (hfix : ∀ σ ∈ H, σ f = f) {S : Set (curvePoints k E)}
    (hS : ∀ ν ∈ S, stabilizer H ν ≠ ⊥) (hc : (2 * genus k E - 2 : ℤ) < S.ncard) : f = 0 := by
  by_contra h0
  haveI : Finite H := Finite.of_injective _ (Subgroup.inclusion_injective hHG)
  obtain ⟨Q, hQ, hd, hQP⟩ := effective hω₀ hW₀ h0 (j := 1) (by rwa [one_smul])
  have hT : ∀ P ∈ toPoint ⁻¹' S, 1 ≤ dcoeff Q P := fun P hP => by
    have h1 := card_dvd_of_fixed H hfix (toPoint P)
    have h2 : Nat.card (stabilizer H (toPoint P)) ∣ Nat.card (stabilizer G (toPoint P)) := by
      have hinj : Function.Injective (fun σ : stabilizer H (toPoint P) =>
          (⟨⟨σ.1.1, hHG σ.1.2⟩, σ.2⟩ : stabilizer G (toPoint P))) := fun σ τ h => by
        have := congrArg (fun x : stabilizer G (toPoint P) => x.1.1) h
        exact Subtype.ext (Subtype.ext this)
      let φ : stabilizer H (toPoint P) →* stabilizer G (toPoint P) :=
        { toFun := fun σ => ⟨⟨σ.1.1, hHG σ.1.2⟩, σ.2⟩
          map_one' := rfl
          map_mul' := fun _ _ => rfl }
      exact Subgroup.card_dvd_of_injective φ hinj
    rw [card_stabilizer hH P] at h2
    have h3 : Nat.card (stabilizer H (toPoint P)) ≠ 1 := fun h =>
      hS _ hP (Subgroup.card_eq_one.1 h)
    have h5 : dcoeff Q P = placeIdx k (RatFunc k) E (under k (RatFunc k) P) *
        (dcoeff W₀ (under k (RatFunc k) P) + 1) - 1 + pord P f := by
      rw [hQP, dcoeff_cotraceDiv, Nat.cast_one, one_mul]
    have h6 : (Nat.card (stabilizer H (toPoint P)) : ℤ) ∣ dcoeff Q P + 1 := by
      rw [h5]
      have e : (placeIdx k (RatFunc k) E (under k (RatFunc k) P) : ℤ) *
        (dcoeff W₀ (under k (RatFunc k) P) + 1) - 1 + pord P f + 1 =
        placeIdx k (RatFunc k) E (under k (RatFunc k) P) *
        (dcoeff W₀ (under k (RatFunc k) P) + 1) + pord P f := by ring
      rw [e]
      exact dvd_add (Dvd.dvd.mul_right (Int.natCast_dvd_natCast.2 h2) _) h1
    have h7 : 0 ≤ dcoeff Q P := by
      have := (dcoeff_le.1 hQ) P
      rwa [dcoeff_zero'] at this
    by_contra h8
    have h9 : dcoeff Q P = 0 := by omega
    rw [h9, zero_add] at h6
    have := Int.natCast_dvd_natCast.1 (by simpa using h6 : (_ : ℤ) ∣ ((1 : ℕ) : ℤ))
    exact h3 (Nat.dvd_one.1 this)
  have h1 := ncard_le_deg hQ hT
  have h2 : (toPoint ⁻¹' S).ncard = S.ncard :=
    Set.ncard_preimage_of_injective_subset_range (toPoint_bijective (k := k) (E := E)).1
      (fun ν _ => (toPoint_bijective (k := k) (E := E)).2 ν)
  rw [h2, hd] at h1
  push_cast at h1
  linarith

/-- In genus 3 with 8 points of stabiliser order 3, the divisor of an invariant quartic
differential is twice the sum of these points. -/
theorem quartic_divisor (hg : genus k E = 3)
    (h3 : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 3}.ncard = 8)
    {s : RatFunc k} (hs : s ≠ 0)
    (hj : algebraMap (RatFunc k) E s ∈ L k E (4 • cotraceDiv k E W₀))
    (P : Place (chart₁ k E) (chart₂ k E)) :
    4 * dcoeff (cotraceDiv k E W₀) P + pord P (algebraMap (RatFunc k) E s) =
      if Nat.card (stabilizer G (toPoint P)) = 3 then 2 else 0 := by
  have hs' : algebraMap (RatFunc k) E s ≠ 0 :=
    (_root_.map_ne_zero_iff _ (algebraMap (RatFunc k) E).injective).2 hs
  obtain ⟨Q, hQ, hd, hQP⟩ := effective hω₀ hW₀ hs' hj
  have hQ0 : ∀ P, 0 ≤ dcoeff Q P := fun P => by
    have := (dcoeff_le.1 hQ) P
    rwa [dcoeff_zero'] at this
  set S : Set (Place (chart₁ k E) (chart₂ k E)) :=
    {P | Nat.card (stabilizer G (toPoint P)) = 3} with hSdef
  have hSc : S.ncard = 8 := by
    rw [← h3]
    exact Set.ncard_preimage_of_injective_subset_range
      (s := {ν : curvePoints k E | Nat.card (stabilizer G ν) = 3})
      (toPoint_bijective (k := k) (E := E)).1
      (fun ν _ => (toPoint_bijective (k := k) (E := E)).2 ν)
  have hfin : S.Finite := Set.finite_of_ncard_ne_zero (by omega)
  have h2 : ∀ P ∈ S, 2 ≤ dcoeff Q P := fun P hP => by
    have hP' : Nat.card (stabilizer G (toPoint P)) = 3 := hP
    rw [card_stabilizer hH P] at hP'
    have h1 : dcoeff Q P = 3 * (4 * (dcoeff W₀ (under k (RatFunc k) P) + 1) +
        pord (under k (RatFunc k) P) s) - 4 := by
      rw [hQP, dcoeff_cotraceDiv, pord_algebraMap P hs, hP']
      push_cast
      ring
    have := hQ0 P
    omega
  have hcard : hfin.toFinset.card = 8 := by rw [← Set.ncard_eq_toFinset_card _ hfin, hSc]
  rw [hg] at hd
  norm_num at hd
  have e : 4 * dcoeff (cotraceDiv k E W₀) P + pord P (algebraMap (RatFunc k) E s) = dcoeff Q P := by
    rw [hQP]; norm_num
  rw [e]
  split_ifs with h
  · have hP : P ∈ hfin.toFinset := (Set.Finite.mem_toFinset hfin).2 h
    have h4 := sum_le_deg hQ hfin.toFinset
    have h5 : ∀ p ∈ hfin.toFinset, 0 ≤ dcoeff Q p - 2 := fun p hp => by
      have := h2 p ((Set.Finite.mem_toFinset hfin).1 hp)
      omega
    have h6 : ∑ p ∈ hfin.toFinset, (dcoeff Q p - 2) ≤ 0 := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, hcard, nsmul_eq_mul]
      norm_num
      omega
    have h7 := (Finset.sum_eq_zero_iff_of_nonneg h5).1 (le_antisymm h6 (Finset.sum_nonneg h5)) P hP
    omega
  · have hP : P ∉ hfin.toFinset := fun hP => h ((Set.Finite.mem_toFinset hfin).1 hP)
    have h4 := sum_le_deg hQ (Finset.cons P hfin.toFinset hP)
    rw [Finset.sum_cons, hd] at h4
    have h5 : (hfin.toFinset.card : ℤ) * 2 ≤ ∑ p ∈ hfin.toFinset, dcoeff Q p := by
      rw [← nsmul_eq_mul]
      exact Finset.card_nsmul_le_sum _ _ _ fun p hp => h2 p ((Set.Finite.mem_toFinset hfin).1 hp)
    rw [hcard] at h5
    have := hQ0 P
    norm_num at h5
    omega

/-- **Invariant quartic differentials form a line.** -/
theorem quartic_line (hg : genus k E = 3)
    (h3 : {ν : curvePoints k E | Nat.card (stabilizer G ν) = 3}.ncard = 8) {s₁ s₂ : RatFunc k}
    (hj₁ : algebraMap (RatFunc k) E s₁ ∈ L k E (4 • cotraceDiv k E W₀))
    (hj₂ : algebraMap (RatFunc k) E s₂ ∈ L k E (4 • cotraceDiv k E W₀)) :
    ∃ α β : k, (α ≠ 0 ∨ β ≠ 0) ∧ algebraMap k E α * algebraMap (RatFunc k) E s₁ +
      algebraMap k E β * algebraMap (RatFunc k) E s₂ = 0 := by
  by_cases h1 : s₁ = 0
  · exact ⟨1, 0, .inl one_ne_zero, by simp [h1]⟩
  by_cases h2 : s₂ = 0
  · exact ⟨0, 1, .inr one_ne_zero, by simp [h2]⟩
  have hne : ∀ {s : RatFunc k}, s ≠ 0 → algebraMap (RatFunc k) E s ≠ 0 := fun hs =>
    (_root_.map_ne_zero_iff _ (algebraMap (RatFunc k) E).injective).2 hs
  obtain ⟨c, hc⟩ := const_of_pord (k := k) (div_ne_zero (hne h1) (hne h2)) fun P => by
    have e1 := quartic_divisor hH hω₀ hW₀ hg h3 h1 hj₁ P
    have e2 := quartic_divisor hH hω₀ hW₀ hg h3 h2 hj₂ P
    have hν := isNormVal_pord P
    rw [div_eq_mul_inv, hν.mul _ _ (hne h1) (inv_ne_zero (hne h2)), hν.inv (hne h2)]
    linarith
  refine ⟨1, -c, .inl one_ne_zero, ?_⟩
  rw [map_neg, hc, map_one]
  have := hne h2
  rw [neg_mul, div_mul_cancel₀ _ this]
  ring

end galois

end RiemannRoch.KleinFourQuartic
