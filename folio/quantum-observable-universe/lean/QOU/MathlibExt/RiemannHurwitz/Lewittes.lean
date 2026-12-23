import QOU.MathlibExt.RiemannHurwitz.RamifiedOrders
import QOU.MathlibExt.RiemannHurwitz.TransitiveWeierstrass

/-!
# The genus of the quotient by automorphisms that fix a point

Let `E / F` be a Galois extension of function fields of degree `m` over an algebraically closed
field of characteristic zero, and `P` a place of `E` that all automorphisms fix.

* `exists_trace`: a function `f` with its only pole at `P`, of order `m j`, has trace in `F` with
  its only pole at the place under `P`, of order `j`.
* `genus_eq_div`: if `P` is not a Weierstrass point, the genus of `F` is `⌊g / m⌋`, with `g` the
  genus of `E`.

Proof of the second. The orders of the poles at `P` of functions without other poles are `0` and
all numbers `≥ g + 1`. By the first, `n ≥ 1` is such an order for `F` exactly when `m n ≥ g + 1`.
So the gaps of `F` at the place under `P` are `1, …, ⌊g / m⌋`, and their number is the genus.

-- Ref: [lewittes-1963] Lewittes, Automorphisms of compact Riemann surfaces, 1963.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain

namespace RiemannRoch

section poles

