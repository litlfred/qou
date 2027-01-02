import Mathlib.Tactic.NoncommRing
import MathlibExt.TangentDerivations
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.MvPolynomial.EulerIdentity
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.Algebra.Order.Antidiag.Finsupp

/-!
# Left-invariant differential operators and polynomials

`A` is a commutative bialgebra over a commutative ring `R`, `𝔪` the kernel of the counit `ε`. A *frame* consists of left-invariant
derivations `L₁, …, L_d` and elements `t₁, …, t_d` of `𝔪` with `ε(Lᵢ tⱼ) = δᵢⱼ` that span `𝔪` modulo `𝔪²`. For the coordinate algebra of a
smooth group these are a basis of the invariant derivations and coordinates at the identity.

Let the positive integers be units in `R`. Then

* the ordered monomials `L₁^α₁ ⋯ L_d^α_d` are linearly independent, and those with `∑ αᵢ ≤ n` are a basis of the left-invariant
  differential operators of order at most `n` (`operators_every_item`, 1 and 2);
* the operator `S p` of a polynomial `p` satisfies `S p ∘ S q = S (p q + r)` with `deg r < deg p + deg q` (3). So the graded algebra of the
  filtration by the order is the polynomial ring.

*Proof.* A left-invariant operator `P` is determined by the functional `ε ∘ P`. A differential operator of order `≤ n` maps `𝔪^(n+1)` into
`𝔪`. For a word `w` of length `n` and a homogeneous polynomial `f` of degree `n`, `ε(L_w f(t))` is the value of `∂_w f`, because each
`Lᵢ` acts
on `𝔪^k / 𝔪^(k+1)` as `∂ᵢ`. So the matrix of the pairing between the ordered monomials and the monomials in `t` is triangular, with
products of factorials on the diagonal, and `P` minus a combination of monomials of degree `n` has order `≤ n - 1`. ∎
-/

set_option autoImplicit false

open Coalgebra TensorProduct MvPolynomial

-- Mathlib 4.35: the bilinear-map group `M →ₗ N →ₗ End A` needs one more pending synthesis level.
set_option maxSynthPendingDepth 3

namespace MathlibExt.InvariantOperators

open MathlibExt.TangentDerivations

