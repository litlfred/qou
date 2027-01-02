import QOU.MathlibExt.RiemannHurwitz.FunctionField
import QOU.MathlibExt.FunctionFieldGenus.Valuations
import MathlibExt.TransitiveWeierstrassSignatures

/-!
# The signature of a Galois extension with a large orbit of places

Let `E / F` be a Galois extension of function fields of degree `n` over an algebraically closed
field `k` of characteristic zero. Over a place `v` of `F` there are `n / e_v` places of `E`
(`card_primesOver_mul`), and only finitely many `e_v` differ from 1 (`exists_ramified_finset`).

`signature_of_card`: if the genus `g` of `E` is at least 3 and there are `g³ - g` places over some
place of `F`, then `F` has genus 0 and the indices `e_v ≠ 1` are one of the 14 solutions of
`WeierstrassSignature.signature_table`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Theorem 3.4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain Ideal

namespace RiemannRoch

/-- Over an algebraically closed field every prime with finite residue field has degree 1. -/
theorem primeDeg_eq_one (k : Type*) [Field k] [IsAlgClosed k] {R : Type*} [CommRing R]
    [IsDedekindDomain R] [Algebra k R] (v : HeightOneSpectrum R)
    [FiniteDimensional k (R ⧸ v.asIdeal)] : primeDeg k v = 1 := by
  haveI := v.isPrime
  have h := IsAlgClosed.algebraMap_bijective_of_isIntegral (k := k) (K := R ⧸ v.asIdeal)
  have := (LinearEquiv.ofBijective (Algebra.linearMap k (R ⧸ v.asIdeal)) h).finrank_eq
  rw [Module.finrank_self] at this
  exact this.symm

section chart

variable {k : Type*} [Field k] [IsAlgClosed k]
variable {A : Type*} [CommRing A] [IsDedekindDomain A] [Algebra k A]
variable {B : Type*} [CommRing B] [IsDedekindDomain B] [Algebra k B]
variable [Algebra A B] [IsScalarTower k A B] [NoZeroSMulDivisors A B] [Module.Finite A B]
variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]
  [FiniteDimensional K L]
variable [∀ v : HeightOneSpectrum A, FiniteDimensional k (A ⧸ v.asIdeal)]
  [∀ P : HeightOneSpectrum B, FiniteDimensional k (B ⧸ P.asIdeal)]

