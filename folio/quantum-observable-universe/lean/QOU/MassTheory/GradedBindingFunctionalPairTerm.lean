/-
# Which binding functional can carry a pair term at Vassiliev type two

Bean `qou-zlra` (sign convention of the graded binding), closing the sign-dependent
half of `qou-oooq`'s type-two result.

`the_asymmetry_term_lives_at_vassiliev_type_two_probe` (bean `qou-oooq`) found that
for the chain trace written as a product of bond factors
`P(h) = ∏ᵢ fᵢ(h)`, `fᵢ = z₀ + bᵢ h + cᵢ h² + …`, the type-two coefficient carries a
**pair convolution** `Σ_{i<j} bᵢ bⱼ` — quadratic in the bond counts, hence in
`N − Z` — while `−log P` does not.  The bean asked whether the framework reads
binding as `+c₂`, `−c₂`, or as a logarithm, because the probe's sign was chosen
rather than derived.

This file proves that the question of the **sign** is empty for every
**product-additive** functional (any `F` with `F (f·g) = F f + F g`: `log`, `−log`,
`α·log` for any `α`), and that the pair term is present in the **bare** coefficient
of the product for every sign.  Concretely, on the ring `R[h]/(h³)` of 2-jets:

* `prod_c2` — the `h²` coefficient of a product of jets with unit constant term is
  `Σᵢ cᵢ + e₂(b)`, where `e₂(b) = Σ_{i<j} bᵢ bⱼ` is the second elementary
  symmetric function of the `h¹` coefficients;
* `e2_append` — `e₂` of a concatenation carries the **cross term**
  `(Σ l₁)(Σ l₂)`, so splitting the bonds by type gives a product of two counts;
* `additive_prod` — any product-additive `F` satisfies `F (∏ fᵢ) = Σᵢ F fᵢ`, so its
  `h²` coefficient is a sum of per-factor terms and carries **no** pair term; the
  sign and scale of `F` never enter;
* `logJet_mul` / `logJet_c2_prod` — the formal logarithm is such an `F`, and
  its `h²` coefficient is exactly `Σᵢ (cᵢ − bᵢ²/2)`: the identity
  `(Σb)² = Σb² + 2e₂(b)` (`sq_sum_eq`) is what removes the pair term;
* `neg_additive` / `smul_additive` — `−F` and `α • F` are additive whenever `F` is, so `+log`
  and `−log` are the same case.

Base ring (§7c): the jet ring and the pair-term identities need only
`[CommRing R]`; the formal logarithm needs `1/2` and lives over a `[Field K]`
with `[NeZero (2 : K)]`.  Nothing here is archimedean.  The corpus's functional
choice itself is stated in `QOU.Mass.MarkovBondRuleForcesPairwise.bindingOfTrace`
(`B = −α · ln (tr_atom / tr_free)`) and in `QOU.Mass.ChainTraceFactor.L_pp/L_nn/L_pn`;
this file says what that choice does to the type-two shape.

Ref: [leitner2026] docs/audits/2026-09-12-graded-binding-sign-convention.md
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

namespace QOU.Mass.GradedBindingFunctionalPairTerm

/-! ## The ring of 2-jets `R[h]/(h³)` -/

/-- A 2-jet `c0 + c1·h + c2·h²` modulo `h³`. -/
@[ext]
structure Jet2 (R : Type*) where
  c0 : R
  c1 : R
  c2 : R

namespace Jet2

variable {R : Type*} [CommRing R]

/-- Truncated product: coefficients of `(f·g) mod h³`. -/
instance : Mul (Jet2 R) where
  mul f g := ⟨f.c0 * g.c0, f.c0 * g.c1 + f.c1 * g.c0,
    f.c0 * g.c2 + f.c1 * g.c1 + f.c2 * g.c0⟩

instance : One (Jet2 R) where
  one := ⟨1, 0, 0⟩

instance : Add (Jet2 R) where
  add f g := ⟨f.c0 + g.c0, f.c1 + g.c1, f.c2 + g.c2⟩

instance : Zero (Jet2 R) where
  zero := ⟨0, 0, 0⟩

instance : Neg (Jet2 R) where
  neg f := ⟨-f.c0, -f.c1, -f.c2⟩

