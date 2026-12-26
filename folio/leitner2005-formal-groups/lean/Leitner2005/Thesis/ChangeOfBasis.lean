import Leitner2005.Thesis.DistMultBasis
import Mathlib.Data.Finsupp.Lex

/-!
# The change-of-basis procedure of Proposition 5.1.3

`DistMultBasis.multiplicativeBasis` proves that the ordered products `δ^J_<` form a basis of
`Dist(G)`. This file formalises the procedure that computes the coordinates of a distribution `f`
in that basis (Proposition 5.1.3, lines 1–6, with the divisor `J!_p` of Erratum E5.5):

* while `f ≠ 0`, let `J = LM(f)` be its leading monomial and `LC(f)` its leading coefficient;
* record `γ_J = LC(f) / J!_p` and replace `f` by `f - γ_J δ^J_<`.

The monomial order is any total order on multi-indices that refines the total degree
(`DegreeOrder`); the thesis's graded lexicographic order on `p`-adic digits is one
(`padicOrder`).

* `reduce_step_lt`: one pass makes the leading monomial strictly smaller;
* `reduce`: the procedure, as a function by well-founded recursion on the leading monomial;
* `sum_reduce`: its output satisfies `f = ∑_J γ_J δ^J_<`;
* `reduce_eq_repr`: so it is the coordinate vector of `f` in `multiplicativeBasis`.

-- Ref: [leitner2005] Proposition 5.1.3; [dieudonne1973] Ch. II, §2
-/

set_option autoImplicit false

namespace Leitner2005.Thesis.ChangeOfBasis

open FormalGroups Leitner2005.Thesis.DistFiltration Leitner2005.Thesis.DistMultBasis

noncomputable section

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- A total order on multi-indices that refines the total degree, given by an injective key. -/
structure DegreeOrder (ι : Type*) [Fintype ι] (M : Type*) [LinearOrder M] where
  /-- The key by which multi-indices are compared. -/
  key : (ι →₀ ℕ) → M
  key_injective : Function.Injective key
  key_lt : ∀ {I J : ι →₀ ℕ}, I.degree < J.degree → key I < key J

namespace DegreeOrder

variable {M : Type*} [LinearOrder M] (o : DegreeOrder ι M)

omit [DecidableEq ι] in
theorem degree_le {I J : ι →₀ ℕ} (h : o.key I ≤ o.key J) : I.degree ≤ J.degree := by
  by_contra hlt
  exact absurd (o.key_lt (not_le.mp hlt)) (not_lt.mpr h)

omit [DecidableEq ι] in
theorem finite_le (J : ι →₀ ℕ) : {I : ι →₀ ℕ | o.key I ≤ o.key J}.Finite := by
  refine Set.Finite.subset (Finsupp.finite_of_degree_le J.degree) fun I hI => ?_
  exact o.degree_le hI

/-- The number of multi-indices up to `J`. -/
def rank (J : ι →₀ ℕ) : ℕ := {I : ι →₀ ℕ | o.key I ≤ o.key J}.ncard

omit [DecidableEq ι] in
theorem rank_lt {I J : ι →₀ ℕ} (h : o.key I < o.key J) : o.rank I < o.rank J := by
  refine Set.ncard_lt_ncard ⟨fun K hK => le_trans hK h.le, fun hsub => ?_⟩ (o.finite_le J)
  exact absurd (hsub (le_refl (o.key J))) (not_le.mpr h)

omit [DecidableEq ι] in
theorem exists_lead (f : Dist R ι) (hf : f.support.Nonempty) :
    ∃ J ∈ f.support, ∀ K ∈ f.support, o.key K ≤ o.key J :=
  Finset.exists_max_image f.support o.key hf

/-- The leading monomial of a nonzero distribution. -/
def LM (f : Dist R ι) (hf : f.support.Nonempty) : ι →₀ ℕ := (o.exists_lead f hf).choose

omit [DecidableEq ι] in
theorem LM_mem (f : Dist R ι) (hf : f.support.Nonempty) : o.LM f hf ∈ f.support :=
  (o.exists_lead f hf).choose_spec.1

omit [DecidableEq ι] in
theorem le_LM (f : Dist R ι) (hf : f.support.Nonempty) {K : ι →₀ ℕ} (hK : K ∈ f.support) :
    o.key K ≤ o.key (o.LM f hf) :=
  (o.exists_lead f hf).choose_spec.2 K hK

