/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.RingTheory.Polynomial.Basic

/-!
# A skew Hilbert basis theorem for monomial algebras

Let `R` be a commutative Noetherian ring and `A` an `R`-algebra with an `R`-basis `b m` indexed
by exponent vectors `m : σ →₀ ℕ`, `σ` finite. Suppose there are elements `x i ∈ A` that act on
the basis like monomials up to unit scalars:

  `x i * b m = α i m • b (m + eᵢ)`,   `α i m ∈ Rˣ`.

Then `A` is left Noetherian (`isNoetherianRing_of_basis`). The right-handed hypothesis
`b m * x i = α i m • b (m + eᵢ)` gives right Noetherian (`isNoetherianRing_op_of_basis`).

This covers the quantum plane `R⟨u, v⟩/(u v − q v u)` and, more generally, quantum affine
spaces `x_i x_j = q_ij x_j x_i` with unit `q_ij`: the scalars `α` are products of the `q_ij`.

**Proof (leading coefficients).** Fix a monomial order on `σ →₀ ℕ`. For an `R`-submodule `N`
of the coordinate module `(σ →₀ ℕ) →₀ R` and an exponent `m`, the *leading coefficient ideal*
`lcIdeal N m ⊆ R` collects the coefficients `f m` of the `f ∈ N` that vanish strictly above
`m`. Two facts drive the argument.

* *Leading ideals see everything* (`le_of_lcIdeal_le`): if `N ≤ N'` and every `lcIdeal N' m` is
  contained in `lcIdeal N m`, then `N' ≤ N`. Peel off the top coefficient of `f ∈ N'` with an
  element of `N` having the same top term, and recurse on the (well-founded) monomial order.
* *Stable submodules give monotone families* (`lcIdeal_mono`): if `N` is stable under the shift
  operators `X i` (the coordinate form of `x i · _`), then `m ↦ lcIdeal N m` is monotone for the
  divisibility order, because `X i` moves the top term from `m` to `m + eᵢ` and multiplies its
  coefficient by the unit `α i m`.

A monotone family of ideals `m ↦ I m` is exactly an ideal of the commutative polynomial ring
`R[σ]` (`polyIdeal`: polynomials whose `m`-th coefficient lies in `I m`). Hilbert's basis
theorem (`MvPolynomial.isNoetherianRing`) stabilises the chain of these ideals, the leading
ideals stabilise with it, and so does the chain of submodules.

This is the leading-term proof of the Hilbert basis theorem for iterated Ore extensions
(Goodearl–Warfield, *An Introduction to Noncommutative Noetherian Rings*, 2nd ed. (2004),
Thm. 2.6; McConnell–Robson, *Noncommutative Noetherian Rings* (1987), Thm. 1.2.9), done for
monomial bases directly so that no Ore-extension API is needed. Ring-first: `R` is any
commutative Noetherian ring; no field, no `classical`. No measured value enters.
-/

set_option autoImplicit false

namespace SkewMonomial

open Finsupp

variable {R : Type*} [CommRing R] {σ : Type*}

/-! ## Leading coefficient ideals -/

section Leading

variable (ord : MonomialOrder σ)

/-- `f` vanishes strictly above the exponent `m` for the monomial order `ord`. -/
def VanishAbove (f : (σ →₀ ℕ) →₀ R) (m : σ →₀ ℕ) : Prop :=
  ∀ n, ord.toSyn m < ord.toSyn n → f n = 0

/-- The **leading coefficient ideal** of `N` at `m`: the coefficients `f m` of the `f ∈ N` that
vanish strictly above `m`. -/
def lcIdeal (N : Submodule R ((σ →₀ ℕ) →₀ R)) (m : σ →₀ ℕ) : Ideal R where
  carrier := {c | ∃ f ∈ N, f m = c ∧ VanishAbove ord f m}
  add_mem' := by
    rintro _ _ ⟨f, hf, rfl, hfv⟩ ⟨g, hg, rfl, hgv⟩
    refine ⟨f + g, N.add_mem hf hg, by simp, fun n hn => ?_⟩
    simp [hfv n hn, hgv n hn]
  zero_mem' := ⟨0, N.zero_mem, rfl, fun _ _ => rfl⟩
  smul_mem' := by
    rintro c _ ⟨f, hf, rfl, hfv⟩
    refine ⟨c • f, N.smul_mem c hf, by simp, fun n hn => ?_⟩
    simp [hfv n hn]