/-- `coeff m p`: the coefficient of the monomial `m` in `p` (Mathlib 4.35 spells it `p.coeff m`; this
keeps the earlier spelling). -/
local macro "coeff " m:term:max p:term:max : term => `(($p).coeff $m)

variable {R A : Type*} [CommRing R] [CommRing A] [Bialgebra R A] {d : ℕ}

variable (R A) in
/-- The kernel of the counit. -/
noncomputable def aug : Ideal A := RingHom.ker (Bialgebra.counitAlgHom R A)

theorem mem_aug {a : A} : a ∈ aug R A ↔ counit (R := R) a = 0 := Iff.rfl

/-- Invariant derivations and elements that are dual at the identity. -/
structure IsFrame (L : Fin d → Derivation R A A) (t : Fin d → A) : Prop where
  inv : ∀ i, LeftInvariant (R := R) (L i).toLinearMap
  counit_t : ∀ i, counit (R := R) (t i) = 0
  dual : ∀ i j, counit (R := R) (L i (t j)) = if i = j then 1 else 0
  gen : ∀ a : A, counit (R := R) a = 0 → ∃ c : Fin d → R, a - ∑ j, c j • t j ∈ aug R A ^ 2

/-- Differential operators of order at most `n`. -/
def DiffOp : ℕ → Module.End R A → Prop
  | 0, P => ∀ a f, P (a * f) = a * P f
  | n + 1, P => ∀ a, DiffOp n (P * LinearMap.mulLeft R a - LinearMap.mulLeft R a * P)

/-! ### Differential operators -/

theorem DiffOp.add : ∀ {n : ℕ} {P Q : Module.End R A}, DiffOp n P → DiffOp n Q → DiffOp n (P + Q)
  | 0, P, Q, hP, hQ => fun a f => by rw [LinearMap.add_apply, hP, hQ, LinearMap.add_apply, mul_add]
  | n + 1, P, Q, hP, hQ => fun a => by
    rw [show (P + Q) * LinearMap.mulLeft R a - LinearMap.mulLeft R a * (P + Q) = (P * LinearMap.mulLeft R a - LinearMap.mulLeft R a * P) +
      (Q * LinearMap.mulLeft R a - LinearMap.mulLeft R a * Q) by noncomm_ring]
    exact (hP a).add (hQ a)

theorem DiffOp.mul_left : ∀ {n : ℕ} {P : Module.End R A} (b : A), DiffOp n P → DiffOp n (LinearMap.mulLeft R b * P)
  | 0, P, b, hP => fun a f => by
    change b * P (a * f) = a * (b * P f)
    rw [hP, mul_left_comm]
  | n + 1, P, b, hP => fun a => by
    have e : LinearMap.mulLeft R b * P * LinearMap.mulLeft R a - LinearMap.mulLeft R a * (LinearMap.mulLeft R b * P) =
        LinearMap.mulLeft R b * (P * LinearMap.mulLeft R a - LinearMap.mulLeft R a * P) := LinearMap.ext fun f => by
      change b * P (a * f) - a * (b * P f) = b * (P (a * f) - a * P f)
      ring
    rw [e]; exact (hP a).mul_left b

theorem DiffOp.zero : ∀ n : ℕ, DiffOp n (0 : Module.End R A)
  | 0 => fun a f => by simp
  | n + 1 => fun a => by rw [zero_mul, mul_zero, sub_zero]; exact DiffOp.zero n

theorem DiffOp.smul {n : ℕ} {P : Module.End R A} (r : R) (hP : DiffOp n P) : DiffOp n (r • P) := by
  have e : r • P = LinearMap.mulLeft R (algebraMap R A r) * P := LinearMap.ext fun f => Algebra.smul_def r (P f)
  rw [e]; exact hP.mul_left _

theorem DiffOp.succ : ∀ {n : ℕ} {P : Module.End R A}, DiffOp n P → DiffOp (n + 1) P
  | 0, P, hP => fun a => by
    have e : P * LinearMap.mulLeft R a - LinearMap.mulLeft R a * P = 0 := LinearMap.ext fun f => by
      change P (a * f) - a * P f = 0
      rw [hP, sub_self]
    rw [e]; exact DiffOp.zero 0
  | n + 1, P, hP => fun a => (hP a).succ

theorem DiffOp.mono {n m : ℕ} (h : n ≤ m) {P : Module.End R A} (hP : DiffOp n P) : DiffOp m P := by
  induction h with
  | refl => exact hP
  | step _ ih => exact ih.succ

theorem DiffOp.der (E : Derivation R A A) : ∀ {n : ℕ} {P : Module.End R A}, DiffOp n P → DiffOp (n + 1) (E.toLinearMap * P)
  | 0, P, hP => fun a => by
    have e : E.toLinearMap * P * LinearMap.mulLeft R a - LinearMap.mulLeft R a * (E.toLinearMap * P) =
        LinearMap.mulLeft R (E a) * P := LinearMap.ext fun f => by
      change E (P (a * f)) - a * E (P f) = E a * P f
      rw [hP, E.leibniz, smul_eq_mul, smul_eq_mul]; ring
    rw [e]; exact hP.mul_left _
  | n + 1, P, hP => fun a => by
    have e : E.toLinearMap * P * LinearMap.mulLeft R a - LinearMap.mulLeft R a * (E.toLinearMap * P) =
        E.toLinearMap * (P * LinearMap.mulLeft R a - LinearMap.mulLeft R a * P) + LinearMap.mulLeft R (E a) * P := LinearMap.ext fun f => by
      change E (P (a * f)) - a * E (P f) = E (P (a * f) - a * P f) + E a * P f
      rw [map_sub, E.leibniz, smul_eq_mul, smul_eq_mul]; ring
    rw [e]; exact (DiffOp.der E (hP a)).add (hP.mul_left _)

/-- An operator of order `≤ n` maps `I^(n+1)` into `I`. -/
theorem DiffOp.map_pow (I : Ideal A) : ∀ {n : ℕ} {P : Module.End R A}, DiffOp n P → ∀ f ∈ I ^ (n + 1), P f ∈ I
  | 0, P, hP, f, hf => by
    rw [zero_add, pow_one] at hf
    rw [← mul_one f, hP]; exact I.mul_mem_right _ hf
  | n + 1, P, hP, f, hf => by
    rw [pow_succ'] at hf
    refine Submodule.mul_induction_on hf (fun x hx y hy => ?_) fun x y hx hy => by rw [map_add]; exact I.add_mem hx hy
    have h := DiffOp.map_pow I (hP x) y hy
    have e : P (x * y) = (P * LinearMap.mulLeft R x - LinearMap.mulLeft R x * P) y + x * P y := (sub_add_cancel (P (x * y)) (x * P y)).symm
    rw [e]; exact I.add_mem h (I.mul_mem_right _ hx)

/-! ### Words -/

/-- The product of the operators of a word. -/
def word {B : Type*} [Monoid B] (f : Fin d → B) (w : List (Fin d)) : B := (w.map f).prod

/-- The number of times that each letter occurs. -/
noncomputable def cnt (w : List (Fin d)) : Fin d →₀ ℕ := Finsupp.equivFunOnFinite.symm fun i => w.count i

@[simp] theorem cnt_apply (w : List (Fin d)) (i : Fin d) : cnt w i = w.count i := rfl

/-- The word with `α i` letters `i`, in increasing order. -/
def wd (α : Fin d →₀ ℕ) : List (Fin d) := (List.finRange d).flatMap fun i => List.replicate (α i) i

theorem cnt_wd (α : Fin d →₀ ℕ) : cnt (wd α) = α := by
  ext i
  rw [cnt_apply, wd, List.count_flatMap]
  have h : (List.count i ∘ fun j => List.replicate (α j) j) = fun j => if j = i then α i else 0 := funext fun j => by
    simp only [Function.comp_apply, List.count_replicate, beq_iff_eq]
    split_ifs with h
    · rw [h]
    · rfl
  rw [h, ← List.ofFn_eq_map, List.sum_ofFn, Finset.sum_ite_eq' Finset.univ i, if_pos (Finset.mem_univ _)]

theorem length_eq (w : List (Fin d)) : w.length = (cnt w).degree := by
  rw [Finsupp.degree_eq_sum]
  simpa using (Multiset.sum_count_eq_card (s := Finset.univ) (m := (w : Multiset (Fin d))) fun _ _ => Finset.mem_univ _).symm

theorem length_wd (α : Fin d →₀ ℕ) : (wd α).length = α.degree := by rw [length_eq, cnt_wd]

theorem perm_wd (w : List (Fin d)) : w.Perm (wd (cnt w)) :=
  List.perm_iff_count.2 fun i => (DFunLike.congr_fun (cnt_wd (cnt w)) i).symm

theorem word_wd {B : Type*} [Monoid B] (f : Fin d → B) (α : Fin d →₀ ℕ) : word f (wd α) = (List.ofFn fun i => f i ^ α i).prod := by
  rw [word, wd, List.map_flatMap, List.flatMap_def, List.prod_flatten, List.map_map, List.ofFn_eq_map]
  refine congrArg _ (List.map_congr_left fun i _ => ?_)
  simp

theorem word_cons {B : Type*} [Monoid B] (f : Fin d → B) (i : Fin d) (w : List (Fin d)) : word f (i :: w) = f i * word f w := by
  rw [word, word, List.map_cons, List.prod_cons]

theorem word_append {B : Type*} [Monoid B] (f : Fin d → B) (v w : List (Fin d)) : word f (v ++ w) = word f v * word f w := by
  rw [word, word, word, List.map_append, List.prod_append]

/-! ### Partial derivatives -/

theorem coeff_pderiv (i : Fin d) (γ : Fin d →₀ ℕ) (p : MvPolynomial (Fin d) R) :
    coeff γ (pderiv i p) = ((γ i + 1 : ℕ) : R) * coeff (γ + Finsupp.single i 1) p := by
  induction p using MvPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, MvPolynomial.coeff_add, MvPolynomial.coeff_add, hp, hq, mul_add]
  | monomial s a =>
    rw [pderiv_monomial, coeff_monomial, coeff_monomial]
    by_cases h : s = γ + Finsupp.single i 1
    · subst h
      rw [if_pos (add_tsub_cancel_right _ _), if_pos rfl, mul_comm]
      simp
    · rw [if_neg h, mul_zero]
      by_cases h0 : s i = 0
      · rw [h0, Nat.cast_zero, mul_zero, ite_self]
      · refine if_neg fun e => h ?_
        rw [← e, tsub_add_cancel_of_le]
        exact Finsupp.single_le_iff.2 (Nat.one_le_iff_ne_zero.2 h0)

/-- The partial derivatives, as operators. -/
noncomputable def pd (i : Fin d) : Module.End R (MvPolynomial (Fin d) R) := (pderiv i).toLinearMap

theorem pd_comm (i j : Fin d) : Commute (pd (R := R) i) (pd j) := LinearMap.ext fun p => by
  change pderiv i (pderiv j p) = pderiv j (pderiv i p)
  ext γ
  simp only [coeff_pderiv, Finsupp.add_apply]
  rw [add_right_comm γ, ← mul_assoc, ← mul_assoc]
  congr 1
  by_cases h : i = j
  · subst h; rfl
  · rw [Finsupp.single_eq_of_ne h, Finsupp.single_eq_of_ne (Ne.symm h), add_zero, add_zero, mul_comm]

theorem word_pd_perm {v w : List (Fin d)} (h : v.Perm w) : word (pd (R := R)) v = word pd w := by
  induction h with
  | nil => rfl
  | cons i _ ih => rw [word_cons, word_cons, ih]
  | swap i j w => rw [word_cons, word_cons, word_cons, word_cons, ← mul_assoc, ← mul_assoc, (pd_comm j i).eq]
  | trans _ _ h1 h2 => exact h1.trans h2

theorem degree_of_homog {k : ℕ} {p : MvPolynomial (Fin d) R} (h : p.IsHomogeneous k) {s : Fin d →₀ ℕ} (hs : coeff s p ≠ 0) :
    s.degree = k := by
  rw [Finsupp.degree_eq_weight_one]; exact h hs

theorem coeff_word (w : List (Fin d)) : ∀ γ : Fin d →₀ ℕ, ∃ N : ℕ, 0 < N ∧ ∀ p : MvPolynomial (Fin d) R,
    coeff γ (word pd w p) = (N : R) * coeff (γ + cnt w) p := by
  induction w with
  | nil => exact fun γ => ⟨1, one_pos, fun p => by
      have h : cnt ([] : List (Fin d)) = 0 := by ext; simp
      rw [h, add_zero, Nat.cast_one, one_mul]; rfl⟩
  | cons i w ih =>
    intro γ
    obtain ⟨N, hN, h⟩ := ih (γ + Finsupp.single i 1)
    refine ⟨(γ i + 1) * N, Nat.mul_pos (Nat.succ_pos _) hN, fun p => ?_⟩
    have e : cnt (i :: w) = Finsupp.single i 1 + cnt w := by
      ext j
      rw [cnt_apply, List.count_cons, Finsupp.add_apply, cnt_apply, add_comm, Finsupp.single_apply]
      simp only [beq_iff_eq]
    rw [word_cons]
    change coeff γ (pderiv i (word pd w p)) = _
    rw [coeff_pderiv, h, e, add_assoc, Nat.cast_mul, mul_assoc]

theorem word_homog (w : List (Fin d)) : ∀ {k : ℕ} {p : MvPolynomial (Fin d) R}, p.IsHomogeneous (w.length + k) →
    (word pd w p).IsHomogeneous k := by
  induction w with
  | nil => intro k p h; rw [List.length_nil, zero_add] at h; exact h
  | cons i w ih =>
    intro k p h
    rw [List.length_cons, add_assoc, add_comm 1 k] at h
    rw [word_cons]
    exact (ih h).pderiv

/-! ### The action on the powers of the augmentation ideal -/

theorem der_pow (E : Derivation R A A) (I : Ideal A) : ∀ (k : ℕ), ∀ a ∈ I ^ (k + 1), E a ∈ I ^ k
  | 0, a, _ => by rw [pow_zero, Ideal.one_eq_top]; trivial
  | k + 1, a, ha => by
    rw [pow_succ] at ha
    refine Submodule.mul_induction_on ha (fun x hx y hy => ?_) fun x y hx hy => by rw [map_add]; exact add_mem hx hy
    rw [E.leibniz, smul_eq_mul, smul_eq_mul]
    refine add_mem (Ideal.mul_mem_right _ _ hx) ?_
    rw [pow_succ, mul_comm y]; exact Ideal.mul_mem_mul (der_pow E I k x hx) hy

variable {L : Fin d → Derivation R A A} {t : Fin d → A}

/-- The operators `Lᵢ`. -/
def op (L : Fin d → Derivation R A A) (i : Fin d) : Module.End R A := (L i).toLinearMap

theorem word_pow (I : Ideal A) (w : List (Fin d)) : ∀ (k : ℕ), ∀ a ∈ I ^ (w.length + k), word (op L) w a ∈ I ^ k := by
  induction w with
  | nil => intro k a ha; rw [List.length_nil, zero_add] at ha; exact ha
  | cons i w ih =>
    intro k a ha
    rw [List.length_cons, add_assoc, add_comm 1 k] at ha
    rw [word_cons]
    exact der_pow (L i) I k _ (ih _ a ha)

theorem counit_word {w : List (Fin d)} {n : ℕ} (h : w.length < n) {f : A} (hf : f ∈ aug R A ^ n) :
    counit (R := R) (word (op L) w f) = 0 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt h
  rw [add_assoc] at hf
  exact mem_aug.1 (Ideal.pow_le_self (Nat.succ_ne_zero k) (word_pow _ w _ _ hf))

theorem monomial_mem (hF : IsFrame L t) (s : Fin d →₀ ℕ) : aeval t (monomial s (1 : R)) ∈ aug R A ^ s.degree := by
  induction s using Finsupp.induction_linear with
  | zero => simp
  | add s s' h h' =>
    rw [← one_mul (1 : R), ← monomial_mul, map_mul, map_add Finsupp.degree, pow_add]
    exact Ideal.mul_mem_mul h h'
  | single i k =>
    rw [← X_pow_eq_monomial, map_pow, aeval_X, Finsupp.degree_single]
    exact Ideal.pow_mem_pow (hF.counit_t i) k

theorem homog_mem (hF : IsFrame L t) {k : ℕ} {p : MvPolynomial (Fin d) R} (h : p.IsHomogeneous k) : aeval t p ∈ aug R A ^ k := by
  rw [p.as_sum, map_sum]
  refine sum_mem fun s hs => ?_
  have e : monomial s (coeff s p) = C (coeff s p) * monomial s 1 := by rw [C_mul_monomial, mul_one]
  rw [e, map_mul]
  refine Ideal.mul_mem_left _ _ ?_
  have hk : s.degree = k := degree_of_homog h (mem_support_iff.1 hs)
  exact hk ▸ monomial_mem hF s

theorem chain (E : Derivation R A A) (p : MvPolynomial (Fin d) R) : E (aeval t p) = ∑ j, aeval t (pderiv j p) * E (t j) := by
  induction p using MvPolynomial.induction_on with
  | C r => rw [aeval_C, E.map_algebraMap]; simp
  | add p q hp hq => simp only [map_add, hp, hq, add_mul, Finset.sum_add_distrib]
  | mul_X p i hp =>
    rw [map_mul, aeval_X, E.leibniz, hp]
    simp only [Derivation.leibniz, smul_eq_mul, map_add, map_mul, aeval_X, add_mul, Finset.sum_add_distrib, pderiv_X, Finset.mul_sum]
    refine congrArg₂ _ ?_ (Finset.sum_congr rfl fun j _ => by ring)
    rw [Finset.sum_eq_single i (fun j _ h => by rw [Pi.single_eq_of_ne (Ne.symm h)]; simp) fun h => absurd (Finset.mem_univ _) h,
      Pi.single_eq_same, map_one, mul_one]

theorem der_symbol (hF : IsFrame L t) (i : Fin d) {k : ℕ} {p : MvPolynomial (Fin d) R} (h : p.IsHomogeneous (k + 1)) :
    L i (aeval t p) - aeval t (pderiv i p) ∈ aug R A ^ (k + 1) := by
  have e : aeval t (pderiv i p) = ∑ j, aeval t (pderiv j p) * if i = j then 1 else 0 := by simp
  rw [chain, e, ← Finset.sum_sub_distrib]
  refine sum_mem fun j _ => ?_
  rw [← mul_sub, pow_succ]
  refine Ideal.mul_mem_mul (homog_mem hF h.pderiv) ?_
  rw [mem_aug, map_sub, hF.dual]
  split_ifs <;> simp

/-- **A word acts on the graded pieces as the word in the partial derivatives.** -/
theorem word_symbol (hF : IsFrame L t) (w : List (Fin d)) : ∀ (k : ℕ) (p : MvPolynomial (Fin d) R), p.IsHomogeneous (w.length + k) →
    word (op L) w (aeval t p) - aeval t (word pd w p) ∈ aug R A ^ (k + 1) := by
  induction w with
  | nil => intro k p _; exact (sub_self (aeval t p)).symm ▸ zero_mem _
  | cons i w ih =>
    intro k p h
    rw [List.length_cons, add_assoc, add_comm 1 k] at h
    rw [word_cons, word_cons]
    have h1 := der_pow (L i) _ _ _ (ih (k + 1) p h)
    have h2 := der_symbol hF i (word_homog w h)
    rw [map_sub] at h1
    have h3 := add_mem h1 h2
    rwa [sub_add_sub_cancel] at h3

theorem counit_aeval (hF : IsFrame L t) (p : MvPolynomial (Fin d) R) : counit (R := R) (aeval t p) = coeff 0 p := by
  induction p using MvPolynomial.induction_on with
  | C r => rw [aeval_C, Bialgebra.counit_algebraMap, coeff_zero_C]
  | add p q hp hq => rw [map_add, map_add, hp, hq, MvPolynomial.coeff_add]
  | mul_X p i _ => rw [map_mul, aeval_X, Bialgebra.counit_mul, hF.counit_t, mul_zero, coeff_mul_X', if_neg (by simp)]

theorem counit_word_aeval (hF : IsFrame L t) {w : List (Fin d)} {p : MvPolynomial (Fin d) R} (h : p.IsHomogeneous w.length) :
    counit (R := R) (word (op L) w (aeval t p)) = coeff 0 (word pd w p) := by
  have h1 := word_symbol hF w 0 p h
  rw [zero_add, pow_one, mem_aug, map_sub, sub_eq_zero, counit_aeval hF] at h1
  exact h1

/-- Modulo `𝔪^(n+1)`, every element of `𝔪^n` is a homogeneous polynomial in the `tᵢ`. -/
theorem exists_homog (hF : IsFrame L t) : ∀ (n : ℕ), ∀ f ∈ aug R A ^ n, ∃ p : MvPolynomial (Fin d) R, p.IsHomogeneous n ∧
    f - aeval t p ∈ aug R A ^ (n + 1)
  | 0, f, _ => ⟨C (counit (R := R) f), isHomogeneous_C _ _, by
      rw [zero_add, pow_one, mem_aug, map_sub, aeval_C, Bialgebra.counit_algebraMap, sub_self]⟩
  | n + 1, f, hf => by
    rw [pow_succ] at hf
    refine Submodule.mul_induction_on hf (fun x hx y hy => ?_) ?_
    · obtain ⟨p, hp, h⟩ := exists_homog hF n x hx
      obtain ⟨c, hc⟩ := hF.gen y (mem_aug.1 hy)
      have hl : (∑ j, C (c j) * X j : MvPolynomial (Fin d) R).IsHomogeneous 1 := IsHomogeneous.sum _ _ _ fun j _ => by
        simpa using (isHomogeneous_C (Fin d) (c j)).mul (isHomogeneous_X R j)
      have el : aeval t (∑ j, C (c j) * X j : MvPolynomial (Fin d) R) = ∑ j, c j • t j := by
        rw [map_sum]; exact Finset.sum_congr rfl fun j _ => by rw [map_mul, aeval_C, aeval_X, Algebra.smul_def]
      refine ⟨p * ∑ j, C (c j) * X j, hp.mul hl, ?_⟩
      rw [map_mul, el, show x * y - aeval t p * ∑ j, c j • t j = (x - aeval t p) * y + aeval t p * (y - ∑ j, c j • t j) by ring]
      refine add_mem ?_ ?_
      · rw [pow_succ]; exact Ideal.mul_mem_mul h hy
      · rw [show n + 1 + 1 = n + 2 from rfl, pow_add]; exact Ideal.mul_mem_mul (homog_mem hF hp) hc
    · rintro x y ⟨p, hp, h⟩ ⟨q, hq, h'⟩
      exact ⟨p + q, hp.add hq, by rw [map_add, add_sub_add_comm]; exact add_mem h h'⟩

/-! ### The operator of a polynomial -/

/-- The linear map that sends the monomial `X^α` to `f₁^α₁ ⋯ f_d^α_d`. -/
noncomputable def ord {B : Type*} [Ring B] [Algebra R B] (f : Fin d → B) : MvPolynomial (Fin d) R →ₗ[R] B :=
  (basisMonomials (Fin d) R).constr R fun α => word f (wd α)

theorem ord_monomial {B : Type*} [Ring B] [Algebra R B] (f : Fin d → B) (α : Fin d →₀ ℕ) (r : R) :
    ord f (monomial α r) = r • word f (wd α) := by
  have e : monomial α r = r • basisMonomials (Fin d) R α := by rw [coe_basisMonomials, smul_monomial, smul_eq_mul, mul_one]
  rw [e, map_smul, ord, Module.Basis.constr_basis]

variable (R d) in
/-- The polynomials of degree less than `n`. -/
def Low (n : ℕ) : Submodule R (MvPolynomial (Fin d) R) where
  carrier := {p | ∀ α : Fin d →₀ ℕ, n ≤ α.degree → coeff α p = 0}
  add_mem' hp hq α h := by rw [MvPolynomial.coeff_add, hp α h, hq α h, add_zero]
  zero_mem' α _ := rfl
  smul_mem' r p hp α h := by rw [coeff_smul, hp α h, smul_zero]

theorem Low_mono {m n : ℕ} (h : m ≤ n) : Low R d m ≤ Low R d n := fun _ hp α hα => hp α (h.trans hα)

theorem monomial_mem_Low {n : ℕ} {α : Fin d →₀ ℕ} (h : α.degree < n) (r : R) : monomial α r ∈ Low R d n := fun β hβ => by
  rw [coeff_monomial, if_neg]
  rintro rfl
  omega

/-- To prove a property of a polynomial of degree less than `n`, it is enough to prove it for monomials. -/
theorem Low_induction {n : ℕ} {M : Submodule R (MvPolynomial (Fin d) R)} (h : ∀ α : Fin d →₀ ℕ, α.degree < n → ∀ r, monomial α r ∈ M) :
    Low R d n ≤ M := fun p hp => by
  rw [p.as_sum]
  exact sum_mem fun α hα => h α (not_le.1 fun hn => mem_support_iff.1 hα (hp α hn)) _

variable (R A) in
/-- The operators `P` with `ε(P f) = 0` for `f ∈ 𝔪^n`. -/
def Kill (n : ℕ) : Submodule R (Module.End R A) where
  carrier := {P | ∀ f ∈ aug R A ^ n, counit (R := R) (P f) = 0}
  add_mem' hP hQ f hf := by rw [LinearMap.add_apply, map_add, hP f hf, hQ f hf, add_zero]
  zero_mem' f _ := by rw [LinearMap.zero_apply, map_zero]
  smul_mem' r P hP f hf := by rw [LinearMap.smul_apply, map_smul, hP f hf, smul_zero]

variable (L) in
/-- The operator of a polynomial. -/
noncomputable def S : MvPolynomial (Fin d) R →ₗ[R] Module.End R A := ord (op L)

theorem S_mem_Kill (n : ℕ) {p : MvPolynomial (Fin d) R} (hp : p ∈ Low R d n) : S L p ∈ Kill R A n :=
  Low_induction (M := (Kill R A n).comap (S L)) (fun α hα r f hf => by
    change counit (R := R) (S L (monomial α r) f) = 0
    rw [S, ord_monomial, LinearMap.smul_apply, map_smul, counit_word (by rwa [length_wd]) hf, smul_zero]) hp

/-- The pairing of the operators with the monomials in `t` is triangular. -/
theorem pairing (hF : IsFrame L t) (β : Fin d →₀ ℕ) : ∃ N : ℕ, 0 < N ∧ ∀ p ∈ Low R d (β.degree + 1),
    counit (R := R) (S L p (aeval t (monomial β (1 : R)))) = (N : R) * coeff β p := by
  obtain ⟨N, hN, h⟩ := coeff_word (R := R) (wd β) 0
  refine ⟨N, hN, fun p hp => ?_⟩
  let F : MvPolynomial (Fin d) R →ₗ[R] R := (counit (R := R)) ∘ₗ (LinearMap.applyₗ (aeval t (monomial β (1 : R)))) ∘ₗ S L -
    (N : R) • lcoeff R β
  refine sub_eq_zero.1 (Low_induction (M := LinearMap.ker F) (fun α hα r => ?_) hp)
  change counit (R := R) (S L (monomial α r) (aeval t (monomial β (1 : R)))) - (N : R) * coeff β (monomial α r) = 0
  rw [S, ord_monomial, LinearMap.smul_apply, map_smul, sub_eq_zero]
  rcases Nat.lt_succ_iff_lt_or_eq.1 hα with hlt | heq
  · rw [counit_word (by rwa [length_wd]) (monomial_mem hF β), smul_zero, coeff_monomial, if_neg (by rintro rfl; omega), mul_zero]
  · have hh : (monomial β (1 : R)).IsHomogeneous (wd α).length := by
      rw [length_wd, heq]; exact isHomogeneous_monomial _ rfl
    rw [counit_word_aeval hF hh]
    by_cases e : α = β
    · subst e
      rw [h, cnt_wd, zero_add, coeff_monomial, if_pos rfl, coeff_monomial, if_pos rfl, smul_eq_mul]; ring
    · obtain ⟨M, _, h'⟩ := coeff_word (R := R) (wd α) 0
      rw [h', cnt_wd, zero_add, coeff_monomial, if_neg (Ne.symm e), coeff_monomial, if_neg e, mul_zero, mul_zero, smul_zero]

theorem Kill_of_monomials (hF : IsFrame L t) {n : ℕ} {P : Module.End R A} (hP : P ∈ Kill R A (n + 1))
    (h : ∀ β : Fin d →₀ ℕ, β.degree = n → counit (R := R) (P (aeval t (monomial β (1 : R)))) = 0) : P ∈ Kill R A n := fun f hf => by
  obtain ⟨p, hp, hr⟩ := exists_homog hF n f hf
  have h1 := hP _ hr
  rw [map_sub, map_sub, sub_eq_zero] at h1
  rw [h1, p.as_sum, map_sum, map_sum, map_sum]
  refine Finset.sum_eq_zero fun s hs => ?_
  have hk : s.degree = n := degree_of_homog hp (mem_support_iff.1 hs)
  have e : monomial s (coeff s p) = coeff s p • monomial s (1 : R) := by rw [smul_monomial, smul_eq_mul, mul_one]
  rw [e, map_smul, map_smul, map_smul, h s hk, smul_zero]

theorem isUnit_nat (hu : ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) {N : ℕ} (h : 0 < N) : IsUnit (N : R) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h.ne'
  exact hu n

/-- An operator of the form `S p` that kills `𝔪^n` comes from a polynomial of degree less than `n`. -/
theorem Low_of_Kill (hF : IsFrame L t) (hu : ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) (n : ℕ) (p : MvPolynomial (Fin d) R)
    (h : S L p ∈ Kill R A n) : p ∈ Low R d n := by
  have step : ∀ k, n ≤ k → p ∈ Low R d (k + 1) → p ∈ Low R d k := fun k hk hp β hβ => by
    rcases Nat.lt_or_ge k β.degree with h1 | h1
    · exact hp β h1
    · have e : β.degree = k := le_antisymm h1 hβ
      obtain ⟨N, hN, h2⟩ := pairing hF β
      have h3 := h2 p (e ▸ hp)
      rw [h _ (Ideal.pow_le_pow_right (e ▸ hk) (monomial_mem hF β))] at h3
      exact (isUnit_nat hu hN).mul_right_eq_zero.1 h3.symm
  have start : ∃ M, p ∈ Low R d (n + M) := ⟨p.totalDegree + 1, fun α hα => coeff_eq_zero_of_totalDegree_lt (by
    have : α.degree = ∑ i ∈ α.support, α i := rfl
    omega)⟩
  obtain ⟨M, hM⟩ := start
  induction M with
  | zero => exact hM
  | succ M ih => exact ih (step _ (Nat.le_add_right _ _) hM)

/-- An operator that kills `𝔪^n` agrees with some `S p` with `p` of degree less than `n`, after the counit. -/
theorem exists_Low (hF : IsFrame L t) (hu : ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) :
    ∀ (n : ℕ) (P : Module.End R A), P ∈ Kill R A n → ∃ p ∈ Low R d n, P - S L p ∈ Kill R A 0
  | 0, P, hP => ⟨0, zero_mem _, by rwa [map_zero, sub_zero]⟩
  | n + 1, P, hP => by
    choose N hN hp using fun β : Fin d →₀ ℕ => pairing (R := R) hF β
    choose u hu' using fun β => isUnit_nat hu (hN β)
    let q : MvPolynomial (Fin d) R := ∑ β ∈ Finset.finsuppAntidiag Finset.univ n,
      monomial β ((↑(u β)⁻¹ : R) * counit (R := R) (P (aeval t (monomial β (1 : R)))))
    have hq : q ∈ Low R d (n + 1) := sum_mem fun β hβ => monomial_mem_Low (by
      rw [Finsupp.degree_eq_sum, (Finset.mem_finsuppAntidiag.1 hβ).1]; exact n.lt_succ_self) _
    have hc : ∀ β : Fin d →₀ ℕ, β.degree = n →
        coeff β q = (↑(u β)⁻¹ : R) * counit (R := R) (P (aeval t (monomial β (1 : R)))) := fun β hβ => by
      rw [coeff_sum, Finset.sum_eq_single β (fun γ _ h => by rw [coeff_monomial, if_neg h]) fun h => absurd (Finset.mem_finsuppAntidiag.2
        ⟨by rwa [Finsupp.degree_eq_sum] at hβ, Finset.subset_univ _⟩) h, coeff_monomial, if_pos rfl]
    have hK : P - S L q ∈ Kill R A n := Kill_of_monomials hF (sub_mem hP (S_mem_Kill _ hq)) fun β hβ => by
      rw [LinearMap.sub_apply, map_sub, hp β q (hβ ▸ hq), hc β hβ, ← hu' β, Units.mul_inv_cancel_left, sub_self]
    obtain ⟨p, hp', h⟩ := exists_Low hF hu n _ hK
    exact ⟨q + p, add_mem hq (Low_mono n.le_succ hp'), by rwa [map_add, ← sub_sub]⟩

/-! ### Invariant operators -/

theorem inv_mul {P Q : Module.End R A} (hP : LeftInvariant (R := R) P) (hQ : LeftInvariant (R := R) Q) : LeftInvariant (R :=
    R) (P * Q) := by
  change comul ∘ₗ P ∘ₗ Q = (P ∘ₗ Q).lTensor A ∘ₗ comul (R := R)
  rw [← LinearMap.comp_assoc, show comul ∘ₗ P = P.lTensor A ∘ₗ comul (R := R) from hP, LinearMap.comp_assoc,
    show comul ∘ₗ Q = Q.lTensor A ∘ₗ comul (R := R) from hQ, ← LinearMap.comp_assoc, LinearMap.lTensor_comp]

variable (R A) in
/-- The left-invariant operators. -/
def invOps : Subalgebra R (Module.End R A) where
  carrier := {P | LeftInvariant (R := R) P}
  mul_mem' := inv_mul
  add_mem' {P Q} hP hQ := by
    change comul ∘ₗ (P + Q) = (P + Q).lTensor A ∘ₗ comul (R := R)
    rw [LinearMap.comp_add, LinearMap.lTensor_add, LinearMap.add_comp]
    exact congrArg₂ _ hP hQ
  algebraMap_mem' r := by
    change comul ∘ₗ (algebraMap R (Module.End R A) r) = (algebraMap R (Module.End R A) r).lTensor A ∘ₗ comul (R := R)
    rw [Algebra.algebraMap_eq_smul_one, LinearMap.comp_smul, LinearMap.lTensor_smul, LinearMap.smul_comp]
    refine congrArg (r • ·) ?_
    change comul ∘ₗ LinearMap.id = LinearMap.lTensor A LinearMap.id ∘ₗ comul (R := R)
    rw [LinearMap.lTensor_id, LinearMap.comp_id, LinearMap.id_comp]

theorem word_inv (hF : IsFrame L t) (w : List (Fin d)) : word (op L) w ∈ invOps R A :=
  Subalgebra.list_prod_mem _ fun P hP => by
    obtain ⟨i, _, rfl⟩ := List.mem_map.1 hP
    exact hF.inv i

theorem S_inv (hF : IsFrame L t) (p : MvPolynomial (Fin d) R) : S L p ∈ invOps R A := by
  rw [p.as_sum, map_sum]
  exact sum_mem fun α _ => by rw [S, ord_monomial]; exact Subalgebra.smul_mem _ (word_inv hF _) _

theorem eq_zero_of_Kill {P : Module.End R A} (hP : P ∈ invOps R A) (h : P ∈ Kill R A 0) : P = 0 := LinearMap.ext fun f => by
  have e : counit (R := R) ∘ₗ P = 0 := LinearMap.ext fun a => h a (by rw [pow_zero, Ideal.one_eq_top]; trivial)
  rw [LeftInvariant.eq hP f, e, LinearMap.lTensor_zero, LinearMap.zero_apply, map_zero, LinearMap.zero_apply]

theorem word_diffOp (w : List (Fin d)) : DiffOp w.length (word (op L) w) := by
  induction w with
  | nil => exact fun a f => rfl
  | cons i w ih => rw [word_cons]; exact DiffOp.der (L i) ih

theorem S_diffOp {n : ℕ} {p : MvPolynomial (Fin d) R} (hp : p ∈ Low R d (n + 1)) : DiffOp n (S L p) := by
  let M : Submodule R (Module.End R A) :=
    { carrier := {P | DiffOp n P}, add_mem' := DiffOp.add, zero_mem' := DiffOp.zero n, smul_mem' := fun r _ h => h.smul r }
  refine Low_induction (M := M.comap (S L)) (fun α hα r => ?_) hp
  change DiffOp n (S L (monomial α r))
  rw [S, ord_monomial]
  exact ((word_diffOp (wd α)).mono (by rw [length_wd]; omega)).smul r

/-- **Left-invariant differential operators are polynomials in the invariant derivations.** -/
theorem operators_every_item (hF : IsFrame L t) (hu : ∀ n : ℕ, IsUnit ((n + 1 : ℕ) : R)) :
    -- the operator of `X^α` is `L₁^α₁ ⋯ L_d^α_d`, and distinct polynomials have distinct operators
    (∀ α r, S L (monomial α r) = r • (List.ofFn fun i => op L i ^ α i).prod) ∧ Function.Injective (S L) ∧
    -- the operators of the polynomials of degree `≤ n` are the left-invariant differential operators of order `≤ n`
    (∀ n P, LeftInvariant (R := R) P ∧ DiffOp n P ↔ ∃ p ∈ Low R d (n + 1), S L p = P) ∧
    -- the operator of a product is the product of the operators, up to lower order
    ∀ m n, ∀ p ∈ Low R d (m + 1), ∀ q ∈ Low R d (n + 1), ∃ r ∈ Low R d (m + n), S L p * S L q = S L (p * q + r) := by
  refine ⟨fun α r => by rw [S, ord_monomial, word_wd], ?_, fun n P => ⟨fun ⟨h1, h2⟩ => ?_, ?_⟩, fun m n p hp q hq => ?_⟩
  · refine (injective_iff_map_eq_zero _).2 fun p hp => ?_
    have h := Low_of_Kill hF hu 0 p (by rw [hp]; exact zero_mem _)
    ext α; exact h α (Nat.zero_le _)
  · obtain ⟨p, hp, h⟩ := exists_Low hF hu (n + 1) P fun f hf => mem_aug.1 (h2.map_pow _ f hf)
    exact ⟨p, hp, (sub_eq_zero.1 (eq_zero_of_Kill (sub_mem h1 (S_inv hF p)) h)).symm⟩
  · rintro ⟨p, hp, rfl⟩; exact ⟨S_inv hF p, S_diffOp hp⟩
  · have key : S L p * S L q - S L (p * q) ∈ Kill R A (m + n) := by
      let B : MvPolynomial (Fin d) R →ₗ[R] MvPolynomial (Fin d) R →ₗ[R] Module.End R A :=
        (LinearMap.mul R (Module.End R A)).compl₁₂ (S L) (S L) - (LinearMap.mul R (MvPolynomial (Fin d) R)).compr₂ (S L)
      have h1 : ∀ α : Fin d →₀ ℕ, α.degree < m + 1 → ∀ β : Fin d →₀ ℕ, β.degree < n + 1 → ∀ r s : R,
          B (monomial α r) (monomial β s) ∈ Kill R A (m + n) := fun α hα β hβ r s => by
        change S L (monomial α r) * S L (monomial β s) - S L (monomial α r * monomial β s) ∈ _
        have e : S L (monomial α r) * S L (monomial β s) - S L (monomial α r * monomial β s) =
            (r * s) • (word (op L) (wd α ++ wd β) - word (op L) (wd (α + β))) := by
          rw [monomial_mul, S, ord_monomial, ord_monomial, ord_monomial, smul_mul_smul_comm, word_append, smul_sub]
        rw [e]
        refine Submodule.smul_mem _ _ ?_
        have l1 : (wd α ++ wd β).length = α.degree + β.degree := by rw [List.length_append, length_wd, length_wd]
        have l2 : (wd (α + β)).length = α.degree + β.degree := by rw [length_wd, map_add Finsupp.degree]
        rcases lt_or_eq_of_le (show α.degree + β.degree ≤ m + n by omega) with hlt | heq
        · exact sub_mem (fun f hf => counit_word (by rwa [l1]) hf) fun f hf => counit_word (by rwa [l2]) hf
        · refine Kill_of_monomials hF (sub_mem (fun f hf => counit_word (by omega) hf) fun f hf => counit_word (by omega) hf) fun γ hγ => ?_
          have pm : (wd α ++ wd β).Perm (wd (α + β)) := List.perm_iff_count.2 fun i => by
            have c := fun δ : Fin d →₀ ℕ => DFunLike.congr_fun (cnt_wd δ) i
            simp only [cnt_apply] at c
            rw [List.count_append, c, c, c, Finsupp.add_apply]
          have hh : (monomial γ (1 : R)).IsHomogeneous (α.degree + β.degree) := by
            rw [heq, ← hγ]; exact isHomogeneous_monomial _ rfl
          rw [LinearMap.sub_apply, map_sub, counit_word_aeval hF (l1 ▸ hh), counit_word_aeval hF (l2 ▸ hh), word_pd_perm pm, sub_self]
      have h2 : ∀ α : Fin d →₀ ℕ, α.degree < m + 1 → ∀ r : R, B (monomial α r) q ∈ Kill R A (m + n) := fun α hα r =>
        Low_induction (M := (Kill R A (m + n)).comap (B (monomial α r))) (fun β hβ s => h1 α hα β hβ r s) hq
      exact Low_induction (M := (Kill R A (m + n)).comap (B.flip q)) h2 hp
    obtain ⟨r, hr, h⟩ := exists_Low hF hu _ _ key
    refine ⟨r, hr, ?_⟩
    have h' := eq_zero_of_Kill (sub_mem (sub_mem (mul_mem (S_inv hF p) (S_inv hF q)) (S_inv hF _)) (S_inv hF r)) h
    rw [sub_sub, ← map_add] at h'
    exact sub_eq_zero.1 h'

end MathlibExt.InvariantOperators