/-- The termination measure: `0` for `f = 0`, and the rank of the leading monomial otherwise. -/
def size (f : Dist R ι) : ℕ := if hf : f.support.Nonempty then o.rank (o.LM f hf) + 1 else 0

end DegreeOrder

section Reduction

variable {M : Type*} [LinearOrder M] (o : DegreeOrder ι M)
  {b : (ι →₀ ℕ) → Dist R ι} {u v : (ι →₀ ℕ) → R}

omit [Fintype ι] [DecidableEq ι] in
/-- `HasLead.apply_eq` with no decidability assumption. -/
theorem lead_apply {μ : Dist R ι} {a : R} {d K : ι →₀ ℕ} (h : HasLead μ a d)
    (hK : d.degree ≤ K.degree) : μ K = (a • Finsupp.single d (1 : R)) K := by
  rw [HasLead, filtLt, Finsupp.mem_supported] at h
  by_contra hne
  exact absurd (h (Finsupp.mem_support_iff.mpr
    (by rw [Finsupp.sub_apply]; exact sub_ne_zero.mpr hne))) (not_lt.mpr hK)

omit [DecidableEq ι] in
/-- **One pass cancels the leading term and changes only smaller ones.** -/
theorem reduce_step_lt (hb : ∀ J, HasLead (b J) (u J) J) (huv : ∀ J, v J * u J = 1)
    (f : Dist R ι) (hf : f.support.Nonempty) :
    ∀ K ∈ (f - (f (o.LM f hf) * v (o.LM f hf)) • b (o.LM f hf)).support,
      o.key K < o.key (o.LM f hf) := by
  intro K hK
  set J := o.LM f hf
  by_contra hlt
  have hle : o.key J ≤ o.key K := not_lt.mp hlt
  refine Finsupp.mem_support_iff.mp hK ?_
  rw [Finsupp.sub_apply, Finsupp.smul_apply, lead_apply (hb J) (o.degree_le hle), Finsupp.smul_apply,
    smul_eq_mul, smul_eq_mul]
  obtain hKJ | hKJ := eq_or_ne J K
  · rw [← hKJ, Finsupp.single_eq_same, mul_one, mul_assoc, huv, mul_one, sub_self]
  · rw [Finsupp.single_eq_of_ne (Ne.symm hKJ), mul_zero, mul_zero, sub_zero]
    by_contra hne
    exact hKJ (o.key_injective (le_antisymm hle (o.le_LM f hf (Finsupp.mem_support_iff.mpr hne))))

omit [DecidableEq ι] in
theorem size_step_lt (hb : ∀ J, HasLead (b J) (u J) J) (huv : ∀ J, v J * u J = 1)
    (f : Dist R ι) (hf : f.support.Nonempty) :
    o.size (f - (f (o.LM f hf) * v (o.LM f hf)) • b (o.LM f hf)) < o.size f := by
  rw [DegreeOrder.size, DegreeOrder.size, dif_pos hf]
  split_ifs with hg
  · exact Nat.succ_lt_succ (o.rank_lt (reduce_step_lt o hb huv f hf _ (o.LM_mem _ hg)))
  · exact Nat.succ_pos _

/-- **The reduction procedure** for a family `b J = u_J δ_J + (lower degree)`, `v_J = u_J⁻¹`.
Each pass records `LC(f) · v_J` at `J = LM(f)` and subtracts that multiple of `b J`. -/
def reduce (hb : ∀ J, HasLead (b J) (u J) J) (huv : ∀ J, v J * u J = 1) (f : Dist R ι) :
    (ι →₀ ℕ) →₀ R :=
  if hf : f.support.Nonempty then
    Finsupp.single (o.LM f hf) (f (o.LM f hf) * v (o.LM f hf)) +
      reduce hb huv (f - (f (o.LM f hf) * v (o.LM f hf)) • b (o.LM f hf))
  else 0
termination_by o.size f
decreasing_by exact size_step_lt o hb huv f hf