theorem mem_lcIdeal {N : Submodule R ((σ →₀ ℕ) →₀ R)} {m : σ →₀ ℕ} {c : R} :
    c ∈ lcIdeal ord N m ↔ ∃ f ∈ N, f m = c ∧ VanishAbove ord f m :=
  Iff.rfl

theorem lcIdeal_mono_submodule {N N' : Submodule R ((σ →₀ ℕ) →₀ R)} (h : N ≤ N')
    (m : σ →₀ ℕ) : lcIdeal ord N m ≤ lcIdeal ord N' m := by
  rintro c ⟨f, hf, hfm, hfv⟩
  exact ⟨f, h hf, hfm, hfv⟩

/-- A nonzero `f` has a top exponent: one in its support above which it vanishes. -/
theorem exists_top (f : (σ →₀ ℕ) →₀ R) (hf : f ≠ 0) :
    ∃ m, f m ≠ 0 ∧ VanishAbove ord f m := by
  have hs : f.support.Nonempty := Finsupp.support_nonempty_iff.mpr hf
  obtain ⟨m, hm, hmax⟩ := Finset.exists_max_image f.support (fun n => ord.toSyn n) hs
  refine ⟨m, Finsupp.mem_support_iff.mp hm, fun n hn => ?_⟩
  by_contra hne
  exact absurd (hmax n (Finsupp.mem_support_iff.mpr hne)) (not_le.mpr hn)