@[simp] theorem mul_c0 (f g : Jet2 R) : (f * g).c0 = f.c0 * g.c0 := rfl
@[simp] theorem mul_c1 (f g : Jet2 R) : (f * g).c1 = f.c0 * g.c1 + f.c1 * g.c0 := rfl
@[simp] theorem mul_c2 (f g : Jet2 R) :
    (f * g).c2 = f.c0 * g.c2 + f.c1 * g.c1 + f.c2 * g.c0 := rfl
@[simp] theorem one_c0 : (1 : Jet2 R).c0 = 1 := rfl
@[simp] theorem one_c1 : (1 : Jet2 R).c1 = 0 := rfl
@[simp] theorem one_c2 : (1 : Jet2 R).c2 = 0 := rfl
@[simp] theorem add_c0 (f g : Jet2 R) : (f + g).c0 = f.c0 + g.c0 := rfl
@[simp] theorem add_c1 (f g : Jet2 R) : (f + g).c1 = f.c1 + g.c1 := rfl
@[simp] theorem add_c2 (f g : Jet2 R) : (f + g).c2 = f.c2 + g.c2 := rfl
@[simp] theorem zero_c0 : (0 : Jet2 R).c0 = 0 := rfl
@[simp] theorem zero_c1 : (0 : Jet2 R).c1 = 0 := rfl
@[simp] theorem zero_c2 : (0 : Jet2 R).c2 = 0 := rfl
@[simp] theorem neg_c0 (f : Jet2 R) : (-f).c0 = -f.c0 := rfl
@[simp] theorem neg_c1 (f : Jet2 R) : (-f).c1 = -f.c1 := rfl
@[simp] theorem neg_c2 (f : Jet2 R) : (-f).c2 = -f.c2 := rfl

instance : CommMonoid (Jet2 R) where
  mul_assoc f g k := by ext <;> simp <;> ring
  one_mul f := by ext <;> simp
  mul_one f := by ext <;> simp
  mul_comm f g := by ext <;> simp <;> ring

instance : AddCommMonoid (Jet2 R) where
  add_assoc f g k := by ext <;> simp <;> ring
  zero_add f := by ext <;> simp
  add_zero f := by ext <;> simp
  add_comm f g := by ext <;> simp <;> ring
  nsmul := nsmulRec

/-- The jets with unit constant term — the normalised factors `fᵢ/z₀`, i.e. the
objects whose `h²` coefficient is the probe's `c₂/c₀`. -/
def IsUnital (f : Jet2 R) : Prop := f.c0 = 1

theorem IsUnital.mul {f g : Jet2 R} (hf : f.IsUnital) (hg : g.IsUnital) :
    (f * g).IsUnital := by
  unfold IsUnital at *
  simp [hf, hg]

theorem IsUnital.one : (1 : Jet2 R).IsUnital := rfl

theorem isUnital_prod (l : List (Jet2 R)) (h : ∀ f ∈ l, f.IsUnital) :
    l.prod.IsUnital := by
  induction l with
  | nil => exact IsUnital.one
  | cons f l ih =>
    rw [List.prod_cons]
    exact (h f (List.mem_cons_self ..)).mul
      (ih fun g hg => h g (List.mem_cons_of_mem _ hg))

end Jet2

/-! ## The second elementary symmetric function -/

variable {R : Type*} [CommRing R]

/-- `e₂ [b₁, …, bₙ] = Σ_{i<j} bᵢ bⱼ`, the pair convolution. -/
def e2 : List R → R
  | [] => 0
  | b :: bs => b * bs.sum + e2 bs

@[simp] theorem e2_nil : e2 ([] : List R) = 0 := rfl
@[simp] theorem e2_cons (b : R) (bs : List R) : e2 (b :: bs) = b * bs.sum + e2 bs := rfl

/-- **The cross term.** Splitting the factors into two classes (say the `pp` bonds
and the `nn` bonds), `e₂` picks up the product of the two class sums — a product
of two bond **counts** once each class is a repeated factor. -/
theorem e2_append (l₁ l₂ : List R) :
    e2 (l₁ ++ l₂) = e2 l₁ + e2 l₂ + l₁.sum * l₂.sum := by
  induction l₁ with
  | nil => simp
  | cons b bs ih =>
    simp only [List.cons_append, e2_cons, List.sum_append, List.sum_cons, ih]
    ring

