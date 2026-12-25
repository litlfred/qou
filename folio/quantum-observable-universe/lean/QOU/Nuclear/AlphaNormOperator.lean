import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Tactic.LinearCombination

/-!
# The norm operator of a cluster outside filled oscillator shells

In the polynomial (Bargmann) picture of the oscillator, a nucleon in shell `n` is a homogeneous
polynomial of degree `n` in its coordinates `z`. A cluster of nucleons `i ∈ ι` with no internal
quanta, whose centre moves in the state `p`, is `p (∑ i, z i)`; this is `spread p`.

A daughter nucleus that fills the shells below `m i` for the species of nucleon `i` leaves only the
multidegrees `n` with `m i ≤ n i`. The weight that survives is the eigenvalue of the norm operator of
the channel "cluster + daughter".

* `form_spread`: for the oscillator form, `spread` is adjoint to setting all nucleon coordinates equal.
* `form_part_spread`: the part of `spread p` with multidegree `n` has weight `multinomial n` times
  that of `p`, for every `p` homogeneous of degree `∑ n i`. So the norm operator is a scalar in each
  shell of the relative motion, whatever the angular momentum.
* `form_spread_spread`: the full weight is `k ^ N`, with `k` the number of nucleons.

Everything holds over any commutative ring. The oscillator shells and the undisturbed daughter are
hypotheses of the picture. No measured value appears.
-/

namespace QOU.Nuclear.AlphaNormOperator

open MvPolynomial Finset

variable {R : Type*} [CommRing R] {α ι σ : Type*} [DecidableEq α] [DecidableEq ι] [DecidableEq σ]

section Form

/-- The oscillator (Bargmann–Fischer) form: monomials are orthogonal, `⟨z^d, z^d⟩ = d!`. -/
noncomputable def form (g : MvPolynomial α R) : MvPolynomial α R →+ R where
  toFun f := ∑ d ∈ f.support, f.coeff d * (g.coeff d * d.prod fun _ k => (k.factorial : R))
  map_zero' := by simp
  map_add' p q := by
    have h : ∀ (f : MvPolynomial α R) (s : Finset (α →₀ ℕ)), f.support ⊆ s →
        ∑ d ∈ f.support, f.coeff d * (g.coeff d * d.prod fun _ k => (k.factorial : R)) =
          ∑ d ∈ s, f.coeff d * (g.coeff d * d.prod fun _ k => (k.factorial : R)) := fun f s hs =>
      sum_subset hs fun d _ hd => by rw [notMem_support_iff.1 hd, zero_mul]
    rw [h _ _ support_add, h p _ subset_union_left, h q _ (subset_union_right (s₁ := p.support)),
      ← sum_add_distrib]
    exact sum_congr rfl fun d _ => by rw [MvPolynomial.coeff_add, add_mul]

theorem form_eq_sum (g f : MvPolynomial α R) (s : Finset (α →₀ ℕ)) (hs : f.support ⊆ s) :
    form g f = ∑ d ∈ s, f.coeff d * (g.coeff d * d.prod fun _ k => (k.factorial : R)) :=
  sum_subset hs fun d _ hd => by rw [notMem_support_iff.1 hd, zero_mul]

theorem form_monomial (g : MvPolynomial α R) (d : α →₀ ℕ) (r : R) :
    form g (monomial d r) = r * (g.coeff d * d.prod fun _ k => (k.factorial : R)) := by
  rw [form_eq_sum g _ {d} support_monomial_subset, sum_singleton, coeff_monomial, if_pos rfl]

theorem form_one (g : MvPolynomial α R) : form g 1 = constantCoeff g := by
  rw [← C_1, C_apply, form_monomial]
  simp [constantCoeff_eq]

