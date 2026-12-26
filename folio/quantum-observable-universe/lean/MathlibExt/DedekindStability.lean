import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
import MathlibExt.StableRankStability

/-!
# Homological stability for `GL_n` of a Dedekind domain

* `stableRange_two_of_isDedekindDomain`: Dedekind domains have stable range `2`.
* `KTheory.homologyMap_levelGL_dedekind_bijective`: so `H_q(GL_n(R); k) → H_q(GL_{n+1}(R); k)` is
  bijective for `n ≥ 2 q + 3`.
* `KTheory.homologyMap_levelGL_stableGL_dedekind_bijective`: the same for `GL_n → GL`.

The ring of integers of a number field is an example.

Stability for Dedekind domains is due to R. Charney, *Homology stability for `GL_n` of a Dedekind
domain*, Invent. Math. 56 (1980), and W. van der Kallen, *Homology stability for linear groups*,
Invent. Math. 60 (1980), treats rings of finite stable rank.
-/

theorem StableRange.two_of_span {R : Type*} [CommRing R]
    (h : ∀ a b c : R, a ≠ 0 → Ideal.span {a, b, c} = ⊤ → ∃ t, Ideal.span {a, b + c * t} = ⊤) :
    StableRange 2 R := by
  rintro x y ⟨r, r₀, hr⟩
  rw [Fin.sum_univ_two] at hr
  suffices H : ∃ t₀ t₁ p₀ p₁ : R, (x 0 + y * t₀) * p₀ + (x 1 + y * t₁) * p₁ = 1 by
    obtain ⟨t₀, t₁, p₀, p₁, hp⟩ := H
    exact ⟨Fin.cons t₀ fun _ => t₁, Fin.cons p₀ fun _ => p₁, (Fin.sum_univ_two _).trans hp⟩
  by_cases h0 : x 0 = 0
  · exact ⟨1, 0, r₀, r 1, by linear_combination hr + (r₀ - r 0) * h0⟩
  · obtain ⟨t, ht⟩ := h (x 0) (x 1) y h0 <| by
      rw [Ideal.eq_top_iff_one, ← hr]
      refine add_mem (add_mem ?_ ?_) ?_ <;>
        exact Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp))
    obtain ⟨u, v, huv⟩ := Ideal.mem_span_pair.1 ((Ideal.eq_top_iff_one _).1 ht)
    exact ⟨0, t, u, v, by linear_combination huv⟩

/-- A commutative ring in which each nonzero element lies in finitely many maximal ideals has stable
range `2`. -/
theorem stableRange_two_of_finite_maximal (R : Type*) [CommRing R]
    (hR : ∀ a : R, a ≠ 0 → {P : Ideal R | P.IsMaximal ∧ a ∈ P}.Finite) : StableRange 2 R := by
  refine .two_of_span fun a b c ha habc => ?_
  let S : Set (Ideal R) := {P | P.IsMaximal ∧ a ∈ P}
  have hfin : Finite S := hR a ha
  have hloc : ∀ P : S, ∃ t : R, b + c * t ∉ (P : Ideal R) := by
    intro P
    by_contra hcon
    push_neg at hcon
    have h0 : b ∈ (P : Ideal R) := by simpa using hcon 0
    have h1 : c ∈ (P : Ideal R) := by simpa using sub_mem (hcon 1) h0
    refine P.2.1.ne_top (top_le_iff.1 (habc ▸ Ideal.span_le.2 ?_))
    rintro x (rfl | rfl | rfl)
    exacts [P.2.2, h0, h1]
  choose r hr using hloc
  obtain ⟨t, ht⟩ := Ideal.exists_forall_sub_mem_ideal (I := fun P : S => (P : Ideal R))
    (fun P Q hPQ => Ideal.isCoprime_iff_sup_eq.2
      (P.2.1.coprime_of_ne Q.2.1 fun h => hPQ (Subtype.ext h))) r
  refine ⟨t, ?_⟩
  by_contra hne
  obtain ⟨P, hP, hle⟩ := Ideal.exists_le_maximal _ hne
  have hPS : P ∈ S := ⟨hP, hle (Ideal.subset_span (by simp))⟩
  refine hr ⟨P, hPS⟩ ?_
  have h1 : b + c * t ∈ P := hle (Ideal.subset_span (by simp))
  have h2 := sub_mem h1 (P.mul_mem_left c (ht ⟨P, hPS⟩))
  rwa [show b + c * t - c * (t - r ⟨P, hPS⟩) = b + c * r ⟨P, hPS⟩ by ring] at h2

/-- Dedekind domains have stable range `2`. -/
theorem stableRange_two_of_isDedekindDomain (R : Type*) [CommRing R] [IsDedekindDomain R] :
    StableRange 2 R := by
  refine stableRange_two_of_finite_maximal R fun a ha => ?_
  have ha' : Ideal.span {a} ≠ ⊥ := by simpa using ha
  refine (Multiset.finite_toSet (UniqueFactorizationMonoid.normalizedFactors (Ideal.span {a}))).subset
    fun P hP => (Ideal.mem_normalizedFactors_iff ha').2 ⟨hP.1.isPrime, ?_⟩
  exact (Ideal.span_singleton_le_iff_mem _).2 hP.2

namespace KTheory

universe u

variable (k : Type u) [CommRing k] (R : Type u) [CommRing R] [IsDedekindDomain R] [DecidableEq R]

/-- Homological stability for `GL_n` of a Dedekind domain. -/
theorem homologyMap_levelGL_dedekind_bijective {q n : ℕ} (hn : 2 * q + 3 ≤ n) : Function.Bijective
      (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ n))) q) :=
  homologyMap_levelGL_bijective_of_stableRange k (by norm_num)
    (stableRange_two_of_isDedekindDomain R) hn

/-- For a Dedekind domain `R`, `H_q(GL_n(R); k) → H_q(GL(R); k)` is bijective for `n ≥ 2 q + 3`.
This applies to the ring of integers of a number field. -/
theorem homologyMap_levelGL_stableGL_dedekind_bijective {q n : ℕ} (hn : 2 * q + 3 ≤ n) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (levelGL_le_stableGL R n)) q) :=
  homologyMap_levelGL_stableGL_bijective_of_stableRange k (by norm_num)
    (stableRange_two_of_isDedekindDomain R) hn

end KTheory