/-- In a Galois extension the index over a prime is the index of any prime above it. -/
theorem ramificationIdxIn_below [IsGalois K L] (P : HeightOneSpectrum B) :
    ramificationIdxIn (below A P).asIdeal B =
      ramificationIdx' (below A P).asIdeal P.asIdeal := by
  have := (below A P).isMaximal
  letI := IsIntegralClosure.MulSemiringAction A K L B
  have : IsGaloisGroup Gal(L/K) A B := IsGaloisGroup.of_isFractionRing _ _ _ K L
  rw [ramificationIdxIn_eq_ramificationIdx (below A P).asIdeal P.asIdeal Gal(L/K),
    ramificationIdx'_eq_ramificationIdx _ _ (below A P).ne_bot]

/-- In a Galois extension the index over a prime is not zero. -/
theorem ramificationIdxIn_ne_zero_of_isGalois [IsGalois K L] (v : HeightOneSpectrum A) :
    ramificationIdxIn v.asIdeal B ≠ 0 := by
  have := v.isMaximal
  letI := IsIntegralClosure.MulSemiringAction A K L B
  have : IsGaloisGroup Gal(L/K) A B := IsGaloisGroup.of_isFractionRing _ _ _ K L
  exact ramificationIdxIn_ne_zero (B := B) (p := v.asIdeal) Gal(L/K)

variable (k) in
include k in
/-- **The size of a fibre.** `e_v` times the number of primes over `v` is the degree. -/
theorem card_primesOver_mul [IsGalois K L] (v : HeightOneSpectrum A) :
    ramificationIdxIn v.asIdeal B * (IsDedekindDomain.primesOverFinset v.asIdeal B).card = Module.finrank K L := by
  have h := ramificationIdxIn_mul_deg₁_reducedLift (k := k) (B := B) K L v
  have h1 : deg₁ k (reducedLift (B := B) v) = (IsDedekindDomain.primesOverFinset v.asIdeal B).card := by
    rw [reducedLift, deg₁_finset_sum]
    simp only [deg₁_single, primeDeg_eq_one, Nat.cast_one, mul_one, Finset.sum_const,
      Finset.card_attach, nsmul_eq_mul]
  rw [h1, primeDeg_eq_one, Nat.cast_one, mul_one] at h
  exact_mod_cast h

variable [CharZero k]

variable (k) in
include k in
/-- Only finitely many primes of `A` are ramified in `B`. -/
theorem exists_ramified_finset [IsGalois K L] : ∃ S : Finset (HeightOneSpectrum A),
    ∀ P : HeightOneSpectrum B, below A P ∉ S →
      ramificationIdx' (below A P).asIdeal P.asIdeal = 1 := by
  have hfin : ((fun P : HeightOneSpectrum B => below A P) ''
      ((divOfIdeal (differentIdeal A B)).support : Set (HeightOneSpectrum B))).Finite :=
    (Finset.finite_toSet _).image _
  refine ⟨hfin.toFinset, fun P hP => ?_⟩
  have h0 : divOfIdeal (differentIdeal A B) P = 0 := by
    by_contra h
    exact hP (hfin.mem_toFinset.2 ⟨P, Finsupp.mem_support_iff.2 h, rfl⟩)
  haveI := isSeparable_fractionRing (A := A) (B := B) K L
  set w := below A P with hw_def
  haveI := w.isMaximal
  haveI : P.asIdeal.IsMaximal := P.isMaximal
  letI : Field (A ⧸ w.asIdeal) := Ideal.Quotient.field _
  letI : Field (B ⧸ P.asIdeal) := Ideal.Quotient.field _
  haveI : IsScalarTower k (A ⧸ w.asIdeal) (B ⧸ P.asIdeal) :=
    IsScalarTower.of_algebraMap_eq fun c => by
      change _ = Ideal.Quotient.mk P.asIdeal (algebraMap A B (algebraMap k A c))
      rw [← IsScalarTower.algebraMap_apply k A B]
      rfl
  haveI : Algebra.IsSeparable (A ⧸ w.asIdeal) (B ⧸ P.asIdeal) :=
    Algebra.isSeparable_tower_top_of_isSeparable k _ _
  have hne : ramificationIdx' w.asIdeal P.asIdeal ≠ 0 := by
    rw [← ramificationIdxIn_below K L P]
    exact ramificationIdxIn_ne_zero_of_isGalois K L w
  have he : ((ramificationIdx' w.asIdeal P.asIdeal : ℕ) : A ⧸ w.asIdeal) ≠ 0 := by
    rw [← map_natCast (algebraMap k (A ⧸ w.asIdeal))]
    exact (_root_.map_ne_zero _).2 (Nat.cast_ne_zero.2 hne)
  rw [divOfIdeal_differentIdeal_of_tame w P he] at h0
  omega

variable (k) in
include k in
/-- The same with one index for each prime of `A`. -/
theorem ramificationIdxIn_eq_one [IsGalois K L] {S : Finset (HeightOneSpectrum A)}
    (hS : ∀ P : HeightOneSpectrum B, below A P ∉ S →
      ramificationIdx' (below A P).asIdeal P.asIdeal = 1)
    {w : HeightOneSpectrum A} (hw : w ∉ S) : ramificationIdxIn w.asIdeal B = 1 := by
  haveI := w.isMaximal
  have hpos : (IsDedekindDomain.primesOverFinset w.asIdeal B).card ≠ 0 := fun h0 => by
    have := card_primesOver_mul k K L (B := B) w
    rw [h0, mul_zero] at this
    exact Module.finrank_pos.ne this
  obtain ⟨P, hP⟩ := Finset.card_pos.1 (Nat.pos_of_ne_zero hpos)
  have hb := (mem_primesOverFinset_iff w (factorPrime w ⟨P, hP⟩)).1 hP
  have h1 := hS (factorPrime w ⟨P, hP⟩) (by rw [hb]; exact hw)
  rwa [← ramificationIdxIn_below K L, hb] at h1

/-- In characteristic zero every ramification index is nonzero in `k`. -/
theorem ramificationIdx_cast_ne_zero [IsGalois K L] (P : HeightOneSpectrum B) :
    ((ramificationIdx' (below A P).asIdeal P.asIdeal : ℕ) : k) ≠ 0 := by
  rw [← ramificationIdxIn_below K L P]
  exact Nat.cast_ne_zero.2 (ramificationIdxIn_ne_zero_of_isGalois K L (below A P))

end chart

/-- Over an algebraically closed field the algebraic elements are the constants. -/
theorem mem_range_of_isAlgClosed {k M : Type*} [Field k] [IsAlgClosed k] [CommRing M] [IsDomain M]
    [Algebra k M]
    (f : M) (hf : IsAlgebraic k f) : f ∈ Set.range (algebraMap k M) :=
  minpoly.mem_range_of_degree_eq_one k f
    (IsAlgClosed.degree_eq_one_of_irreducible k (minpoly.irreducible hf.isIntegral))

/-- The list of the indices different from 1 is a solution in `signature_table`. -/
theorem signature_of_list {g h n e : ℕ} (hg : 3 ≤ g) (hn : n = e * (g ^ 3 - g)) (he : 1 ≤ e)
    {l : List ℕ} (hl : ∀ a ∈ l, 1 ≤ a) (hmem : e = 1 ∨ e ∈ l)
    (hRH : (2 * g - 2 : ℚ) = n * (2 * h - 2 + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum)) :
    h = 0 ∧ ∃ m : List ℕ, m.Perm (l.filter (2 ≤ ·)) ∧ ((g = 3 ∧ e = 1 ∧ m = [2, 2, 2, 3]) ∨
      ∃ a b c, m = [a, b, c] ∧ (g, e, a, b, c) ∈ WeierstrassSignature.triangleCases) := by
  let m := (l.filter (2 ≤ ·)).insertionSort (· ≤ ·)
  have hp : m.Perm (l.filter (2 ≤ ·)) := List.perm_insertionSort _ _
  have hg3 : g ≤ g ^ 3 := by nlinarith [Nat.pow_le_pow_left hg 2, pow_succ g 2]
  have hG : ((g ^ 3 - g : ℕ) : ℚ) = (g - 1) * (g * (g + 1)) := by
    rw [Nat.cast_sub hg3]; push_cast; ring
  have hg0 : (3 : ℚ) ≤ g := by exact_mod_cast hg
  have he0 : (1 : ℚ) ≤ e := by exact_mod_cast he
  have key : 2 * (h : ℚ) - 2 + (m.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum =
      2 * ((e * (g * (g + 1)) : ℕ) : ℚ)⁻¹ := by
    rw [(hp.map _).sum_eq, WeierstrassSignature.sum_filter_two_le l hl]
    rw [hn, Nat.cast_mul, hG] at hRH
    generalize (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum = S at hRH
    have h1 : (g : ℚ) - 1 ≠ 0 := by linarith
    have h2 : (e : ℚ) * (g * (g + 1)) ≠ 0 := by positivity
    push_cast
    rw [← div_eq_mul_inv, eq_div_iff h2]
    apply mul_left_cancel₀ h1
    linear_combination -hRH
  obtain ⟨h1, h2⟩ := WeierstrassSignature.signature_table hg he
    (List.pairwise_insertionSort (· ≤ ·) _)
    (fun a ha => by simpa using (List.mem_filter.1 (hp.mem_iff.1 ha)).2)
    (by
      rcases hmem with h | h
      · exact .inl h
      · rcases Nat.lt_or_ge e 2 with h3 | h3
        · exact .inl (by omega)
        · exact .inr (hp.mem_iff.2 (List.mem_filter.2 ⟨h, by simpa using h3⟩))) key
  exact ⟨h1, m, hp, h2⟩

section functionField

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable (E : Type*) [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E]

/-- The ramification index `e_v` of a place `v` of `F` in the Galois extension `E`. -/
noncomputable def placeIdx (v : Place (chart₁ k F) (chart₂ k F)) : ℕ :=
  Sum.elim (fun v => ramificationIdxIn v.asIdeal (chart₁ k E))
    (fun v => ramificationIdxIn v.asIdeal (chart₂ k E)) v

/-- The number of places of `E` over a place `v` of `F`. -/
noncomputable def fibreCard (v : Place (chart₁ k F) (chart₂ k F)) : ℕ :=
  Sum.elim (fun v => (IsDedekindDomain.primesOverFinset v.asIdeal (chart₁ k E)).card)
    (fun v => (IsDedekindDomain.primesOverFinset v.asIdeal (chart₂ k E)).card) v

variable [IsAlgClosed k] [IsGalois F E]

theorem placeIdx_mul_fibreCard (v : Place (chart₁ k F) (chart₂ k F)) :
    placeIdx k F E v * fibreCard k F E v = Module.finrank F E := by
  rcases v with v | v <;> exact card_primesOver_mul k F E v

theorem one_le_placeIdx (v : Place (chart₁ k F) (chart₂ k F)) : 1 ≤ placeIdx k F E v := by
  rcases v with v | v <;>
    exact Nat.one_le_iff_ne_zero.2 (ramificationIdxIn_ne_zero_of_isGalois F E v)

/-- The Riemann–Hurwitz formula as a sum over a finite set of places of `F`. -/
theorem exists_riemannHurwitz_finset [CharZero k] :
    ∃ S : Finset (Place (chart₁ k F) (chart₂ k F)), (∀ w ∉ S, placeIdx k F E w = 1) ∧
      (2 * genus k E - 2 : ℚ) = Module.finrank F E * (2 * genus k F - 2 +
        ∑ w ∈ S, (1 - (placeIdx k F E w : ℚ)⁻¹)) := by
  obtain ⟨S₁, hS₁⟩ := exists_ramified_finset (A := chart₁ k F) (B := chart₁ k E) k F E
  obtain ⟨S₂, hS₂⟩ := exists_ramified_finset (A := chart₂ k F) (B := chart₂ k E) k F E
  refine ⟨S₁.disjSum S₂, ?_, ?_⟩
  · rintro (w | w) hw
    · exact ramificationIdxIn_eq_one k F E hS₁ fun h => hw (Finset.inl_mem_disjSum.2 h)
    · exact ramificationIdxIn_eq_one k F E hS₂ fun h => hw (Finset.inr_mem_disjSum.2 h)
  · have hRH := riemannHurwitz_functionField_galois k F E mem_range_of_isAlgClosed
      mem_range_of_isAlgClosed (ramificationIdx_cast_ne_zero F E)
      (ramificationIdx_cast_ne_zero F E) S₁ hS₁ S₂ hS₂
    simp only [primeDeg_eq_one, Nat.cast_one, mul_one, one_div] at hRH
    rw [hRH, Finset.sum_disjSum, add_assoc]
    rfl

/-- **The signature of a Galois extension with a fibre of `g³ - g` places.** Then `F` has genus 0,
and the ramification indices different from 1 are one of the 14 cases of
`WeierstrassSignature.signature_table`; `e` is the index of the place under the fibre. -/
theorem signature_of_card [CharZero k] (hg : 3 ≤ genus k E)
    (v : Place (chart₁ k F) (chart₂ k F)) (hv : fibreCard k F E v = genus k E ^ 3 - genus k E) :
    genus k F = 0 ∧ ∃ (S : Finset (Place (chart₁ k F) (chart₂ k F))) (m : List ℕ),
      (∀ w ∉ S, placeIdx k F E w = 1) ∧
      m.Perm ((S.toList.map (placeIdx k F E)).filter (2 ≤ ·)) ∧
      ((genus k E = 3 ∧ placeIdx k F E v = 1 ∧ m = [2, 2, 2, 3]) ∨
        ∃ a b c, m = [a, b, c] ∧
          (genus k E, placeIdx k F E v, a, b, c) ∈ WeierstrassSignature.triangleCases) := by
  obtain ⟨S, hS, hRH⟩ := exists_riemannHurwitz_finset k F E
  have hsum : ((S.toList.map (placeIdx k F E)).map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum =
      ∑ w ∈ S, (1 - (placeIdx k F E w : ℚ)⁻¹) := by
    rw [List.map_map, Finset.sum_map_toList]
    rfl
  obtain ⟨h1, m, h2, h3⟩ := signature_of_list (h := genus k F) (n := Module.finrank F E) hg
    (by rw [← hv, placeIdx_mul_fibreCard]) (one_le_placeIdx k F E v)
    (l := S.toList.map (placeIdx k F E))
    (fun a ha => by
      obtain ⟨w, _, rfl⟩ := List.mem_map.1 ha
      exact one_le_placeIdx k F E w)
    (by
      by_cases hvS : v ∈ S
      · exact .inr (List.mem_map.2 ⟨v, Finset.mem_toList.2 hvS, rfl⟩)
      · exact .inl (hS v hvS))
    (by rw [hsum]; exact hRH)
  exact ⟨h1, S, m, hS, h2, h3⟩

end functionField

end RiemannRoch
