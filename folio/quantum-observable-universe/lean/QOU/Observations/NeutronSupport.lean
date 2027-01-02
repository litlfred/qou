import QOU.Observations.NormalFormConjectures

/-!
# The neutron normal form has a prefix-closed support

The case of no proton in `conj:optimal-normal-form-valley-coefficients`, for every number of
neutrons (`neutrons_prefixClosed`).

* `Below l v`: the permutation `v` is reached from the identity by using or skipping each letter of
  the word `l`. Undoing an inversion of `v` stays below `l` (`below_swap`).
* The normal form of any product of factors `σ_i - k` is supported on the permutations below its
  word, over every commutative ring (`build_support`).
* When every factor is `σ_i - h`, the specialisation `σ² = σ` has the coefficient `± 1` at each of
  them (`build_degenerate`). So no coefficient vanishes, and the support is exactly the set of normal
  words below the crossing word (`neutron_ne_zero_iff`).
* Removing the last letter of a normal word undoes an inversion (`normal_snoc`), so the support is
  prefix-closed.

Not covered: any proton. There some factors are `σ_i` or `σ_i - h/2`, and the coefficients at
`σ² = σ` can cancel.
-/

set_option autoImplicit false

namespace QOU.Molecular.NeutronSupport

open Equiv QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeGS QOU.SchurWeyl.HeckeCoset
open QOU.Molecular.HeckeNormalForm QOU.Molecular.NucleusSupport QOU.Molecular.NormalFormConjectures

variable {m : ℕ}

/-- The permutations obtained from the identity by using or skipping each letter of a word, read
from its last letter: `v` is below `l s` when `v` or `v s` is below `l`. -/
def Below : List (Fin m) → Perm (Fin (m + 1)) → Prop
  | [], v => v = 1
  | a :: l, v => Below l v ∨ Below l (v * adjT a)

/-- **Undoing an inversion stays below.** -/
theorem below_swap (l : List (Fin m)) : ∀ (v : Perm (Fin (m + 1))) {i j : Fin (m + 1)}, i < j →
    v j < v i → Below l v → Below l (v * swap i j) := by
  induction l with
  | nil => intro v i j hij hv h; subst h; exact absurd hv (not_lt.2 hij.le)
  | cons a l ih =>
      intro v i j hij hv h
      rcases h with h | h
      · exact .inl (ih v hij hv h)
      by_cases hs : i = a.castSucc ∧ j = a.succ
      · obtain ⟨rfl, rfl⟩ := hs; exact .inl h
      · right
        have hlt : adjT a i < adjT a j := by
          have := adjT_lt_iff a i j hs (by
            rintro ⟨rfl, rfl⟩; exact absurd hij (not_lt.2 (Fin.castSucc_lt_succ (i := a)).le))
          exact this.1 hij
        have hinv : ∀ x, adjT a (adjT a x) = x := fun x => by rw [← Perm.mul_apply, adjT_mul_self, Perm.one_apply]
        have := ih (v * adjT a) hlt (by simpa [Perm.mul_apply, hinv] using hv) h
        have e : v * adjT a * swap (adjT a i) (adjT a j) = v * swap i j * adjT a := by
          ext x; simp only [Perm.mul_apply]
          congr 1; congr 1
          rw [← (adjT a).injective.eq_iff, hinv, swap_apply_apply]
          simp [Perm.mul_apply, adjT]
        rwa [e] at this

theorem below_desc {l : List (Fin m)} {v : Perm (Fin (m + 1))} {a : Fin m}
    (hv : v a.succ < v a.castSucc) (h : Below l v) : Below l (v * adjT a) :=
  below_swap l v (Fin.castSucc_lt_succ (i := a)) hv h

section Mul
variable {K : Type*} [CommRing K] (q qi : K)