omit [DecidableEq ι] in
/-- The output of the procedure expresses `f` in the family `b`. -/
theorem sum_reduce (hb : ∀ J, HasLead (b J) (u J) J) (huv : ∀ J, v J * u J = 1) (f : Dist R ι) :
    Finsupp.linearCombination R b (reduce o hb huv f) = f := by
  induction hn : o.size f using Nat.strong_induction_on generalizing f with
  | _ n ih =>
    rw [reduce]
    split_ifs with hf
    · rw [map_add, Finsupp.linearCombination_single,
        ih _ (hn ▸ size_step_lt o hb huv f hf) _ rfl, add_sub_cancel]
    · rw [map_zero, eq_comm, ← Finsupp.support_eq_empty]
      exact Finset.not_nonempty_iff_eq_empty.mp hf

end Reduction

/-! ### Proposition 5.1.3, the procedure -/

section Thesis

variable {M : Type*} [LinearOrder M] (o : DegreeOrder ι M) (G : FormalGroupLaw R ι)
  (p : ℕ) [Fact p.Prime] [CharP R p] {xs : List ι}

theorem inverse_mul_pFactorial (J : ι →₀ ℕ) :
    Ring.inverse ((pFactorialMulti p J : ℕ) : R) * ((pFactorialMulti p J : ℕ) : R) = 1 :=
  Ring.inverse_mul_cancel _ (isUnit_pFactorialMulti J)

/-- The coordinates `γ_J` that the procedure of Proposition 5.1.3 returns for `f`, with the
divisor `J!_p` at the current leading monomial `J`. -/
def changeOfBasis (hxs : xs.Nodup) (hcov : ∀ i, i ∈ xs) (f : Dist R ι) : (ι →₀ ℕ) →₀ R :=
  reduce o (mulBasis_hasLead G (p := p) hxs hcov) (inverse_mul_pFactorial (R := R) p) f

/-- **Proposition 5.1.3.** The ordered products `δ^J_<` form a basis of `Dist(G)`, and for every
monomial order refining the degree the procedure ends and returns the coordinates in that basis:
for each `f`, `f = ∑_J γ_J δ^J_<` with `γ` its output. In particular this holds for the input
`f = δ_{x^I}` of the algorithm. -/
theorem change_of_basis (hxs : xs.Nodup) (hcov : ∀ i, i ∈ xs) :
    (∀ J, multiplicativeBasis G p hxs hcov J = mulBasis G p J xs) ∧
    (∀ f : Dist R ι, changeOfBasis o G p hxs hcov f =
      (multiplicativeBasis G p hxs hcov).repr f) ∧
    (∀ f : Dist R ι, (changeOfBasis o G p hxs hcov f).sum (fun J c => c • mulBasis G p J xs) = f) ∧
    (∀ (f : Dist R ι) (hf : f.support.Nonempty),
      changeOfBasis o G p hxs hcov f =
        Finsupp.single (o.LM f hf)
            (f (o.LM f hf) * Ring.inverse ((pFactorialMulti p (o.LM f hf) : ℕ) : R)) +
          changeOfBasis o G p hxs hcov
            (f - (f (o.LM f hf) * Ring.inverse ((pFactorialMulti p (o.LM f hf) : ℕ) : R)) •
              mulBasis G p (o.LM f hf) xs)) := by
  have hsum : ∀ f : Dist R ι,
      Finsupp.linearCombination R (fun J => mulBasis G p J xs) (changeOfBasis o G p hxs hcov f)
        = f := fun f =>
    sum_reduce o (mulBasis_hasLead G (p := p) hxs hcov) (inverse_mul_pFactorial (R := R) p) f
  refine ⟨multiplicativeBasis_apply G p hxs hcov, fun f => ?_, hsum, fun f hf => ?_⟩
  · have hfun : (fun J => mulBasis G p J xs) = ⇑(multiplicativeBasis G p hxs hcov) :=
      funext fun J => (multiplicativeBasis_apply G p hxs hcov J).symm
    have h := hsum f
    rw [hfun] at h
    conv_rhs => rw [← h]
    exact ((multiplicativeBasis G p hxs hcov).repr_linearCombination _).symm
  · rw [changeOfBasis, reduce, dif_pos hf]
    rfl

end Thesis

/-! ### The thesis's monomial order -/

section PadicOrder

variable {κ : Type*} [Fintype κ] [LinearOrder κ]