/-- **Leading ideals see everything.** If `N ≤ N'` have the same leading coefficient ideals
(it suffices that those of `N'` are contained in those of `N`), then `N' ≤ N`. -/
theorem le_of_lcIdeal_le {N N' : Submodule R ((σ →₀ ℕ) →₀ R)}
    (h : ∀ m, lcIdeal ord N' m ≤ lcIdeal ord N m) (hNN' : N ≤ N') : N' ≤ N := by
  -- Claim: every `f ∈ N'` vanishing above `toSyn.symm k` lies in `N`; induction on `k`.
  have key : ∀ k : ord.syn, ∀ f ∈ N', VanishAbove ord f (ord.toSyn.symm k) → f ∈ N := by
    intro k
    induction k using WellFoundedLT.induction with
    | _ k ih =>
      intro f hf hfv
      set m := ord.toSyn.symm k with hm
      obtain ⟨g, hg, hgm, hgv⟩ := h m ⟨f, hf, rfl, hfv⟩
      -- `f - g` lies in `N'` and vanishes at `m` and above.
      have hd : f - g ∈ N' := N'.sub_mem hf (hNN' hg)
      suffices hfg : f - g ∈ N by simpa using N.add_mem hfg hg
      by_cases h0 : f - g = 0
      · rw [h0]; exact N.zero_mem
      obtain ⟨m', hm'ne, hm'v⟩ := exists_top ord (f - g) h0
      have hlt : ord.toSyn m' < k := by
        rcases lt_trichotomy (ord.toSyn m') k with hl | he | hg'
        · exact hl
        · exfalso
          apply hm'ne
          have : m' = m := by rw [hm, ← he, AddEquiv.symm_apply_apply]
          rw [this, Finsupp.sub_apply, hgm, sub_self]
        · exfalso
          have hkm : ord.toSyn m < ord.toSyn m' := by rw [hm, AddEquiv.apply_symm_apply]; exact hg'
          apply hm'ne
          rw [Finsupp.sub_apply, hfv m' hkm, hgv m' hkm, sub_self]
      have hv : VanishAbove ord (f - g) (ord.toSyn.symm (ord.toSyn m')) := by
        rw [AddEquiv.symm_apply_apply]; exact hm'v
      exact ih _ hlt _ hd hv
  intro f hf
  by_cases h0 : f = 0
  · rw [h0]; exact N.zero_mem
  obtain ⟨m, -, hmv⟩ := exists_top ord f h0
  exact key (ord.toSyn m) f hf (by rw [AddEquiv.symm_apply_apply]; exact hmv)

end Leading

/-! ## Shift operators and monotone leading ideals -/

section Shift

variable (ord : MonomialOrder σ) (X : σ → Module.End R ((σ →₀ ℕ) →₀ R))
  (α : σ → (σ →₀ ℕ) → Rˣ)

/-- `X i` multiplies the basis vector `e m` by the unit `α i m` and shifts it to `e (m + eᵢ)`. -/
def IsShift : Prop :=
  ∀ i m r, X i (single m r) = single (m + single i 1) ((α i m : R) * r)

/-- `N` is stable under every shift operator. -/
def Stable (N : Submodule R ((σ →₀ ℕ) →₀ R)) : Prop :=
  ∀ i, ∀ f ∈ N, X i f ∈ N

variable {X α}

theorem shift_apply (hX : IsShift X α) (i : σ) (f : (σ →₀ ℕ) →₀ R) :
    X i f = f.sum fun p r => single (p + single i 1) ((α i p : R) * r) := by
  conv_lhs => rw [← Finsupp.sum_single f]
  rw [map_finsuppSum]
  exact Finsupp.sum_congr fun p _ => hX i p (f p)

theorem shift_apply_add (hX : IsShift X α) (i : σ) (f : (σ →₀ ℕ) →₀ R) (m : σ →₀ ℕ) :
    X i f (m + single i 1) = (α i m : R) * f m := by
  rw [shift_apply hX, Finsupp.sum_apply]
  by_cases hm : m ∈ f.support
  · rw [Finsupp.sum, Finset.sum_eq_single m]
    · exact Finsupp.single_eq_same
    · intro p _ hpm
      exact Finsupp.single_eq_of_ne (fun h => hpm (add_right_cancel h).symm)
    · intro h; exact absurd hm h
  · rw [Finsupp.notMem_support_iff.mp hm, mul_zero, Finsupp.sum]
    refine Finset.sum_eq_zero fun p hp => Finsupp.single_eq_of_ne fun h => ?_
    rw [← add_right_cancel h] at hp
    exact hm hp

theorem shift_vanishAbove (hX : IsShift X α) (i : σ) {f : (σ →₀ ℕ) →₀ R} {m : σ →₀ ℕ}
    (hf : VanishAbove ord f m) : VanishAbove ord (X i f) (m + single i 1) := by
  intro n hn
  rw [shift_apply hX, Finsupp.sum_apply, Finsupp.sum]
  refine Finset.sum_eq_zero fun p _ => ?_
  by_cases hpn : p + single i 1 = n
  · subst hpn
    have hlt : ord.toSyn m < ord.toSyn p := by
      rw [map_add, map_add] at hn
      exact lt_of_add_lt_add_right hn
    rw [hf p hlt, mul_zero, Finsupp.single_zero, Finsupp.zero_apply]
  · exact Finsupp.single_eq_of_ne (Ne.symm hpn)

variable (X α) in
/-- **Leading-term shift**: `X i (e m)` has coefficient `α i m` at `m + eᵢ` and vanishes strictly
above `m + eᵢ`; terms below `m + eᵢ` are arbitrary. -/
def IsLeadingShift : Prop :=
  ∀ i m r, X i (single m r) (m + single i 1) = (α i m : R) * r ∧
    VanishAbove ord (X i (single m r)) (m + single i 1)

/-- An exact shift is a leading-term shift, for every monomial order. -/
theorem IsShift.isLeadingShift (hX : IsShift X α) : IsLeadingShift ord X α := by
  intro i m r
  rw [hX i m r]
  refine ⟨Finsupp.single_eq_same, fun n hn => Finsupp.single_eq_of_ne fun h => ?_⟩
  rw [h] at hn
  exact lt_irrefl _ hn

theorem toSyn_add_lt {p m : σ →₀ ℕ} (i : σ) (h : ord.toSyn p < ord.toSyn m) :
    ord.toSyn (p + single i 1) < ord.toSyn (m + single i 1) := by
  rw [map_add, map_add]
  exact add_lt_add_of_lt_of_le h le_rfl

theorem toSyn_add_le {p m : σ →₀ ℕ} (i : σ) (h : ord.toSyn p ≤ ord.toSyn m) :
    ord.toSyn (p + single i 1) ≤ ord.toSyn (m + single i 1) := by
  rw [map_add, map_add]
  exact add_le_add h le_rfl

/-- Below the top: if `f` vanishes above `m`, every other exponent of its support lies below `m`. -/
theorem lt_of_vanishAbove {f : (σ →₀ ℕ) →₀ R} {m p : σ →₀ ℕ} (hf : VanishAbove ord f m)
    (hp : f p ≠ 0) (hpm : p ≠ m) : ord.toSyn p < ord.toSyn m := by
  rcases lt_trichotomy (ord.toSyn p) (ord.toSyn m) with h | h | h
  · exact h
  · exact absurd (ord.toSyn.injective h) hpm
  · exact absurd (hf p h) hp

theorem le_of_vanishAbove {f : (σ →₀ ℕ) →₀ R} {m p : σ →₀ ℕ} (hf : VanishAbove ord f m)
    (hp : f p ≠ 0) : ord.toSyn p ≤ ord.toSyn m :=
  not_lt.mp fun h => hp (hf p h)

theorem leading_apply_add (hX : IsLeadingShift ord X α) (i : σ) {f : (σ →₀ ℕ) →₀ R}
    {m : σ →₀ ℕ} (hf : VanishAbove ord f m) : X i f (m + single i 1) = (α i m : R) * f m := by
  conv_lhs => rw [← Finsupp.sum_single f]
  rw [map_finsuppSum, Finsupp.sum_apply, Finsupp.sum]
  have hoff : ∀ p ∈ f.support, p ≠ m → X i (single p (f p)) (m + single i 1) = 0 := fun p hp hpm =>
    (hX i p (f p)).2 _ (toSyn_add_lt ord i
      (lt_of_vanishAbove ord hf (Finsupp.mem_support_iff.mp hp) hpm))
  by_cases hm : m ∈ f.support
  · rw [Finset.sum_eq_single m hoff (fun h => absurd hm h)]
    exact (hX i m (f m)).1
  · rw [Finsupp.notMem_support_iff.mp hm, mul_zero]
    exact Finset.sum_eq_zero fun p hp => hoff p hp fun h => hm (h ▸ hp)

theorem leading_vanishAbove (hX : IsLeadingShift ord X α) (i : σ) {f : (σ →₀ ℕ) →₀ R}
    {m : σ →₀ ℕ} (hf : VanishAbove ord f m) : VanishAbove ord (X i f) (m + single i 1) := by
  intro n hn
  conv_lhs => rw [← Finsupp.sum_single f]
  rw [map_finsuppSum, Finsupp.sum_apply, Finsupp.sum]
  refine Finset.sum_eq_zero fun p hp => (hX i p (f p)).2 n ?_
  exact lt_of_le_of_lt (toSyn_add_le ord i
    (le_of_vanishAbove ord hf (Finsupp.mem_support_iff.mp hp))) hn

/-- One shift step: `lcIdeal N m ≤ lcIdeal N (m + eᵢ)` for a stable `N`. -/
theorem lcIdeal_le_shift (hX : IsLeadingShift ord X α) {N : Submodule R ((σ →₀ ℕ) →₀ R)}
    (hN : Stable X N) (i : σ) (m : σ →₀ ℕ) :
    lcIdeal ord N m ≤ lcIdeal ord N (m + single i 1) := by
  rintro c ⟨f, hf, rfl, hfv⟩
  have h1 : (α i m : R) * f m ∈ lcIdeal ord N (m + single i 1) :=
    ⟨X i f, hN i f hf, leading_apply_add ord hX i hfv, leading_vanishAbove ord hX i hfv⟩
  have h2 := (lcIdeal ord N (m + single i 1)).mul_mem_left ((α i m)⁻¹ : Rˣ) h1
  rwa [← mul_assoc, Units.inv_mul, one_mul] at h2

/-- **Stable submodules give monotone leading ideals**: `lcIdeal N m ≤ lcIdeal N (m + b)`. -/
theorem lcIdeal_mono (hX : IsLeadingShift ord X α) {N : Submodule R ((σ →₀ ℕ) →₀ R)} (hN : Stable X N)
    (b : σ →₀ ℕ) : ∀ m, lcIdeal ord N m ≤ lcIdeal ord N (m + b) := by
  induction b using Finsupp.induction with
  | zero => intro m; rw [add_zero]
  | single_add i k b _ _ ih =>
    have hk : ∀ k : ℕ, ∀ m, lcIdeal ord N m ≤ lcIdeal ord N (m + single i k) := by
      intro k
      induction k with
      | zero => intro m; rw [Finsupp.single_zero, add_zero]
      | succ k ihk =>
        intro m
        rw [Finsupp.single_add, ← add_assoc]
        exact (ihk m).trans (lcIdeal_le_shift ord hX hN i _)
    intro m
    rw [← add_assoc]
    exact (hk k m).trans (ih _)

end Shift

/-! ## Monotone families of ideals are polynomial ideals -/

section Poly

variable [DecidableEq σ]

/-- The ideal of `R[σ]` of polynomials whose `m`-th coefficient lies in `I m`, for a family
`I` that is monotone for divisibility. -/
def polyIdeal (I : (σ →₀ ℕ) → Ideal R) (hI : ∀ m b, I m ≤ I (m + b)) :
    Ideal (MvPolynomial σ R) where
  carrier := {P | ∀ m, P.coeff m ∈ I m}
  add_mem' := by
    intro P Q hP hQ m
    rw [MvPolynomial.coeff_add]
    exact (I m).add_mem (hP m) (hQ m)
  zero_mem' := fun m => by rw [MvPolynomial.coeff_zero]; exact (I m).zero_mem
  smul_mem' := by
    intro Q P hP m
    rw [smul_eq_mul, MvPolynomial.coeff_mul]
    refine Submodule.sum_mem _ fun x hx => (I m).mul_mem_left _ ?_
    have hx' : x.2 + x.1 = m := by
      rw [add_comm]; exact Finset.mem_antidiagonal.mp hx
    rw [← hx']
    exact hI x.2 x.1 (hP x.2)

theorem monomial_mem_polyIdeal {I : (σ →₀ ℕ) → Ideal R} {hI : ∀ m b, I m ≤ I (m + b)}
    {m : σ →₀ ℕ} {c : R} : MvPolynomial.monomial m c ∈ polyIdeal I hI ↔ c ∈ I m := by
  constructor
  · intro h
    simpa [MvPolynomial.coeff_monomial] using h m
  · intro h n
    rw [MvPolynomial.coeff_monomial]
    split_ifs with hmn
    · rw [← hmn]; exact h
    · exact (I n).zero_mem

end Poly

/-! ## The chain condition -/

section Chain

variable [DecidableEq σ] [Finite σ] [IsNoetherianRing R]
  {X : σ → Module.End R ((σ →₀ ℕ) →₀ R)} {α : σ → (σ →₀ ℕ) → Rˣ}

/-- **Ascending chains of stable submodules stabilise.** -/
theorem stabilizes (ord : MonomialOrder σ) (hX : IsLeadingShift ord X α) (N : ℕ →o Submodule R ((σ →₀ ℕ) →₀ R))
    (hN : ∀ n, Stable X (N n)) : ∃ n, ∀ k, n ≤ k → N n = N k := by
  let J : ℕ →o Ideal (MvPolynomial σ R) :=
    ⟨fun n => polyIdeal (lcIdeal ord (N n)) (fun m b => lcIdeal_mono ord hX (hN n) b m),
      fun a b hab P hP m => lcIdeal_mono_submodule ord (N.monotone hab) m (hP m)⟩
  obtain ⟨n, hn⟩ := monotone_stabilizes_iff_noetherian.mpr
    (inferInstance : IsNoetherian (MvPolynomial σ R) (MvPolynomial σ R)) J
  refine ⟨n, fun k hk => le_antisymm (N.monotone hk) ?_⟩
  refine le_of_lcIdeal_le ord (fun m c hc => ?_) (N.monotone hk)
  have hJ : MvPolynomial.monomial m c ∈ J k :=
    (monomial_mem_polyIdeal (hI := fun m b => lcIdeal_mono ord hX (hN k) b m)).mpr hc
  rw [← hn k hk] at hJ
  exact (monomial_mem_polyIdeal (hI := fun m b => lcIdeal_mono ord hX (hN n) b m)).mp hJ

end Chain

/-! ## Algebras with a skew monomial basis -/

section Algebra

variable [DecidableEq σ] [Finite σ] [IsNoetherianRing R]
  {A : Type*} [Ring A] [Algebra R A]

/-- **Filtered skew Hilbert basis theorem (left).** Let `A` be an `R`-algebra with a basis `b m`,
`m : σ →₀ ℕ`, and `x i ∈ A` such that, for a monomial order, `x i * b m` has coefficient the
unit `α i m` at `m + eᵢ` and none strictly above: `x i * b m = α i m • b (m + eᵢ) + (lower)`.
Then `A` is left Noetherian. -/
theorem isNoetherianRing_of_basis_leading (ord : MonomialOrder σ) (b : Module.Basis (σ →₀ ℕ) R A)
    (x : σ → A) (α : σ → (σ →₀ ℕ) → Rˣ)
    (hx : ∀ i m, b.repr (x i * b m) (m + single i 1) = α i m ∧
      VanishAbove ord (b.repr (x i * b m)) (m + single i 1)) :
    IsNoetherianRing A := by
  let X : σ → Module.End R ((σ →₀ ℕ) →₀ R) := fun i =>
    b.repr.toLinearMap ∘ₗ LinearMap.mulLeft R (x i) ∘ₗ b.repr.symm.toLinearMap
  have hXe : ∀ i m r, X i (single m r) = r • b.repr (x i * b m) := by
    intro i m r
    simp only [X, LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
      Module.Basis.repr_symm_single, LinearMap.mulLeft_apply, map_smul]
  have hX : IsLeadingShift ord X α := by
    intro i m r
    rw [hXe]
    refine ⟨?_, fun n hn => ?_⟩
    · rw [Finsupp.smul_apply, (hx i m).1, smul_eq_mul, mul_comm]
    · rw [Finsupp.smul_apply, (hx i m).2 n hn, smul_zero]
  rw [IsNoetherianRing, ← monotone_stabilizes_iff_noetherian]
  intro f
  let N : ℕ →o Submodule R ((σ →₀ ℕ) →₀ R) :=
    ⟨fun n => ((f n).restrictScalars R).map b.repr.toLinearMap,
      fun a c hac => Submodule.map_mono (f.monotone hac)⟩
  have hN : ∀ n, Stable X (N n) := by
    rintro n i _ ⟨a, ha, rfl⟩
    refine ⟨x i * a, (f n).smul_mem (x i) ha, ?_⟩
    simp [X]
  obtain ⟨n, hn⟩ := stabilizes ord hX N hN
  refine ⟨n, fun k hk => ?_⟩
  have h := hn k hk
  exact Submodule.restrictScalars_injective R A A
    (Submodule.map_injective_of_injective b.repr.injective h)

/-- **Filtered skew Hilbert basis theorem (right).** The mirror hypothesis on `b m * x i` gives
right Noetherian: `Aᵐᵒᵖ` is (left) Noetherian. -/
theorem isNoetherianRing_op_of_basis_leading (ord : MonomialOrder σ)
    (b : Module.Basis (σ →₀ ℕ) R A) (x : σ → A) (α : σ → (σ →₀ ℕ) → Rˣ)
    (hx : ∀ i m, b.repr (b m * x i) (m + single i 1) = α i m ∧
      VanishAbove ord (b.repr (b m * x i)) (m + single i 1)) :
    IsNoetherianRing Aᵐᵒᵖ := by
  refine isNoetherianRing_of_basis_leading ord (b.map (MulOpposite.opLinearEquiv R))
    (fun i => MulOpposite.op (x i)) α fun i m => ?_
  have hr : ∀ a : A, (b.map (MulOpposite.opLinearEquiv R)).repr (MulOpposite.op a) = b.repr a :=
    fun a => by simp [Module.Basis.map_repr]
  simp only [Module.Basis.map_apply, MulOpposite.coe_opLinearEquiv, ← MulOpposite.op_mul, hr]
  exact hx i m

/-- **Filtered skew Hilbert basis theorem, spanning form (left).** Let `mono m`, `m : σ →₀ ℕ`,
span the `R`-algebra `A` (no independence is assumed), and let `x i ∈ A` be such that each
`x i * mono m` can be written as `α i m • mono (m + eᵢ)` plus a combination of `mono n` with `n`
strictly below `m + eᵢ`, for a unit `u`. Then `A` is left Noetherian.

This is the leading-term argument run on the free module `(σ →₀ ℕ) →₀ R`, which maps onto `A`: a
left ideal of `A` pulls back to a submodule stable under lifts of the `x i`. -/
theorem isNoetherianRing_of_span_leading (ord : MonomialOrder σ) (mono : (σ →₀ ℕ) → A)
    (hspan : ⊤ ≤ Submodule.span R (Set.range mono)) (x : σ → A)
    (hx : ∀ i m, ∃ (u : Rˣ) (g : (σ →₀ ℕ) →₀ R), g (m + single i 1) = u ∧
      VanishAbove ord g (m + single i 1) ∧ Finsupp.linearCombination R mono g = x i * mono m) :
    IsNoetherianRing A := by
  choose α g hg1 hg2 hg3 using hx
  let π : ((σ →₀ ℕ) →₀ R) →ₗ[R] A := Finsupp.linearCombination R mono
  let X : σ → Module.End R ((σ →₀ ℕ) →₀ R) := fun i => Finsupp.linearCombination R (g i)
  have hXe : ∀ i m r, X i (single m r) = r • g i m := fun i m r => by
    simp [X]
  have hX : IsLeadingShift ord X α := by
    intro i m r
    rw [hXe]
    refine ⟨?_, fun n hn => ?_⟩
    · rw [Finsupp.smul_apply, hg1, smul_eq_mul, mul_comm]
    · rw [Finsupp.smul_apply, hg2 i m n hn, smul_zero]
  have hπX : ∀ i f, π (X i f) = x i * π f := by
    intro i f
    have h : π ∘ₗ X i = LinearMap.mulLeft R (x i) ∘ₗ π := by
      refine Finsupp.lhom_ext fun m r => ?_
      simp only [LinearMap.coe_comp, Function.comp_apply, hXe, map_smul, LinearMap.mulLeft_apply]
      simp only [π, Finsupp.linearCombination_single, hg3, mul_smul_comm]
    exact congrArg (fun φ => φ f) h
  have hsurj : Function.Surjective π := by
    rw [← LinearMap.range_eq_top, eq_top_iff]
    simpa [π, Finsupp.range_linearCombination] using hspan
  rw [IsNoetherianRing, ← monotone_stabilizes_iff_noetherian]
  intro f
  let N : ℕ →o Submodule R ((σ →₀ ℕ) →₀ R) :=
    ⟨fun n => ((f n).restrictScalars R).comap π,
      fun a c hac => Submodule.comap_mono (f.monotone hac)⟩
  have hN : ∀ n, Stable X (N n) := by
    intro n i v hv
    change π (X i v) ∈ f n
    rw [hπX]
    exact (f n).smul_mem (x i) hv
  obtain ⟨n, hn⟩ := stabilizes ord hX N hN
  refine ⟨n, fun k hk => ?_⟩
  have h := congrArg (Submodule.map π) (hn k hk)
  simp only [N] at h
  erw [Submodule.map_comap_eq_of_surjective hsurj, Submodule.map_comap_eq_of_surjective hsurj] at h
  exact Submodule.restrictScalars_injective R A A h

omit [DecidableEq σ] [Finite σ] [IsNoetherianRing R] in
/-- The exact-shift hypothesis `x i * b m = α i m • b (m + eᵢ)` in coordinates. -/
theorem repr_of_exact (ord : MonomialOrder σ) (b : Module.Basis (σ →₀ ℕ) R A) {a : A} {m : σ →₀ ℕ}
    {u : R} (h : a = u • b m) : b.repr a m = u ∧ VanishAbove ord (b.repr a) m := by
  subst h
  refine ⟨by simp, fun n hn => ?_⟩
  rw [map_smul, Module.Basis.repr_self, Finsupp.smul_apply,
    Finsupp.single_eq_of_ne (fun h => lt_irrefl _ (h ▸ hn)), smul_zero]

/-- **Skew Hilbert basis theorem (left).** An `R`-algebra with a basis `b m`, `m : σ →₀ ℕ`, on
which elements `x i` act by `x i * b m = α i m • b (m + eᵢ)` with unit `α i m` is left
Noetherian. -/
theorem isNoetherianRing_of_basis (ord : MonomialOrder σ) (b : Module.Basis (σ →₀ ℕ) R A) (x : σ → A)
    (α : σ → (σ →₀ ℕ) → Rˣ) (hx : ∀ i m, x i * b m = (α i m : R) • b (m + single i 1)) :
    IsNoetherianRing A :=
  isNoetherianRing_of_basis_leading ord b x α fun i m => repr_of_exact ord b (hx i m)

/-- **Skew Hilbert basis theorem (right).** If `b m * x i = α i m • b (m + eᵢ)` with unit
`α i m`, then `A` is right Noetherian: `Aᵐᵒᵖ` is (left) Noetherian. -/
theorem isNoetherianRing_op_of_basis (ord : MonomialOrder σ) (b : Module.Basis (σ →₀ ℕ) R A) (x : σ → A)
    (α : σ → (σ →₀ ℕ) → Rˣ) (hx : ∀ i m, b m * x i = (α i m : R) • b (m + single i 1)) :
    IsNoetherianRing Aᵐᵒᵖ :=
  isNoetherianRing_op_of_basis_leading ord b x α fun i m => repr_of_exact ord b (hx i m)

end Algebra

end SkewMonomial