/-- Multiplication by a coordinate is adjoint to the derivative. -/
theorem form_X_mul (g f : MvPolynomial α R) (a : α) : form g (f * X a) = form (pderiv a g) f := by
  induction f using MvPolynomial.induction_on' with
  | add p q hp hq => rw [add_mul, map_add, map_add, hp, hq]
  | monomial d r =>
    rw [X, monomial_mul, mul_one, form_monomial, form_monomial]
    have hc : (pderiv a g).coeff d = g.coeff (d + Finsupp.single a 1) * (d a + 1 : ℕ) := by
      induction g using MvPolynomial.induction_on' with
      | add p q hp hq => rw [map_add, MvPolynomial.coeff_add, hp, hq, MvPolynomial.coeff_add, add_mul]
      | monomial e s =>
        rw [pderiv_monomial, coeff_monomial, coeff_monomial]
        by_cases h : e = d + Finsupp.single a 1
        · subst h; simp
        · rw [if_neg h, zero_mul]
          by_cases h0 : e a = 0
          · simp [h0]
          · rw [if_neg]
            intro h'
            apply h
            rw [← h', tsub_add_cancel_of_le]
            simpa [Finsupp.single_le_iff] using Nat.one_le_iff_ne_zero.2 h0
    have hf : ((d + Finsupp.single a 1).prod fun _ k => (k.factorial : R))
        = (d a + 1 : ℕ) * d.prod fun _ k => (k.factorial : R) := by
      have h1 := Finsupp.mul_prod_erase' (d + Finsupp.single a 1) a (fun _ k => (k.factorial : R))
        (by simp)
      have h2 := Finsupp.mul_prod_erase' d a (fun _ k => (k.factorial : R)) (by simp)
      have h3 : (d + Finsupp.single a 1).erase a = d.erase a := by
        ext b
        by_cases hb : b = a
        · simp [hb]
        · simp [Finsupp.erase_ne hb]
      rw [← h1, ← h2, h3]
      simp [Nat.factorial_succ, mul_assoc]
    rw [hc, hf]
    ring

end Form

section Cluster

variable [Fintype ι]

/-- The cluster state `p (∑ i, z i)`. -/
noncomputable def spread : MvPolynomial σ R →ₐ[R] MvPolynomial (ι × σ) R :=
  aeval fun s => ∑ i, X (i, s)

/-- Set all nucleon coordinates equal. -/
noncomputable def collapse : MvPolynomial (ι × σ) R →ₐ[R] MvPolynomial σ R :=
  rename Prod.snd

theorem pderiv_spread (a : ι × σ) (p : MvPolynomial σ R) :
    pderiv a (spread (ι := ι) p) = spread (pderiv a.2 p) := by
  induction p using MvPolynomial.induction_on with
  | C r => simp [spread]
  | add p q hp hq => simp [hp, hq]
  | mul_X p s hp =>
    have hX : pderiv a (∑ i : ι, X (i, s) : MvPolynomial (ι × σ) R) = if a.2 = s then 1 else 0 := by
      rw [map_sum]
      obtain ⟨j, t⟩ := a
      by_cases h : t = s
      · subst h
        rw [sum_eq_single j] <;> simp +contextual [pderiv_X, eq_comm]
      · simp [pderiv_X, h, Ne.symm h]
    have hs : spread (ι := ι) (X s : MvPolynomial σ R) = ∑ i, X (i, s) := by simp [spread]
    rw [map_mul, Derivation.leibniz, hp, hs, hX, Derivation.leibniz, map_add, smul_eq_mul,
      smul_eq_mul, smul_eq_mul, smul_eq_mul, map_mul, map_mul, hs, pderiv_X, Pi.single_apply]
    by_cases h : a.2 = s
    · simp [h]
    · simp [h, Ne.symm h]

/-- **Adjointness.** Pairing with `p (∑ z i)` is pairing the diagonal value with `p`. -/
theorem form_spread (p : MvPolynomial σ R) (f : MvPolynomial (ι × σ) R) :
    form (spread p) f = form p (collapse f) := by
  induction f using MvPolynomial.induction_on generalizing p with
  | C r =>
    have hc : constantCoeff (spread (ι := ι) p) = constantCoeff p := by
      induction p using MvPolynomial.induction_on with
      | C r => simp [spread]
      | add p q hp hq => simp [hp, hq]
      | mul_X p s hp => simp [spread]
    rw [collapse, rename_C]
    rw [C_apply, form_monomial, C_apply, form_monomial]
    simpa [constantCoeff_eq] using congrArg (r * ·) hc
  | add f g hf hg => rw [map_add, map_add, map_add, hf, hg]
  | mul_X f a hf =>
    rw [form_X_mul, pderiv_spread, hf, map_mul, collapse, rename_X, form_X_mul]

/-- Record the degree in each nucleon by a variable of its own, and set the coordinates equal. -/
noncomputable def graded : MvPolynomial (ι × σ) R →ₐ[R] MvPolynomial ι (MvPolynomial σ R) :=
  aeval fun a => X a.1 * C (X a.2)

/-- The shells `n i` occupied by the nucleons in the monomial `d`. -/
noncomputable def shells (d : ι × σ →₀ ℕ) : ι →₀ ℕ := d.mapDomain Prod.fst

/-- The part of `f` in which nucleon `i` is in shell `n i`. -/
noncomputable def part (n : ι →₀ ℕ) : MvPolynomial (ι × σ) R →+ MvPolynomial (ι × σ) R where
  toFun f := ∑ d ∈ f.support, if shells d = n then monomial d (f.coeff d) else 0
  map_zero' := by simp
  map_add' p q := by
    have h : ∀ (f : MvPolynomial (ι × σ) R) (s : Finset (ι × σ →₀ ℕ)), f.support ⊆ s →
        ∑ d ∈ f.support, (if shells d = n then monomial d (f.coeff d) else 0) =
          ∑ d ∈ s, if shells d = n then monomial d (f.coeff d) else 0 := fun f s hs =>
      sum_subset hs fun d _ hd => by rw [notMem_support_iff.1 hd, map_zero, ite_self]
    rw [h _ _ support_add, h p _ subset_union_left, h q _ (subset_union_right (s₁ := p.support)),
      ← sum_add_distrib]
    refine sum_congr rfl fun d _ => ?_
    rw [MvPolynomial.coeff_add, map_add]
    split_ifs <;> simp

omit [Fintype ι] in
theorem part_monomial (n : ι →₀ ℕ) (d : ι × σ →₀ ℕ) (r : R) :
    part n (monomial d r) = if shells d = n then monomial d r else 0 := by
  change ∑ e ∈ (monomial d r).support, (if shells e = n then monomial e ((monomial d r).coeff e) else 0) = _
  rw [sum_subset (support_monomial_subset (s := d) (a := r)) fun e _ he => by
    rw [notMem_support_iff.1 he, map_zero, ite_self], sum_singleton, coeff_monomial, if_pos rfl]

omit [Fintype ι] [DecidableEq ι] [DecidableEq σ] in
theorem graded_monomial (d : ι × σ →₀ ℕ) (r : R) :
    graded (monomial d r) = monomial (shells d) (collapse (monomial d r)) := by
  induction d using Finsupp.induction_linear generalizing r with
  | zero => simp [graded, shells, collapse, ← C_apply, algebraMap_eq, algebraMap_apply]
  | add d e hd he =>
    have h : (monomial (d + e) r : MvPolynomial (ι × σ) R) = monomial d r * monomial e 1 := by
      rw [monomial_mul, mul_one]
    rw [h, map_mul, hd, he, monomial_mul, map_mul collapse, shells, shells, shells,
      Finsupp.mapDomain_add]
  | single a k =>
    have h : (monomial (Finsupp.single a k) r : MvPolynomial (ι × σ) R) = C r * X a ^ k := by
      rw [C_mul_X_pow_eq_monomial]
    have hs : shells (Finsupp.single a k) = Finsupp.single a.1 k := Finsupp.mapDomain_single
    rw [h, hs, ← C_mul_X_pow_eq_monomial]
    simp [graded, collapse, algebraMap_apply, algebraMap_eq, mul_pow]
    ring

omit [Fintype ι] in
theorem coeff_graded (n : ι →₀ ℕ) (f : MvPolynomial (ι × σ) R) :
    (graded f).coeff n = collapse (part n f) := by
  induction f using MvPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, MvPolynomial.coeff_add, hp, hq, map_add, map_add]
  | monomial d r =>
    rw [graded_monomial, coeff_monomial, part_monomial]
    split_ifs <;> simp

