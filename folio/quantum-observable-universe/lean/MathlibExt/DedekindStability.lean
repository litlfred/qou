import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas
import MathlibExt.GeneralLinearStability

/-!
# Homological stability for `GL_n` of a Dedekind domain

* `killsUnimodular_two`: a criterion for `KillsUnimodular 2 R`.
* `killsUnimodular_dedekind`: every linear form on `R ^ 3`, for a Dedekind domain `R`, vanishes on
  some unimodular vector.
* `KTheory.homologyMap_levelGL_dedekind_bijective`: so `H_q(GL_n(R); k) → H_q(GL_{n+1}(R); k)` is
  bijective for `n ≥ 4 (q + 1)`.
* `KTheory.homologyMap_levelGL_ringOfIntegers_bijective`: the case of the ring of integers of a
  number field, with `GL_n → GL`.

Stability for Dedekind domains is due to R. Charney, *Homology stability for `GL_n` of a Dedekind
domain*, Invent. Math. 56 (1980), and W. van der Kallen, *Homology stability for linear groups*,
Invent. Math. 60 (1980), proves it for rings of finite stable rank with a better range.
-/

/-- A criterion for `KillsUnimodular 2`: whenever `a ≠ 0`, some `t` makes `c` a combination of `a`
and `b + t c`. -/
theorem killsUnimodular_two {R : Type*} [CommRing R]
    (h : ∀ a b c : R, a ≠ 0 → ∃ t, c ∈ Ideal.span {a, b + t * c}) : KillsUnimodular 2 R := by
  have h' : ∀ a b c : R, ∃ p₀ p₁ p₂ q₀ q₁ q₂ : R, p₀ * a + p₁ * b + p₂ * c = 0 ∧
      p₀ * q₀ + p₁ * q₁ + p₂ * q₂ = 1 := by
    intro a b c
    by_cases ha : a = 0
    · exact ⟨1, 0, 0, 1, 0, 0, by simp [ha], by simp⟩
    · obtain ⟨t, ht⟩ := h a b c ha
      obtain ⟨u, v, huv⟩ := Ideal.mem_span_pair.1 ht
      exact ⟨-u, -v, 1 - v * t, 0, -t, 1, by linear_combination -huv, by ring⟩
  intro x
  obtain ⟨p₀, p₁, p₂, q₀, q₁, q₂, h0, h1⟩ := h' (x 0) (x 1) (x 2)
  refine ⟨Fin.cons p₀ (Fin.cons p₁ fun _ => p₂), Fin.cons q₀ (Fin.cons q₁ fun _ => q₂), ?_, ?_⟩
  · exact (Fin.sum_univ_three _).trans h0
  · exact (Fin.sum_univ_three _).trans h1