/-- `e₂` of `n` copies of `b`: `2·e₂ = n(n−1)·b²` — quadratic in the count. -/
theorem two_mul_e2_replicate (n : ℕ) (b : R) :
    2 * e2 (List.replicate n b) = (n : R) * ((n : R) - 1) * b ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, e2_cons, List.sum_replicate, nsmul_eq_mul]
    push_cast
    linear_combination ih

/-- `(Σ b)² = Σ b² + 2 e₂(b)`. This identity is what the logarithm uses to
remove the pair term. -/
theorem sq_sum_eq (l : List R) :
    l.sum ^ 2 = (l.map fun b => b ^ 2).sum + 2 * e2 l := by
  induction l with
  | nil => simp
  | cons b bs ih =>
    simp only [List.sum_cons, List.map_cons, e2_cons]
    linear_combination ih

/-! ## The bare coefficient of a product carries the pair term -/

open Jet2

theorem prod_c0 (l : List (Jet2 R)) (h : ∀ f ∈ l, f.IsUnital) : l.prod.c0 = 1 :=
  isUnital_prod l h

theorem prod_c1 (l : List (Jet2 R)) (h : ∀ f ∈ l, f.IsUnital) :
    l.prod.c1 = (l.map Jet2.c1).sum := by
  induction l with
  | nil => simp
  | cons f l ih =>
    have hf : f.c0 = 1 := h f (List.mem_cons_self ..)
    have hl : ∀ g ∈ l, g.IsUnital := fun g hg => h g (List.mem_cons_of_mem _ hg)
    rw [List.prod_cons, mul_c1, hf, prod_c0 l hl, ih hl]
    simp [add_comm]

/-- **The pair term.** For factors with unit constant term,
`[h²] ∏ fᵢ = Σᵢ cᵢ + Σ_{i<j} bᵢ bⱼ`: the bare type-two coefficient is the sum of
the per-factor type-two coefficients **plus the pair convolution of the type-one
ones**. This holds for `+∏` and, by negation, for `−∏`; the sign does not remove it. -/
theorem prod_c2 (l : List (Jet2 R)) (h : ∀ f ∈ l, f.IsUnital) :
    l.prod.c2 = (l.map Jet2.c2).sum + e2 (l.map Jet2.c1) := by
  induction l with
  | nil => simp
  | cons f l ih =>
    have hf : f.c0 = 1 := h f (List.mem_cons_self ..)
    have hl : ∀ g ∈ l, g.IsUnital := fun g hg => h g (List.mem_cons_of_mem _ hg)
    rw [List.prod_cons, mul_c2, hf, prod_c0 l hl, prod_c1 l hl, ih hl]
    simp only [List.map_cons, List.sum_cons, e2_cons]
    ring

/-- The pair term of the negated product is minus the pair term: flipping the
sign convention (`+c₂` versus `−c₂`) does not remove the quadratic, it flips it. -/
theorem neg_prod_c2 (l : List (Jet2 R)) (h : ∀ f ∈ l, f.IsUnital) :
    (-l.prod).c2 = -((l.map Jet2.c2).sum + e2 (l.map Jet2.c1)) := by
  rw [neg_c2, prod_c2 l h]

/-- The chain census: `n_pp` copies of the `pp` factor, `n_pn` of `pn`, `n_nn` of
`nn`. The pair term is a **quadratic form in the three counts** with cross terms
`n_pp n_pn b_pp b_pn`, `n_pp n_nn b_pp b_nn`, `n_pn n_nn b_pn b_nn`. Stated with the
factor `2` to stay over a ring (`C(n,2)` needs division). -/
theorem two_mul_e2_census (npp npn nnn : ℕ) (bpp bpn bnn : R) :
    2 * e2 (List.replicate npp bpp ++ List.replicate npn bpn ++ List.replicate nnn bnn)
      = (npp : R) * ((npp : R) - 1) * bpp ^ 2
        + (npn : R) * ((npn : R) - 1) * bpn ^ 2
        + (nnn : R) * ((nnn : R) - 1) * bnn ^ 2
        + 2 * ((npp : R) * bpp) * ((npn : R) * bpn)
        + 2 * ((npp : R) * bpp + (npn : R) * bpn) * ((nnn : R) * bnn) := by
  rw [e2_append, e2_append, List.sum_append, List.sum_replicate, List.sum_replicate,
    List.sum_replicate, nsmul_eq_mul, nsmul_eq_mul, nsmul_eq_mul]
  have h1 := two_mul_e2_replicate npp bpp
  have h2 := two_mul_e2_replicate npn bpn
  have h3 := two_mul_e2_replicate nnn bnn
  linear_combination h1 + h2 + h3