omit [DecidableEq ι] [DecidableEq σ] in
theorem graded_spread {N : ℕ} {p : MvPolynomial σ R} (hp : p.IsHomogeneous N) :
    graded (spread (ι := ι) p) = (∑ i, X i) ^ N * C p := by
  have h : (graded.comp (spread (ι := ι) (R := R) (σ := σ)))
      = aeval fun s => (∑ i, X i : MvPolynomial ι (MvPolynomial σ R)) * C (X s) := by
    ext1 s
    simp [graded, spread, sum_mul]
  have h' : graded (spread (ι := ι) p) = _ := DFunLike.congr_fun h p
  rw [h']
  conv_lhs => rw [p.as_sum]
  conv_rhs => rw [p.as_sum]
  rw [map_sum, map_sum, mul_sum]
  refine sum_congr rfl fun d hd => ?_
  have hd' : d.sum (fun _ k => k) = N := by
    have := hp (mem_support_iff.1 hd)
    simpa [Finsupp.weight_apply] using this
  rw [aeval_monomial, monomial_eq, C_mul, ← hd']
  simp only [Finsupp.prod, Finsupp.sum, mul_pow, prod_mul_distrib, prod_pow_eq_pow_sum, map_prod,
    map_pow, algebraMap_apply, algebraMap_eq]
  ring

theorem coeff_sum_pow {S : Type*} [CommRing S] (n : ι →₀ ℕ) :
    ((∑ i, X i : MvPolynomial ι S) ^ (∑ i, n i)).coeff n = Nat.multinomial univ n := by
  rw [sum_pow_eq_sum_piAntidiag, coeff_sum, sum_eq_single (n : ι → ℕ)]
  · have h : (∏ i, X i ^ n i : MvPolynomial ι S) = monomial n 1 := by
      rw [monomial_eq]; simp [Finsupp.prod_fintype]
    rw [h, ← map_natCast (C (σ := ι) (R := S)), coeff_C_mul, coeff_monomial]
    simp
  · intro k _ hk
    have h : (∏ i, X i ^ k i : MvPolynomial ι S) = monomial (Finsupp.equivFunOnFinite.symm k) 1 := by
      rw [monomial_eq]; simp [Finsupp.prod_fintype]
    rw [h, ← map_natCast (C (σ := ι) (R := S)), coeff_C_mul, coeff_monomial, if_neg, mul_zero]
    rintro rfl
    exact hk rfl
  · intro h; simp at h

/-- **The norm operator is a scalar in each shell.** With nucleon `i` in shell `n i`, setting the
coordinates equal returns `p` times the multinomial coefficient. -/
theorem collapse_part_spread (n : ι →₀ ℕ) {p : MvPolynomial σ R}
    (hp : p.IsHomogeneous (∑ i, n i)) :
    collapse (part n (spread p)) = (Nat.multinomial univ n : MvPolynomial σ R) * p := by
  rw [← coeff_graded, graded_spread hp, mul_comm, coeff_C_mul, coeff_sum_pow, mul_comm]

/-- The weight of the part of the cluster state with nucleon `i` in shell `n i`. -/
theorem form_part_spread (n : ι →₀ ℕ) {p : MvPolynomial σ R} (p' : MvPolynomial σ R)
    (hp : p.IsHomogeneous (∑ i, n i)) :
    form (spread p') (part n (spread (ι := ι) p)) = Nat.multinomial univ n * form p' p := by
  rw [form_spread, collapse_part_spread n hp, ← nsmul_eq_mul, map_nsmul, nsmul_eq_mul]

/-- The weight of the whole cluster state, before the daughter blocks anything. -/
theorem form_spread_spread {N : ℕ} {p : MvPolynomial σ R} (p' : MvPolynomial σ R)
    (hp : p.IsHomogeneous N) :
    form (spread p') (spread (ι := ι) p) = (Fintype.card ι : R) ^ N * form p' p := by
  have h : collapse (spread (ι := ι) p) = (Fintype.card ι ^ N : ℕ) • p := by
    have h1 : (collapse.comp (spread (ι := ι) (R := R) (σ := σ)))
        = aeval fun s => C (Fintype.card ι : R) * X s := by
      ext1 s
      simp [collapse, spread]
    have h2 : collapse (spread (ι := ι) p) = _ := DFunLike.congr_fun h1 p
    rw [h2]
    conv_lhs => rw [p.as_sum]
    conv_rhs => rw [p.as_sum]
    rw [map_sum, smul_sum]
    refine sum_congr rfl fun d hd => ?_
    have hd' : d.sum (fun _ k => k) = N := by
      have := hp (mem_support_iff.1 hd)
      simpa [Finsupp.weight_apply] using this
    rw [aeval_monomial, monomial_eq, nsmul_eq_mul, ← hd', Nat.cast_pow,
      ← map_natCast (C (σ := σ) (R := R))]
    simp only [Finsupp.prod, Finsupp.sum, mul_pow, prod_mul_distrib, prod_pow_eq_pow_sum,
      algebraMap_eq]
    ring
  rw [form_spread, h, map_nsmul, nsmul_eq_mul, Nat.cast_pow]

end Cluster

end QOU.Nuclear.AlphaNormOperator