theorem killsUnimodular_dedekind (R : Type*) [CommRing R] [IsDedekindDomain R] :
    KillsUnimodular 2 R := by
  classical
  refine killsUnimodular_two fun a b c ha => ?_
  by_cases hc : c = 0
  · exact ⟨0, by rw [hc]; exact zero_mem _⟩
  -- the ideal `K = (b, c)` and the primes over `a`
  let K : Ideal R := Ideal.span {b, c}
  have hbK : b ∈ K := Ideal.subset_span (by simp)
  have hcK : c ∈ K := Ideal.subset_span (by simp)
  have hK : K ≠ ⊥ := fun h => hc (by rw [h] at hcK; simpa using hcK)
  have ha' : Ideal.span {a} ≠ ⊥ := by simpa using ha
  let S : Finset (Ideal R) := (UniqueFactorizationMonoid.normalizedFactors (Ideal.span {a})).toFinset
  have hS : ∀ P ∈ S, P.IsPrime ∧ P ≠ ⊥ := fun P hP => by
    have hp := UniqueFactorizationMonoid.prime_of_normalized_factor P (Multiset.mem_toFinset.1 hP)
    exact ⟨Ideal.isPrime_of_prime hp, hp.ne_zero⟩
  -- at each prime, `b` or `b + c` stays outside `K P`
  have hloc : ∀ P ∈ S, ∃ t : R, b + t * c ∉ K * P := by
    intro P hP
    by_contra hcon
    push_neg at hcon
    have h0 : b ∈ K * P := by simpa using hcon 0
    have h1 : c ∈ K * P := by
      have := sub_mem (hcon 1) h0
      simpa using this
    have h2 : K * 1 ≤ K * P := by
      rw [mul_one, Ideal.span_le]
      rintro x (rfl | rfl)
      exacts [h0, h1]
    have h3 : (1 : Ideal R) ≤ P := by
      have := Ideal.dvd_iff_le.2 h2
      exact Ideal.dvd_iff_le.1 ((mul_dvd_mul_iff_left hK).1 this)
    exact (hS P hP).1.ne_top (top_le_iff.1 (by simpa using h3))
  choose! r hr using hloc
  obtain ⟨t, ht⟩ := Ideal.exists_forall_sub_mem_ideal (I := fun P : S => (P : Ideal R))
    (fun P Q hPQ => by
      have h1 := (hS P P.2).1.isMaximal (hS P P.2).2
      have h2 := (hS Q Q.2).1.isMaximal (hS Q Q.2).2
      exact Ideal.isCoprime_iff_sup_eq.2 (h1.coprime_of_ne h2 fun h => hPQ (Subtype.ext h)))
    fun P => r P
  have ht' : ∀ P ∈ S, b + t * c ∉ K * P := by
    intro P hP hmem
    refine hr P hP ?_
    have h1 : c * (t - r P) ∈ K * P := Ideal.mul_mem_mul hcK (ht ⟨P, hP⟩)
    have h2 := sub_mem hmem h1
    rwa [show b + t * c - c * (t - r P) = b + r P * c by ring] at h2
  refine ⟨t, ?_⟩
  -- `K a + (b + t c)` is all of `K`
  have hE : K * Ideal.span {a} ⊔ Ideal.span {b + t * c} = K := by
    have hle : K * Ideal.span {a} ⊔ Ideal.span {b + t * c} ≤ K := by
      refine sup_le Ideal.mul_le_right ((Ideal.span_singleton_le_iff_mem _).2 ?_)
      exact add_mem hbK (K.mul_mem_left t hcK)
    obtain ⟨F, hF⟩ := Ideal.dvd_iff_le.2 hle
    by_cases hFt : F = ⊤
    · rw [hF, hFt, Ideal.mul_top]
    obtain ⟨P, hP, hFP⟩ := Ideal.exists_le_maximal F hFt
    have h1 : K * Ideal.span {a} ⊔ Ideal.span {b + t * c} ≤ K * P :=
      hF.le.trans (Ideal.mul_mono_right hFP)
    have h2 : P ∣ Ideal.span {a} :=
      (mul_dvd_mul_iff_left hK).1 (Ideal.dvd_iff_le.2 (le_sup_left.trans h1))
    have hP0 : P ≠ ⊥ := fun h => ha' (by rw [h] at h2; exact zero_dvd_iff.1 h2)
    have hPS : P ∈ S := Multiset.mem_toFinset.2 <|
      (Ideal.mem_normalizedFactors_iff ha').2 ⟨hP.isPrime, Ideal.dvd_iff_le.1 h2⟩
    exact absurd (h1 (Ideal.mem_sup_right (Ideal.mem_span_singleton_self _))) (ht' P hPS)
  have h1 : K * Ideal.span {a} ⊔ Ideal.span {b + t * c} ≤ Ideal.span {a, b + t * c} := by
    refine sup_le (Ideal.mul_le_left.trans ?_) ?_
    · exact Ideal.span_mono (by simp)
    · exact Ideal.span_mono (by simp)
  exact h1 (hE.symm ▸ hcK)

namespace KTheory

universe u

variable (k : Type u) [CommRing k]

/-- Homological stability for `GL_n` of a Dedekind domain. -/
theorem homologyMap_levelGL_dedekind_bijective (R : Type u) [CommRing R] [IsDedekindDomain R]
    {q n : ℕ} (hn : 4 * (q + 1) ≤ n) : Function.Bijective
      (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ n))) q) :=
  homologyMap_levelGL_bijective k (by norm_num) (killsUnimodular_dedekind R) hn

/-- For the ring of integers `𝓞 F` of a number field, `H_q(GL_n(𝓞 F); k) → H_q(GL(𝓞 F); k)` is
bijective for `n ≥ 4 (q + 1)`. -/
theorem homologyMap_levelGL_ringOfIntegers_bijective (F : Type u) [Field F] [NumberField F]
    {q n : ℕ} (hn : 4 * (q + 1) ≤ n) : Function.Bijective
      (homologyMap k (Subgroup.inclusion (levelGL_le_stableGL (NumberField.RingOfIntegers F) n))
        q) :=
  homologyMap_levelGL_stableGL_bijective k (by norm_num)
    (killsUnimodular_dedekind (NumberField.RingOfIntegers F)) hn

end KTheory