/-! ## Any product-additive functional carries no pair term -/

/-- `F` carries products to sums — the Cauchy condition, and nothing more (the same
hypothesis as `QOU.Mass.MarkovBondRuleForcesPairwise.IsAdditiveOnProducts`). -/
def IsAdditiveOnProducts {S : Type*} [AddCommMonoid S] (F : Jet2 R → S) : Prop :=
  ∀ f g : Jet2 R, F (f * g) = F f + F g

/-- Under the Cauchy condition `F (∏ fᵢ) = Σᵢ F fᵢ` **provided** `F 1 = 0`. Every
coefficient of the image is then a sum of per-factor terms: there is no pair
term, whatever `F` is and whatever its sign. -/
theorem additive_prod {S : Type*} [AddCommMonoid S] (F : Jet2 R → S)
    (hF : IsAdditiveOnProducts F) (h1 : F 1 = 0) (l : List (Jet2 R)) :
    F l.prod = (l.map F).sum := by
  induction l with
  | nil => simpa using h1
  | cons f l ih => rw [List.prod_cons, hF, ih, List.map_cons, List.sum_cons]

/-- The census form of `additive_prod`: an additive functional of the chain product
is **linear** in the three bond counts. Contrast `two_mul_e2_census`. -/
theorem additive_census {S : Type*} [AddCommMonoid S] (F : Jet2 R → S)
    (hF : IsAdditiveOnProducts F) (h1 : F 1 = 0) (npp npn nnn : ℕ)
    (fpp fpn fnn : Jet2 R) :
    F (List.replicate npp fpp ++ List.replicate npn fpn ++ List.replicate nnn fnn).prod
      = npp • F fpp + npn • F fpn + nnn • F fnn := by
  rw [additive_prod F hF h1, List.map_append, List.map_append, List.sum_append,
    List.sum_append, List.map_replicate, List.map_replicate, List.map_replicate,
    List.sum_replicate, List.sum_replicate, List.sum_replicate]

/-- Negation preserves the Cauchy condition: `−F` is additive when `F` is. So the
`+log` and `−log` readings are one case. -/
theorem neg_additive {S : Type*} [AddCommGroup S] (F : Jet2 R → S)
    (hF : IsAdditiveOnProducts F) : IsAdditiveOnProducts (fun f => -F f) := by
  intro f g
  show -F (f * g) = -F f + -F g
  rw [hF, neg_add]

/-- Scaling preserves the Cauchy condition: `α • F` is additive when `F` is. So the
overall energy scale (`E₀`, `α`, `m_e H_q(λ) u_λ`) never enters the shape question. -/
theorem smul_additive {S : Type*} [AddCommMonoid S] {A : Type*} [Monoid A]
    [DistribMulAction A S] (α : A) (F : Jet2 R → S)
    (hF : IsAdditiveOnProducts F) : IsAdditiveOnProducts (fun f => α • F f) := by
  intro f g
  show α • F (f * g) = α • F f + α • F g
  rw [hF, smul_add]

/-! ## The formal logarithm is such a functional -/

section Log

/-! Over a commutative ring in which `2` is invertible; `/ 2` is `* ⅟2`. The field forms
(with `/ 2`) follow in `LogField`. -/

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- The formal logarithm of a unital 2-jet, `log (1 + b h + c h²) = b h + (c − b² ⅟2) h²`. -/
def logJet (f : Jet2 K) : Jet2 K := ⟨0, f.c1, f.c2 - f.c1 ^ 2 * ⅟2⟩

@[simp] theorem logJet_c0 (f : Jet2 K) : (logJet f).c0 = 0 := rfl
@[simp] theorem logJet_c1 (f : Jet2 K) : (logJet f).c1 = f.c1 := rfl
@[simp] theorem logJet_c2 (f : Jet2 K) : (logJet f).c2 = f.c2 - f.c1 ^ 2 * ⅟2 := rfl