variable {k : Type*} [Field k] [IsAlgClosed k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- `n` is the order of the pole at `p` of a function with no other pole. -/
def IsPoleOrder (p : Place (chart₁ k F) (chart₂ k F)) (n : ℕ) : Prop :=
  ∃ f : F, f ≠ 0 ∧ pord p f = -n ∧ ∀ q, q ≠ p → 0 ≤ pord q f

theorem mem_L_pointDiv {p : Place (chart₁ k F) (chart₂ k F)} {n : ℤ} {f : F} (hf : f ≠ 0) :
    f ∈ L k F (pointDiv k F p n) ↔ -n ≤ pord p f ∧ ∀ q, q ≠ p → 0 ≤ pord q f := by
  rw [mem_L_iff_pord hf]
  constructor
  · intro h
    refine ⟨by simpa [pointDiv, dcoeff_divEquiv] using h p, fun q hq => ?_⟩
    have := h q
    rwa [pointDiv, dcoeff_divEquiv, Finsupp.single_eq_of_ne hq, neg_zero] at this
  · rintro ⟨h1, h2⟩ q
    rw [pointDiv, dcoeff_divEquiv]
    by_cases hq : q = p
    · rw [hq, Finsupp.single_eq_same]; exact h1
    · rw [Finsupp.single_eq_of_ne hq, neg_zero]
      exact h2 q hq

/-- `n` is a gap exactly when it is not the order of a pole. -/
theorem gap_iff (p : Place (chart₁ k F) (chart₂ k F)) {n : ℕ} (hn : 1 ≤ n) :
    Module.finrank k (L k F (pointDiv k F p n)) =
      Module.finrank k (L k F (pointDiv k F p ((n - 1 : ℕ) : ℤ))) ↔ ¬ IsPoleOrder p n := by
  have hle : pointDiv k F p ((n - 1 : ℕ) : ℤ) ≤ pointDiv k F p n := pointDiv_mono p (by omega)
  haveI : FiniteDimensional k (L k F (pointDiv k F p n)) := (riemann k F _).1
  constructor
  · rintro h ⟨f, hf, h1, h2⟩
    have e := Submodule.eq_of_le_of_finrank_eq (L_mono hle) h.symm
    have hm : f ∈ L k F (pointDiv k F p n) := (mem_L_pointDiv hf).2 ⟨h1.ge, h2⟩
    rw [← e] at hm
    have := ((mem_L_pointDiv hf).1 hm).1
    omega
  · intro h
    have e : L k F (pointDiv k F p n) = L k F (pointDiv k F p ((n - 1 : ℕ) : ℤ)) := by
      refine le_antisymm (fun f hm => ?_) (L_mono hle)
      by_cases hf : f = 0
      · rw [hf]; exact zero_mem _
      obtain ⟨h1, h2⟩ := (mem_L_pointDiv hf).1 hm
      refine (mem_L_pointDiv hf).2 ⟨?_, h2⟩
      by_contra h3
      exact h ⟨f, hf, by omega, h2⟩
    rw [e]

/-- At a point that is not a Weierstrass point all numbers above the genus are orders of poles. -/
theorem isPoleOrder_of_not_isWeierstrass {p : Place (chart₁ k F) (chart₂ k F)}
    (hp : ¬ IsWeierstrass k F p) {n : ℕ} (hn : 1 ≤ n) : IsPoleOrder p n ↔ genus k F < n := by
  classical
  have hcl : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := mem_range_of_isAlgClosed
  have hdeg := placeDeg_eq_one (k := k) p
  have h1 : ∀ m : ℕ, 1 ≤ m → m ≤ genus k F → ¬ IsPoleOrder p m := by
    rintro m hm hmg ⟨f, hf, h1, h2⟩
    apply hp
    rw [isWeierstrass_iff hcl (fun P Q h => place_unique fun x _ => congrFun h x)]
    refine ⟨f, ?_, by omega, fun ν' hν' hne => ?_⟩
    · rintro ⟨c, rfl⟩
      have := pord_const' p c (fun h => hf (by rw [h, map_zero]))
      omega
    · obtain ⟨q, rfl⟩ := mem_curvePoints_iff.1 hν'
      exact h2 q fun h => hne (by rw [h])
  refine ⟨fun h => ?_, fun h => ?_⟩
  · by_contra h2
    exact h1 n hn (by omega) h
  by_contra h3
  have h4 := (gap_iff p hn).2 h3
  rcases le_or_gt n (2 * genus k F - 1) with h5 | h5
  · have h2 := card_gaps (k := k) (F := F) hcl hdeg
    have hsub : insert n (Finset.Icc 1 (genus k F)) ⊆
        (Finset.Icc 1 (2 * genus k F - 1)).filter fun n : ℕ =>
          Module.finrank k (L k F (pointDiv k F p n)) =
            Module.finrank k (L k F (pointDiv k F p ((n - 1 : ℕ) : ℤ))) := by
      intro m hm
      rw [Finset.mem_filter, Finset.mem_Icc]
      rcases Finset.mem_insert.1 hm with rfl | hm
      · exact ⟨⟨hn, h5⟩, h4⟩
      · rw [Finset.mem_Icc] at hm
        exact ⟨⟨hm.1, by omega⟩, (gap_iff p hm.1).2 (h1 m hm.1 hm.2)⟩
    have h6 := Finset.card_le_card hsub
    rw [h2, Finset.card_insert_of_notMem (by rw [Finset.mem_Icc]; omega), Nat.card_Icc] at h6
    omega
  · have h6 := not_gap_of_large (k := k) (F := F) hcl hdeg (n - 1) (by omega)
    rw [show (((n - 1 : ℕ) : ℤ) + 1) = (n : ℤ) by omega] at h6
    omega

end poles

section quotient

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E] [IsGalois F E]