/-- Right multiplication by `σ_a - k` on coefficients. -/
theorem sum_mul_factor (c : Perm (Fin (m + 1)) → K) (a : Fin m) (k : K) :
    (∑ u, c u • stdElt (K := K) (q := q) (qi := qi) m u) * (σ K q qi m a - k • 1) =
      ∑ v, (if v a.castSucc < v a.succ then q * qi * c (v * adjT a) - k * c v
        else c (v * adjT a) + (q - qi - k) * c v) • stdElt m v := by
  have hss : ∀ v : Perm (Fin (m + 1)), v * adjT a * adjT a = v := fun v => by
    rw [mul_assoc, adjT_mul_self, mul_one]
  let e : Perm (Perm (Fin (m + 1))) := ⟨(· * adjT a), (· * adjT a), hss, hss⟩
  have ht : ∀ v : Perm (Fin (m + 1)), (v * adjT a) a.castSucc < (v * adjT a) a.succ ↔
      ¬ v a.castSucc < v a.succ := fun v => by
    have hne : v a.castSucc ≠ v a.succ := v.injective.ne (Fin.castSucc_lt_succ (i := a)).ne
    simp only [Perm.mul_apply, adjT, swap_apply_left, swap_apply_right, not_lt]
    exact ⟨le_of_lt, fun h => lt_of_le_of_ne h hne.symm⟩
  have h1 : ∀ u, c u • stdElt (K := K) (q := q) (qi := qi) m u * (σ K q qi m a - k • 1) =
      (if u a.castSucc < u a.succ then c u else q * qi * c u) • stdElt m (u * adjT a) +
      ((if u a.castSucc < u a.succ then -k else q - qi - k) * c u) • stdElt m u := fun u => by
    rw [mul_sub, smul_mul_assoc, stdElt_mul_σ, mul_smul_comm, mul_one]
    split_ifs <;> module
  rw [Finset.sum_mul, Finset.sum_congr rfl fun u _ => h1 u, Finset.sum_add_distrib,
    ← Equiv.sum_comp e, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun v _ => ?_
  show (if (v * adjT a) a.castSucc < (v * adjT a) a.succ then c (v * adjT a)
    else q * qi * c (v * adjT a)) • stdElt m (v * adjT a * adjT a) + _ = _
  rw [hss, ← add_smul]
  congr 1
  simp only [ht]
  split_ifs <;> ring

theorem stdElt_one : stdElt (K := K) (q := q) (qi := qi) m 1 = 1 := by
  have := wordElt_eq_stdElt q qi (emptyWord m)
  rw [normalPermEquiv_apply] at this
  simpa [emptyWord, wordElt] using this.symm

variable [Algebra ℚ K]

/-- **Every nucleus is supported below its crossing word.** -/
theorem build_support (l : List (Fin m × ℚ)) : ∃ c : Perm (Fin (m + 1)) → K,
    build q qi l.reverse = ∑ u, c u • stdElt m u ∧ ∀ u, c u ≠ 0 → Below (l.map Prod.fst) u := by
  classical
  induction l with
  | nil =>
      refine ⟨fun u => if u = 1 then 1 else 0, ?_, fun u h => ?_⟩
      · simp [build, stdElt_one]
      · by_contra h'; exact h (ite_eq_right h')
  | cons p l ih =>
      obtain ⟨c, hc, hs⟩ := ih
      have hb : build q qi (p :: l).reverse =
          build q qi l.reverse * (σ K q qi m p.1 - (algebraMap ℚ K p.2 * (q - qi)) • 1) := by
        simp [build]
      rw [hb, hc, sum_mul_factor]
      refine ⟨_, rfl, fun u hu => ?_⟩
      by_contra hn
      have h0 : c u = 0 := by by_contra h; exact hn (.inl (hs u h))
      have h1 : c (u * adjT p.1) = 0 := by by_contra h; exact hn (.inr (hs _ h))
      exact hu (by simp [h0, h1])

end Mul

/-- **At `σ² = σ` every coefficient below the word is a sign.** All factors are `σ_i - 1`. -/
theorem build_degenerate (l : List (Fin m × ℚ)) (h1 : ∀ p ∈ l, p.2 = 1) : ∃ e : ℚ, e ≠ 0 ∧
    ∃ c : Perm (Fin (m + 1)) → ℚ, build (1 : ℚ) 0 l.reverse = ∑ u, c u • stdElt m u ∧
      ∀ u, (Below (l.map Prod.fst) u → c u = e * ((Perm.sign u : ℤ) : ℚ)) ∧
        (¬ Below (l.map Prod.fst) u → c u = 0) := by
  classical
  induction l with
  | nil =>
      refine ⟨1, one_ne_zero, fun u => if u = 1 then 1 else 0, ?_, fun u => ⟨?_, fun h => ite_eq_right h⟩⟩
      · simp [build, stdElt_one]
      · rintro (rfl : u = 1); simp
  | cons p l ih =>
      obtain ⟨e, he, c, hc, hs⟩ := ih fun p hp => h1 p (List.mem_cons_of_mem _ hp)
      have hb : build (1 : ℚ) 0 (p :: l).reverse =
          build (1 : ℚ) 0 l.reverse * (σ ℚ 1 0 m p.1 - (1 : ℚ) • 1) := by
        simp [build, h1 p List.mem_cons_self]
      rw [hb, hc, sum_mul_factor]
      refine ⟨-e, neg_ne_zero.2 he, _, rfl, fun u => ?_⟩
      have hss : u * adjT p.1 * adjT p.1 = u := by rw [mul_assoc, adjT_mul_self, mul_one]
      have hsg : ((Perm.sign (u * adjT p.1) : ℤ) : ℚ) = -((Perm.sign u : ℤ) : ℚ) := by
        rw [Perm.sign_mul, adjT, Perm.sign_swap (Fin.castSucc_lt_succ (i := p.1)).ne]; simp
      have hne : u p.1.castSucc ≠ u p.1.succ := u.injective.ne (Fin.castSucc_lt_succ (i := p.1)).ne
      refine ⟨fun hu => ?_, fun hu => ?_⟩
      · by_cases ha : u p.1.castSucc < u p.1.succ
        · have hB : Below (l.map Prod.fst) u := by
            rcases hu with h | h
            · exact h
            · have := below_desc (a := p.1) (v := u * adjT p.1)
                (by simpa [Perm.mul_apply, adjT] using ha) h
              rwa [hss] at this
          rw [ite_eq_left ha, (hs u).1 hB]; ring
        · have hB : Below (l.map Prod.fst) (u * adjT p.1) := by
            rcases hu with h | h
            · exact below_desc (lt_of_le_of_ne (not_lt.1 ha) hne.symm) h
            · exact h
          rw [ite_eq_right ha, (hs _).1 hB, hsg]; ring
      · have hu' : ¬ Below (l.map Prod.fst) u ∧ ¬ Below (l.map Prod.fst) (u * adjT p.1) :=
          not_or.1 hu
        simp [(hs u).2 hu'.1, (hs _).2 hu'.2]