theorem logJet_one : logJet (1 : Jet2 K) = 0 := by
  ext <;> simp

/-- `log (f·g) = log f + log g` on unital jets: the cross term `b b'` produced by
the product is cancelled exactly by `−(b + b')²/2`. -/
theorem logJet_mul {f g : Jet2 K} (hf : f.IsUnital) (hg : g.IsUnital) :
    logJet (f * g) = logJet f + logJet g := by
  unfold Jet2.IsUnital at hf hg
  ext
  · simp
  · simp [hf, hg, add_comm]
  · simp only [logJet_c2, mul_c2, mul_c1, hf, hg, add_c2]
    linear_combination (-(f.c1 * g.c1)) * invOf_mul_self (2 : K)

/-- `log` of a product of unital jets is the sum of the logs. -/
theorem logJet_prod (l : List (Jet2 K)) (h : ∀ f ∈ l, f.IsUnital) :
    logJet l.prod = (l.map logJet).sum := by
  induction l with
  | nil => simpa using logJet_one
  | cons f l ih =>
    have hf := h f (List.mem_cons_self ..)
    have hl : ∀ g ∈ l, g.IsUnital := fun g hg => h g (List.mem_cons_of_mem _ hg)
    rw [List.prod_cons, logJet_mul hf (isUnital_prod l hl), ih hl, List.map_cons,
      List.sum_cons]

/-- **The `h²` coefficient of `log ∏ fᵢ` is `Σᵢ (cᵢ − bᵢ²/2)`** — per-factor, no pair
term. Compare `prod_c2`: the difference between the two is exactly `e₂(b)`, and the
identity that removes it is `sq_sum_eq`. -/
theorem logJet_c2_prod (l : List (Jet2 K)) (h : ∀ f ∈ l, f.IsUnital) :
    (logJet l.prod).c2 = (l.map fun f => f.c2 - f.c1 ^ 2 * ⅟2).sum := by
  rw [logJet_c2, prod_c2 l h, prod_c1 l h, sq_sum_eq]
  have hsum : ∀ (m : List (Jet2 K)),
      (m.map fun f => f.c2 - f.c1 ^ 2 * ⅟2).sum
        = (m.map Jet2.c2).sum - ((m.map Jet2.c1).map fun b => b ^ 2).sum * ⅟2 := by
    intro m
    induction m with
    | nil => simp
    | cons f m ih =>
      simp only [List.map_cons, List.sum_cons, ih]
      ring
  rw [hsum]
  linear_combination (-e2 (l.map Jet2.c1)) * invOf_mul_self (2 : K)

/-- The census form: the type-two piece of `log` of the chain product is **linear**
in `(n_pp, n_pn, n_nn)`, with no cross term — for `+log` (this statement) and,
by `neg_c2`, for `−log`. -/
theorem logJet_c2_census (npp npn nnn : ℕ) (fpp fpn fnn : Jet2 K)
    (hpp : fpp.IsUnital) (hpn : fpn.IsUnital) (hnn : fnn.IsUnital) :
    (logJet (List.replicate npp fpp ++ List.replicate npn fpn
        ++ List.replicate nnn fnn).prod).c2
      = (npp : K) * (fpp.c2 - fpp.c1 ^ 2 * ⅟2) + (npn : K) * (fpn.c2 - fpn.c1 ^ 2 * ⅟2)
        + (nnn : K) * (fnn.c2 - fnn.c1 ^ 2 * ⅟2) := by
  have hall : ∀ f ∈ List.replicate npp fpp ++ List.replicate npn fpn
      ++ List.replicate nnn fnn, f.IsUnital := by
    intro f hf
    simp only [List.mem_append, List.mem_replicate] at hf
    rcases hf with (⟨_, rfl⟩ | ⟨_, rfl⟩) | ⟨_, rfl⟩ <;> assumption
  rw [logJet_c2_prod _ hall, List.map_append, List.map_append, List.sum_append,
    List.sum_append, List.map_replicate, List.map_replicate, List.map_replicate,
    List.sum_replicate, List.sum_replicate, List.sum_replicate, nsmul_eq_mul,
    nsmul_eq_mul, nsmul_eq_mul]