/-- An automorphism carries places to places over the same place. -/
theorem exists_comp (σ : E ≃ₐ[F] E) (P : Place (chart₁ k E) (chart₂ k E)) :
    ∃ P' : Place (chart₁ k E) (chart₂ k E), under k F P' = under k F P ∧
      ∀ x, pord P' x = pord P (σ x) := by
  obtain ⟨P', hP'⟩ := mem_curvePoints_iff.1
    (comp_mem_curvePoints (pord_mem_curvePoints P) (σ.restrictScalars k))
  exact ⟨P', under_eq_of_comp (k := k) σ fun x _ => (congrFun hP' x).symm,
    fun x => (congrFun hP' x).symm⟩

variable [IsAlgClosed k] [CharZero k]

/-- **Traces of functions with one pole.** Let all automorphisms of `E / F` fix the place `P`. If
`n = [E : F] j` is the order of a pole at `P` of a function without other poles, then `j` is one at
the place under `P`, and conversely. -/
theorem isPoleOrder_under {P : Place (chart₁ k E) (chart₂ k E)}
    (hP : ∀ Q, under k F Q = under k F P → Q = P) (j : ℕ) :
    IsPoleOrder (under k F P) j ↔ IsPoleOrder P (Module.finrank F E * j) := by
  have hidx : placeIdx k F E (under k F P) = Module.finrank F E := by
    have h1 := placeIdx_mul_fibreCard k F E (under k F P)
    rw [← ncard_fibre, show {Q : Place (chart₁ k E) (chart₂ k E) | under k F Q = under k F P} = {P}
      from Set.eq_singleton_iff_unique_mem.2 ⟨rfl, hP⟩, Set.ncard_singleton, mul_one] at h1
    exact h1
  have hm : 0 < Module.finrank F E := Module.finrank_pos
  constructor
  · rintro ⟨x, hx, h1, h2⟩
    refine ⟨algebraMap F E x, (_root_.map_ne_zero _).2 hx, ?_, fun Q hQ => ?_⟩
    · rw [pord_algebraMap P hx, hidx, h1]; push_cast; ring
    · rw [pord_algebraMap Q hx]
      exact mul_nonneg (Int.natCast_nonneg _) (h2 _ fun h => hQ (hP Q h))
  · rintro ⟨f, hf, h1, h2⟩
    have hν := isNormVal_pord P
    have hc := pord_const' (k := k) P
    obtain ⟨π, hπ, hπ1⟩ := (isNormVal_pord (under k F P)).surj
    set ϖ := algebraMap F E π with hϖ
    have hϖ0 : ϖ ≠ 0 := (_root_.map_ne_zero _).2 hπ
    have hϖ1 : pord P ϖ = Module.finrank F E := by
      rw [hϖ, pord_algebraMap P hπ, hidx, hπ1, mul_one]
    have hpow : pord P (ϖ ^ j) = Module.finrank F E * j := by
      rw [hν.pow hϖ0, hϖ1, mul_comm]
    have hu : pord P (f * ϖ ^ j) = 0 := by
      rw [hν.mul _ _ hf (pow_ne_zero _ hϖ0), h1, hpow]; push_cast; ring
    obtain ⟨c, hcu⟩ := exists_value P (placeDeg_eq_one (k := k) P) (.inr hu.ge)
    have hc0 : c ≠ 0 := by
      rintro rfl
      rw [map_zero, sub_zero] at hcu
      have := hcu.resolve_left (mul_ne_zero hf (pow_ne_zero _ hϖ0))
      omega
    have hinv : ∀ (σ : E ≃ₐ[F] E) x, pord P (σ x) = pord P x := fun σ x => by
      obtain ⟨P', h3, h4⟩ := exists_comp (k := k) σ P
      rw [← h4, hP P' h3]
    have hσ : ∀ σ : E ≃ₐ[F] E, Near (pord P) 1 (σ f * ϖ ^ j - algebraMap k E c) := fun σ => by
      have e : σ f * ϖ ^ j - algebraMap k E c = σ (f * ϖ ^ j - algebraMap k E c) := by
        rw [map_sub, map_mul, map_pow, hϖ, σ.commutes, IsScalarTower.algebraMap_apply k F E,
          σ.commutes]
      rw [e]
      refine hcu.imp (fun h => by rw [h, map_zero]) fun h => ?_
      rw [hinv]; exact h
    set t := Algebra.trace F E f with ht
    have htr : algebraMap F E t = ∑ σ : E ≃ₐ[F] E, σ f := trace_eq_sum_automorphisms f
    have hsum : Near (pord P) 1 (algebraMap F E t * ϖ ^ j -
        algebraMap k E (Module.finrank F E * c)) := by
      have := Near.sum hν Finset.univ _ fun σ _ => hσ σ
      rw [Finset.sum_sub_distrib, ← Finset.sum_mul, ← htr, Finset.sum_const, Finset.card_univ,
        ← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank, nsmul_eq_mul] at this
      rwa [map_mul, map_natCast]
    obtain ⟨h5, h6⟩ := Near.ord_eq_zero hν hc
      (mul_ne_zero (Nat.cast_ne_zero.2 hm.ne') hc0) hsum
    have ht0 : t ≠ 0 := by
      intro h; apply h5; rw [h, map_zero, zero_mul]
    have htE : algebraMap F E t ≠ 0 := (_root_.map_ne_zero _).2 ht0
    rw [hν.mul _ _ htE (pow_ne_zero _ hϖ0), hpow, pord_algebraMap P ht0, hidx] at h6
    refine ⟨t, ht0, ?_, fun q hq => ?_⟩
    · have h7 : (Module.finrank F E : ℤ) * (pord (under k F P) t + j) = 0 := by linarith
      rcases mul_eq_zero.1 h7 with h8 | h8 <;> omega
    · obtain ⟨Q, rfl⟩ := exists_under E q
      have h7 : Near (pord Q) 0 (algebraMap F E t) := by
        rw [htr]
        refine Near.sum (isNormVal_pord Q) Finset.univ _ fun σ _ => .inr ?_
        obtain ⟨Q', h3, h4⟩ := exists_comp (k := k) σ Q
        rw [← h4]
        exact h2 Q' fun h => hq (by rw [← h3, h])
      have h8 := h7.resolve_left htE
      rw [pord_algebraMap Q ht0] at h8
      have h9 := one_le_placeIdx k F E (under k F Q)
      by_contra h10
      push_neg at h10
      have : (placeIdx k F E (under k F Q) : ℤ) * pord (under k F Q) t < 0 :=
        mul_neg_of_pos_of_neg (by omega) h10
      omega

/-- **Lewittes' theorem.** Let all automorphisms of `E / F` fix the place `P`. If `P` is not a
Weierstrass point, the genus of `F` is the integral part of the genus of `E` over `[E : F]`. -/
theorem genus_eq_div {P : Place (chart₁ k E) (chart₂ k E)}
    (hP : ∀ Q, under k F Q = under k F P → Q = P) (hw : ¬ IsWeierstrass k E P) :
    genus k F = genus k E / Module.finrank F E := by
  have hm : 0 < Module.finrank F E := Module.finrank_pos
  have hcl : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := mem_range_of_isAlgClosed
  have hdeg := placeDeg_eq_one (k := k) (under k F P)
  have key : ∀ n : ℕ, 1 ≤ n → (¬ IsPoleOrder (under k F P) n ↔
      n ≤ genus k E / Module.finrank F E) := fun n hn => by
    rw [isPoleOrder_under hP, isPoleOrder_of_not_isWeierstrass hw (Nat.mul_pos hm hn), not_lt,
      Nat.le_div_iff_mul_le hm, mul_comm]
  have hcard := card_gaps (k := k) (F := F) hcl hdeg
  have hle : genus k E / Module.finrank F E ≤ 2 * genus k F - 1 := by
    by_contra h
    push_neg at h
    have h1 := not_gap_of_large (k := k) (F := F) hcl hdeg (genus k E / Module.finrank F E - 1)
      (by omega)
    have h2 := (gap_iff (under k F P) (by omega)).2 ((key _ (by omega)).2 le_rfl)
    rw [show (((genus k E / Module.finrank F E - 1 : ℕ) : ℤ) + 1) =
      ((genus k E / Module.finrank F E : ℕ) : ℤ) by omega] at h1
    omega
  have hs : ((Finset.Icc 1 (2 * genus k F - 1)).filter fun n : ℕ =>
      Module.finrank k (L k F (pointDiv k F (under k F P) n)) =
        Module.finrank k (L k F (pointDiv k F (under k F P) ((n - 1 : ℕ) : ℤ)))) =
      Finset.Icc 1 (genus k E / Module.finrank F E) := by
    ext n
    rw [Finset.mem_filter, Finset.mem_Icc, Finset.mem_Icc]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨h1.1, (key n h1.1).1 ((gap_iff _ h1.1).1 h2)⟩
    · rintro ⟨h1, h2⟩
      exact ⟨⟨h1, by omega⟩, (gap_iff _ h1).2 ((key n h1).2 h2)⟩
  rw [hs, Nat.card_Icc, Nat.add_sub_cancel] at hcard
  exact hcard.symm

end quotient

end RiemannRoch