/-- The `p`-adic digits of a multi-index, indexed by the pairs `(i, r)` with the largest pair
first. -/
def digitKey (p : ℕ) (hp : 1 < p) (I : κ →₀ ℕ) : (κ ×ₗ ℕ)ᵒᵈ →₀ ℕ :=
  Finsupp.onFinset
    ((Finset.univ ×ˢ Finset.range (I.degree + 1)).image fun x : κ × ℕ =>
      OrderDual.toDual (toLex x))
    (fun x => I (ofLex (OrderDual.ofDual x)).1 / p ^ (ofLex (OrderDual.ofDual x)).2 % p)
    (by
      intro x hx
      refine Finset.mem_image.mpr ⟨ofLex (OrderDual.ofDual x), ?_, rfl⟩
      refine Finset.mem_product.mpr ⟨Finset.mem_univ _, Finset.mem_range.mpr ?_⟩
      by_contra hr
      refine hx ?_
      beta_reduce
      have h1 : I (ofLex (OrderDual.ofDual x)).1 ≤ I.degree := Finsupp.le_degree _ _
      have h2 : I (ofLex (OrderDual.ofDual x)).1 < p ^ (ofLex (OrderDual.ofDual x)).2 :=
        lt_of_le_of_lt (h1.trans (by omega)) (Nat.lt_pow_self hp)
      rw [Nat.div_eq_of_lt h2, Nat.zero_mod])

theorem exists_digit_ne_zero (p : ℕ) (hp : 1 < p) (c : ℕ) :
    c ≠ 0 → ∃ r, c / p ^ r % p ≠ 0 := by
  induction c using Nat.strong_induction_on with
  | _ c ih =>
    intro hc
    by_cases h0 : c % p = 0
    · have hq : c / p ≠ 0 := fun hq => hc (by rw [← Nat.div_add_mod c p, h0, hq, mul_zero])
      obtain ⟨r, hr⟩ := ih _ (Nat.div_lt_self (Nat.pos_of_ne_zero hc) hp) hq
      exact ⟨r + 1, by rwa [pow_succ', ← Nat.div_div_eq_div_mul]⟩
    · exact ⟨0, by simpa using h0⟩

/-- A number is determined by its digits. -/
theorem eq_of_digits (p : ℕ) (hp : 1 < p) (a : ℕ) :
    ∀ b : ℕ, (∀ r, a / p ^ r % p = b / p ^ r % p) → a = b := by
  induction a using Nat.strong_induction_on with
  | _ a ih =>
    intro b h
    have h0 : a % p = b % p := by simpa using h 0
    have hs : ∀ r, a / p / p ^ r % p = b / p / p ^ r % p := fun r => by
      simpa only [Nat.div_div_eq_div_mul, ← pow_succ'] using h (r + 1)
    have hdiv : a / p = b / p := by
      rcases Nat.eq_zero_or_pos a with rfl | ha
      · by_contra hne
        rw [Nat.zero_div] at hne hs
        obtain ⟨r, hr⟩ : ∃ r, b / p / p ^ r % p ≠ 0 :=
          exists_digit_ne_zero p hp (b / p) (Ne.symm hne)
        exact hr (by rw [← hs r, Nat.zero_div, Nat.zero_mod])
      · exact ih _ (Nat.div_lt_self ha hp) _ hs
    rw [← Nat.div_add_mod a p, ← Nat.div_add_mod b p, h0, hdiv]

theorem digitKey_injective (p : ℕ) (hp : 1 < p) :
    Function.Injective (digitKey (κ := κ) p hp) := by
  intro I J h
  ext i
  refine eq_of_digits p hp _ _ fun r => ?_
  exact DFunLike.congr_fun h (OrderDual.toDual (toLex (i, r)))

/-- **The thesis's order**: compare total degrees first, then the `p`-adic digits
lexicographically, where `(i, r) < (j, s)` if `i < j`, or `i = j` and `r < s`. -/
def padicOrder (p : ℕ) (hp : 1 < p) : DegreeOrder κ (ℕ ×ₗ Lex ((κ ×ₗ ℕ)ᵒᵈ →₀ ℕ)) where
  key I := toLex (I.degree, toLex (digitKey p hp I))
  key_injective _ _ h := digitKey_injective p hp (congrArg (fun x => ofLex (ofLex x).2) h)
  key_lt h := Prod.Lex.toLex_lt_toLex.mpr (Or.inl h)

end PadicOrder

end

end Leitner2005.Thesis.ChangeOfBasis