/-- The same for `−log`: still linear in the counts. The sign convention the bean
asks about changes the sign of every term and creates no cross term. -/
theorem neg_logJet_c2_census (npp npn nnn : ℕ) (fpp fpn fnn : Jet2 K)
    (hpp : fpp.IsUnital) (hpn : fpn.IsUnital) (hnn : fnn.IsUnital) :
    (-logJet (List.replicate npp fpp ++ List.replicate npn fpn
        ++ List.replicate nnn fnn).prod).c2
      = -((npp : K) * (fpp.c2 - fpp.c1 ^ 2 * ⅟2) + (npn : K) * (fpn.c2 - fpn.c1 ^ 2 * ⅟2)
        + (nnn : K) * (fnn.c2 - fnn.c1 ^ 2 * ⅟2)) := by
  rw [neg_c2, logJet_c2_census npp npn nnn fpp fpn fnn hpp hpn hnn]

end Log

section LogField

/-! The field forms, with `/ 2`. -/

variable {K : Type*} [Field K] [Invertible (2 : K)]

theorem logJet_c2_div (f : Jet2 K) : (logJet f).c2 = f.c2 - f.c1 ^ 2 / 2 := by
  rw [logJet_c2, invOf_eq_inv, div_eq_mul_inv]

theorem logJet_c2_prod_div (l : List (Jet2 K)) (h : ∀ f ∈ l, f.IsUnital) :
    (logJet l.prod).c2 = (l.map fun f => f.c2 - f.c1 ^ 2 / 2).sum := by
  simpa only [invOf_eq_inv, div_eq_mul_inv] using logJet_c2_prod l h

theorem logJet_c2_census_div (npp npn nnn : ℕ) (fpp fpn fnn : Jet2 K)
    (hpp : fpp.IsUnital) (hpn : fpn.IsUnital) (hnn : fnn.IsUnital) :
    (logJet (List.replicate npp fpp ++ List.replicate npn fpn
        ++ List.replicate nnn fnn).prod).c2
      = (npp : K) * (fpp.c2 - fpp.c1 ^ 2 / 2) + (npn : K) * (fpn.c2 - fpn.c1 ^ 2 / 2)
        + (nnn : K) * (fnn.c2 - fnn.c1 ^ 2 / 2) := by
  simpa only [invOf_eq_inv, div_eq_mul_inv] using
    logJet_c2_census npp npn nnn fpp fpn fnn hpp hpn hnn

theorem neg_logJet_c2_census_div (npp npn nnn : ℕ) (fpp fpn fnn : Jet2 K)
    (hpp : fpp.IsUnital) (hpn : fpn.IsUnital) (hnn : fnn.IsUnital) :
    (-logJet (List.replicate npp fpp ++ List.replicate npn fpn
        ++ List.replicate nnn fnn).prod).c2
      = -((npp : K) * (fpp.c2 - fpp.c1 ^ 2 / 2) + (npn : K) * (fpn.c2 - fpn.c1 ^ 2 / 2)
        + (nnn : K) * (fnn.c2 - fnn.c1 ^ 2 / 2)) := by
  simpa only [invOf_eq_inv, div_eq_mul_inv] using
    neg_logJet_c2_census npp npn nnn fpp fpn fnn hpp hpn hnn

end LogField

/-! ## 5. Pure order-4 (`γγ` `V³`) bond jets: vanishing lower orders and `O(h⁴)` additivity

Under the `γγ` nuclear bond selection rule (`V³ = (σ_s σ_{s+1}⁻¹)³`), the classical evaluation
satisfies `V(1)³ = id`. In the 2D Hecke/Burau hook block, `det V(q) = 1` and
`tr V(q) = -1 - u` with `u = (q - 1)² / q = O(h²)`; at the cube-root trace `t₀ = -1` the cubic
Chebyshev polynomial `t³ - 3t` is stationary, killing the `O(u) = O(h²)` term identically and
pushing the first nontrivial normalized-trace deviation to `O(u²) = O(h⁴)`.

Consequently each `γγ` bond factor has 4-jet `1 + dᵢ h⁴ mod h⁵` (`c₁ = c₂ = c₃ = 0`), so even
the **bare product** across bonds has vanishing `h¹, h², h³` coefficients and an **additive**
`h⁴` coefficient `Σᵢ dᵢ` (zero pair convolution below `h⁸`, coinciding with `log ∏` through `h⁴`). -/

section PureOrder4

variable {R : Type*} [CommRing R]