/-- **The support of the neutron normal form**, exactly: the normal words below the crossing word. -/
theorem neutron_ne_zero_iff (m : ℕ) (w : NormalWord m) :
    normalForm (LaurentPolynomial.T 1 : L) (LaurentPolynomial.T (-1))
        (nucleus (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) 0 m) w ≠ 0 ↔
      Below ((pairs 0 m).map Prod.fst).reverse (normalPermEquiv m w) := by
  have hl : ((pairs 0 m).map Prod.fst).reverse = (pairs 0 m).reverse.map Prod.fst :=
    List.map_reverse.symm
  rw [hl]
  constructor
  · intro h
    obtain ⟨c, hc, hs⟩ := build_support (LaurentPolynomial.T 1 : L) (LaurentPolynomial.T (-1))
      (pairs 0 m).reverse
    rw [List.reverse_reverse] at hc
    rw [nucleus, hc, normalForm_of_std] at h
    exact hs _ h
  · intro h
    refine normalForm_ne_zero_of_degenerate _ _ ?_
    obtain ⟨e, he, c, hc, hs⟩ := build_degenerate (pairs 0 m).reverse fun p hp => by
      obtain ⟨j, -, hk⟩ := mem_pairs.1 (List.mem_reverse.1 hp)
      rw [hk]; simp [kappa]
    rw [List.reverse_reverse] at hc
    rw [hc, normalForm_of_std, (hs _).1 h]
    exact mul_ne_zero he (by simp)

/-- The last letter of a normal word is a right descent of its permutation. -/
theorem normal_snoc {u w : NormalWord m} {j : Fin m} (h : w.1 = u.1 ++ [j]) :
    normalPermEquiv m w = normalPermEquiv m u * adjT j ∧
      normalPermEquiv m u j.castSucc < normalPermEquiv m u j.succ := by
  have e : normalPermEquiv m w = normalPermEquiv m u * adjT j := by
    rw [normalPermEquiv_apply, normalPermEquiv_apply, h]; simp
  refine ⟨e, ?_⟩
  by_contra hn
  have h1 : wordElt (1 : ℚ) 0 w.1 = wordElt 1 0 u.1 * σ ℚ 1 0 m j := by simp [wordElt, h]
  rw [wordElt_eq_stdElt, wordElt_eq_stdElt, stdElt_mul_σ, ite_eq_right hn] at h1
  simp only [sub_zero, one_smul, mul_zero, zero_smul, add_zero] at h1
  have := (stdElt_linearIndependent_any (1 : ℚ) 0 m).injective h1
  rw [e] at this
  have h2 : adjT j = 1 := by simpa using this
  have h3 := congrArg (fun p : Perm (Fin (m + 1)) => p j.castSucc) h2
  simp only [adjT, swap_apply_left, Perm.one_apply] at h3
  exact (Fin.castSucc_lt_succ (i := j)).ne h3.symm

/-- **Neutron matter.** With no proton the normal form has a prefix-closed support that contains the
empty word and every generator, for every number of neutrons. -/
theorem neutrons_prefixClosed (m : ℕ) :
    let c := normalForm (LaurentPolynomial.T 1 : L) (LaurentPolynomial.T (-1))
      (nucleus (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) 0 m)
    PrefixClosed c ∧ c (emptyWord m) ≠ 0 ∧ ∀ i, c (letter i) ≠ 0 := by
  refine ⟨fun u w j h hw => ?_, neutrons_support m⟩
  rw [neutron_ne_zero_iff] at hw ⊢
  obtain ⟨e, hlt⟩ := normal_snoc h
  rw [e] at hw
  have := below_desc (a := j) (by simpa [Perm.mul_apply, adjT] using hlt) hw
  rwa [mul_assoc, adjT_mul_self, mul_one] at this

/-- **The neutron normal form.** The statement of `prop:neutron-normal-form-support`. -/
theorem neutron_normal_form_support (m : ℕ) :
    let c := normalForm (LaurentPolynomial.T 1 : L) (LaurentPolynomial.T (-1))
      (nucleus (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) 0 m)
    (∀ w, c w ≠ 0 ↔ Below ((pairs 0 m).map Prod.fst).reverse (normalPermEquiv m w)) ∧
      PrefixClosed c ∧ c (emptyWord m) ≠ 0 ∧ ∀ i, c (letter i) ≠ 0 :=
  ⟨neutron_ne_zero_iff m, neutrons_prefixClosed m⟩

end QOU.Molecular.NeutronSupport