/-- **Chebyshev stationarity at `t₀ = -1` for the `γγ` `V³` bond.**
For any `2 × 2` unimodular operator `V` with `tr V = -1 - u` (where `u = (q - 1)² / q = O(h²)`),
Cayley–Hamilton gives `tr(V³) = (tr V)³ - 3 (tr V) = 2 - 3 u² - u³`: the linear `O(u)` term
cancels identically, so `(tr V³) / 2 - 1` begins at `O(u²) = O(h⁴)`. -/
theorem v3_chebyshev_stationarity (u : R) :
    (-1 - u) ^ 3 - 3 * (-1 - u) = 2 - 3 * u ^ 2 - u ^ 3 := by
  ring

/-- `R[h] / (h⁵)` — 4-jets `c₀ + c₁ h + c₂ h² + c₃ h³ + c₄ h⁴`. -/
@[ext]
structure Jet4 (R : Type*) where
  c0 : R
  c1 : R
  c2 : R
  c3 : R
  c4 : R
  deriving DecidableEq, Repr

namespace Jet4

instance : One (Jet4 R) := ⟨⟨1, 0, 0, 0, 0⟩⟩

instance : Mul (Jet4 R) :=
  ⟨fun f g =>
    ⟨f.c0 * g.c0,
     f.c0 * g.c1 + f.c1 * g.c0,
     f.c0 * g.c2 + f.c1 * g.c1 + f.c2 * g.c0,
     f.c0 * g.c3 + f.c1 * g.c2 + f.c2 * g.c1 + f.c3 * g.c0,
     f.c0 * g.c4 + f.c1 * g.c3 + f.c2 * g.c2 + f.c3 * g.c1 + f.c4 * g.c0⟩⟩

@[simp] theorem one_c0 : (1 : Jet4 R).c0 = 1 := rfl
@[simp] theorem one_c1 : (1 : Jet4 R).c1 = 0 := rfl
@[simp] theorem one_c2 : (1 : Jet4 R).c2 = 0 := rfl
@[simp] theorem one_c3 : (1 : Jet4 R).c3 = 0 := rfl
@[simp] theorem one_c4 : (1 : Jet4 R).c4 = 0 := rfl

@[simp] theorem mul_c0 (f g : Jet4 R) : (f * g).c0 = f.c0 * g.c0 := rfl
@[simp] theorem mul_c1 (f g : Jet4 R) : (f * g).c1 = f.c0 * g.c1 + f.c1 * g.c0 := rfl
@[simp] theorem mul_c2 (f g : Jet4 R) :
    (f * g).c2 = f.c0 * g.c2 + f.c1 * g.c1 + f.c2 * g.c0 := rfl
@[simp] theorem mul_c3 (f g : Jet4 R) :
    (f * g).c3 = f.c0 * g.c3 + f.c1 * g.c2 + f.c2 * g.c1 + f.c3 * g.c0 := rfl
@[simp] theorem mul_c4 (f g : Jet4 R) :
    (f * g).c4 =
      f.c0 * g.c4 + f.c1 * g.c3 + f.c2 * g.c2 + f.c3 * g.c1 + f.c4 * g.c0 := rfl

instance : Monoid (Jet4 R) where
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp

/-- A 4-jet of the form `1 + d h⁴ mod h⁵`: unital at `h = 0` with vanishing `h¹, h², h³`
coefficients (the `γγ` `V³` bond profile). -/
def IsPureOrder4 (f : Jet4 R) : Prop :=
  f.c0 = 1 ∧ f.c1 = 0 ∧ f.c2 = 0 ∧ f.c3 = 0

/-- Constructor for a pure order-4 bond factor `1 + d h⁴`. -/
def pureOrder4 (d : R) : Jet4 R := ⟨1, 0, 0, 0, d⟩

theorem isPureOrder4_one : (1 : Jet4 R).IsPureOrder4 := ⟨rfl, rfl, rfl, rfl⟩

theorem isPureOrder4_pureOrder4 (d : R) : (pureOrder4 d).IsPureOrder4 :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem isPureOrder4_mul {f g : Jet4 R} (hf : f.IsPureOrder4) (hg : g.IsPureOrder4) :
    (f * g).IsPureOrder4 := by
  rcases hf with ⟨hf0, hf1, hf2, hf3⟩
  rcases hg with ⟨hg0, hg1, hg2, hg3⟩
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [hf0, hf1, hf2, hf3, hg0, hg1, hg2, hg3]

theorem mul_c4_of_isPureOrder4 {f g : Jet4 R}
    (hf : f.IsPureOrder4) (hg : g.IsPureOrder4) :
    (f * g).c4 = f.c4 + g.c4 := by
  rcases hf with ⟨hf0, hf1, hf2, hf3⟩
  rcases hg with ⟨hg0, hg1, hg2, hg3⟩
  simp [hf0, hf1, hf2, hf3, hg0, hg1, hg2, hg3]
  ring

/-- Any finite product of pure order-4 bond jets remains pure order-4: `[h¹] = [h²] = [h³] = 0`
(in particular the Vassiliev type-two slot `[h²]` vanishes identically). -/
theorem isPureOrder4_prod (l : List (Jet4 R)) (h : ∀ f ∈ l, f.IsPureOrder4) :
    l.prod.IsPureOrder4 := by
  induction l with
  | nil => exact isPureOrder4_one
  | cons f l ih =>
    rw [List.prod_cons]
    exact isPureOrder4_mul (h f (List.mem_cons_self ..))
      (ih (fun g hg => h g (List.mem_cons_of_mem _ hg)))

/-- **Order-4 additivity on `γγ` `V³` bond chains.** If every bond factor is pure order-4
(`1 + dᵢ h⁴ mod h⁵`), the `[h⁴]` coefficient of the product is `Σᵢ dᵢ` — purely additive in the
per-bond coefficients with zero pair convolution below `O(h⁸)`. -/
theorem prod_pureOrder4_c4 (l : List (Jet4 R)) (h : ∀ f ∈ l, f.IsPureOrder4) :
    l.prod.c4 = (l.map Jet4.c4).sum := by
  induction l with
  | nil => simp
  | cons f l ih =>
    have hf := h f (List.mem_cons_self ..)
    have hl : ∀ g ∈ l, g.IsPureOrder4 := fun g hg => h g (List.mem_cons_of_mem _ hg)
    rw [List.prod_cons, mul_c4_of_isPureOrder4 hf (isPureOrder4_prod l hl), ih hl,
      List.map_cons, List.sum_cons]

/-- Census specialization for `(n_pp, n_pn, n_nn)` pure order-4 bonds: linear in the bond
counts, with zero cross terms. -/
theorem prod_pureOrder4_census_c4 (npp npn nnn : ℕ) (fpp fpn fnn : Jet4 R)
    (hpp : fpp.IsPureOrder4) (hpn : fpn.IsPureOrder4) (hnn : fnn.IsPureOrder4) :
    (List.replicate npp fpp ++ List.replicate npn fpn ++ List.replicate nnn fnn).prod.c4
      = (npp : R) * fpp.c4 + (npn : R) * fpn.c4 + (nnn : R) * fnn.c4 := by
  have hall : ∀ f ∈ List.replicate npp fpp ++ List.replicate npn fpn
      ++ List.replicate nnn fnn, f.IsPureOrder4 := by
    intro f hf
    simp only [List.mem_append, List.mem_replicate] at hf
    rcases hf with (⟨_, rfl⟩ | ⟨_, rfl⟩) | ⟨_, rfl⟩ <;> assumption
  rw [prod_pureOrder4_c4 _ hall, List.map_append, List.map_append, List.sum_append,
    List.sum_append, List.map_replicate, List.map_replicate, List.map_replicate,
    List.sum_replicate, List.sum_replicate, List.sum_replicate, nsmul_eq_mul,
    nsmul_eq_mul, nsmul_eq_mul]

end Jet4

end PureOrder4

end QOU.Mass.GradedBindingFunctionalPairTerm

namespace QOU.MassTheory.GradedBindingFunctionalPairTerm
export QOU.Mass.GradedBindingFunctionalPairTerm (
  Jet2 e2 sq_sum_eq prod_c1 prod_c2 two_mul_e2_census additive_census
  logJet logJet_one logJet_mul logJet_c2 logJet_prod logJet_c2_prod
  logJet_c2_census neg_logJet_c2_census
  v3_chebyshev_stationarity Jet4
)
end QOU.MassTheory.GradedBindingFunctionalPairTerm
