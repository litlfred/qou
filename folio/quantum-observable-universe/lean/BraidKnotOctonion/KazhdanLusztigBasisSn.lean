import MathlibExt.TriangularBarBasis
import BraidKnotOctonion.HeckeIntertwiner
import BraidKnotOctonion.HeckeSpecialization
import HeckeTemperleyLieb.BarAntiInvolution
import HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge
import HeckeTemperleyLieb.HeckeMultiplicationRule
import HeckeTemperleyLieb.MarkovTraceAtOne

/-!
# The Kazhdan–Lusztig basis of `H_{n+1}(q)`, and its value at `q = 1`

`k` is a commutative ring, `A = k[q, q⁻¹]`, and `H = H_{n+1}` is the Hecke algebra over `A` with
generators `σ_1, …, σ_n`, `σ_i² = (q - q⁻¹) σ_i + 1`, and standard basis `T_w`, `w ∈ S_{n+1}`. The bar
involution of `H` is the ring map with `q ↦ q⁻¹` and `σ_i ↦ σ_i⁻¹`. The length `ℓ(w)` is the
inversion number.

* `existsUnique_kl`: for each `w` there is exactly one bar-invariant `C_w` with

      C_w = T_w + Σ_{ℓ(y) < ℓ(w)} p_{y,w} T_y,   p_{y,w} ∈ q⁻¹ k[q⁻¹].

  So `C_w` is the only bar-invariant element that reduces to `T_w` at `q = ∞`.
* `klBasis`: the `C_w` form a basis of `H`, self-dual under the bar involution.
* `klPoly`: over `k = ℤ` the coefficients `p_{y,w}` are Laurent polynomials with integer coefficients.
  `klAt q w = Σ_y p_{y,w}(q) T_y` is the element at a unit `q` of any commutative ring `R`, and
  `klAtBasis` says that these form a basis of `H_{n+1}(R, q)`. For `R = k[q, q⁻¹]` they are the `C_w`
  (`klAt_isKL`), so the `p_{y,w}` do not depend on `k`.
* `klOne w = Σ_y p_{y,w}(1) y`: at `q = 1` the algebra is the group algebra `R[S_{n+1}]` (`toGroupAlgebra_bijective`), the element
  `C_w` goes to `klOne w` (`toGroupAlgebra_klAt`), and `klOneBasis` says that these form a basis of
  `R[S_{n+1}]`. The coefficients are integers, `1` at `y = w` and `0` at `y ≠ w` with `ℓ(y) ≥ ℓ(w)`.
  In particular `w ↦ klOne w` is injective (`klOne_injective`).

## Proof

`σ_i⁻¹ = σ_i - (q - q⁻¹)`, and multiplying `T_y` by `σ_i` gives terms of length at most `ℓ(y) + 1`.
So `bar T_w = T_w + (terms of smaller length)`, and `Module.Basis.SelfDual.existsUnique_selfDual`
applies with `P = q⁻¹ k[q⁻¹]`. A Laurent polynomial in `P` fixed by `q ↦ q⁻¹` is zero. If
`bar a = - a`, then `a = b - bar b` for `b` the part of `a` in negative degrees, provided that the
constant term of `a` vanishes. Over `ℤ` it does. Over a ring with `2`-torsion it need not, and there
existence follows by base change from `ℤ`.

-- Ref: [kazhdan-lusztig1979] Theorem 1.1 (their `C'_w`)
-- Ref: [lusztig1990] Canonical bases arising from quantized enveloping algebras
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.KazhdanLusztigSn

open Equiv Finset QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeSpecialization
open HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge
open Module.Basis.SelfDual LaurentPolynomial

/-! ## The bar involution is triangular -/

section Triangular

variable {K : Type*} [CommRing K] {q qi : K} {n : ℕ}

/-- `x` is a combination of the `T_y` with `ℓ(y) < k`. -/
abbrev LowerThan (q qi : K) (k : ℕ) (x : Hecke K q qi n) : Prop := Below (stdBasisAny q qi n) ninv k x

theorem LowerThan.mono {k l : ℕ} (h : k ≤ l) {x : Hecke K q qi n} (hx : LowerThan q qi k x) :
    LowerThan q qi l x := fun y hy => hx y (h.trans hy)

theorem LowerThan.add {k : ℕ} {x y : Hecke K q qi n} (hx : LowerThan q qi k x)
    (hy : LowerThan q qi k y) : LowerThan q qi k (x + y) := fun z hz => by
  rw [map_add, Finsupp.add_apply, hx z hz, hy z hz, add_zero]

theorem LowerThan.smul {k : ℕ} (c : K) {x : Hecke K q qi n} (hx : LowerThan q qi k x) :
    LowerThan q qi k (c • x) := fun z hz => by
  rw [map_smul, Finsupp.smul_apply, hx z hz, smul_zero]

theorem lowerThan_stdElt {k : ℕ} {w : Perm (Fin (n + 1))} (h : ninv w < k) :
    LowerThan q qi k (stdElt n w) := fun z hz => by
  rw [← stdBasisAny_apply, Module.Basis.repr_self, Finsupp.single_apply, if_neg]
  rintro rfl
  omega

/-- Multiplying by a generator raises the length by at most one. -/
theorem LowerThan.mul_σ {k : ℕ} {x : Hecke K q qi n} (hx : LowerThan q qi k x) (i : Fin n) :
    LowerThan q qi (k + 1) (x * Hecke.σ K q qi n i) := by
  rw [← (stdBasisAny q qi n).sum_repr x, sum_mul]
  refine Finset.sum_induction _ _ (fun _ _ => LowerThan.add) (fun z _ => by simp) fun y _ => ?_
  by_cases hy : k ≤ ninv y
  · rw [hx y hy, zero_smul, zero_mul]; exact fun z _ => by simp
  · have hle := ninv_mul_adjT_le y i
    rw [smul_mul_assoc, stdBasisAny_apply, stdElt_mul_σ]
    refine LowerThan.smul _ ?_
    split_ifs
    · exact lowerThan_stdElt (by omega)
    · exact ((lowerThan_stdElt (by omega)).smul _).add ((lowerThan_stdElt (by omega)).smul _)

/-- A product of `k` generators and the product of their inverses differ by terms of length below
`k`, and both have length at most `k`. -/
theorem lowerThan_word (u : List (Fin n)) :
    LowerThan q qi (u.length + 1) ((u.map (Hecke.σ K q qi n)).prod) ∧
    LowerThan q qi u.length ((u.map (Hecke.σInv K q qi n)).prod - (u.map (Hecke.σ K q qi n)).prod) := by
  induction u using List.reverseRecOn with
  | nil =>
    refine ⟨?_, fun z _ => by simp⟩
    rw [List.map_nil, List.prod_nil, ← stdElt_one n]
    exact lowerThan_stdElt (by rw [ninv_one]; simp)
  | append_singleton u i ih =>
    obtain ⟨h1, h2⟩ := ih
    simp only [List.map_append, List.prod_append, List.map_singleton, List.prod_singleton,
      List.length_append, List.length_singleton]
    refine ⟨h1.mul_σ i, ?_⟩
    set a := (u.map (Hecke.σInv K q qi n)).prod
    set b := (u.map (Hecke.σ K q qi n)).prod
    have ha : LowerThan q qi (u.length + 1) a := by
      have := (h2.mono (Nat.le_succ _)).add h1
      rwa [sub_add_cancel] at this
    have e : a * Hecke.σInv K q qi n i - b * Hecke.σ K q qi n i
        = (a - b) * Hecke.σ K q qi n i + (-(q - qi)) • a := by
      rw [Hecke.σInv, mul_sub, mul_smul_comm, mul_one, neg_smul, sub_mul]; abel
    rw [e]
    exact (h2.mul_σ i).add (ha.smul _)

/-- **The bar involution is triangular on the standard basis.** -/
theorem isTriangularBar (hqi : q * qi = 1) (τ : K →+* K) (hτ : Function.Involutive τ)
    (hτq : τ q = qi) (hτqi : τ qi = q) :
    IsTriangularBar (stdBasisAny q qi n) ninv τ (heckeBarRingHom hqi τ hτq hτqi n).toAddMonoidHom := by
  have key : ∀ w : Perm (Fin (n + 1)), LowerThan q qi (ninv w)
      (heckeBarRingHom hqi τ hτq hτqi n (stdElt n w) - stdElt n w) := by
    intro w
    have h := (lowerThan_word (K := K) (q := q) (qi := qi) (stdWord n w)).2
    rw [stdWord_length] at h
    have e : heckeBarRingHom hqi τ hτq hτqi n (stdElt n w)
        = ((stdWord n w).map (Hecke.σInv K q qi n)).prod := by
      rw [stdElt_eq_prod_word, map_list_prod, List.map_map]
      congr 2
      funext i
      exact hecke_bar_ring_hom_sigma hqi τ hτq hτqi n i
    rw [e, stdElt_eq_prod_word (K := K) (q := q) (qi := qi) n w]
    exact h
  have coeff : ∀ w y, ninv w ≤ ninv y → (stdBasisAny q qi n).repr
      (heckeBarRingHom hqi τ hτq hτqi n (stdElt n w)) y = if w = y then 1 else 0 := by
    intro w y h
    have := key w y h
    rw [map_sub, Finsupp.sub_apply, sub_eq_zero] at this
    rw [this, ← stdBasisAny_apply, Module.Basis.repr_self, Finsupp.single_apply]
  refine ⟨hecke_bar_ring_hom_smul hqi τ hτq hτqi n,
    hecke_bar_ring_hom_involutive hqi τ hτ hτq hτqi n, fun w => ?_, fun w y hy h0 => ?_⟩
  · have := coeff w w le_rfl
    rw [if_pos rfl] at this
    rw [stdBasisAny_apply]; exact this
  · by_contra h
    have := coeff w y (not_lt.mp h)
    rw [if_neg (Ne.symm hy)] at this
    rw [stdBasisAny_apply] at h0
    exact h0 this

end Triangular

/-! ## Laurent polynomials in negative degrees -/

section Laurent

variable (k : Type*) [CommRing k]

/-- `q⁻¹ k[q⁻¹]`, the Laurent polynomials with terms in negative degrees only. -/
def negPart : AddSubgroup k[T;T⁻¹] where
  carrier := {a | ∀ m : ℤ, 0 ≤ m → a.coeff m = 0}
  zero_mem' := fun _ _ => rfl
  add_mem' := fun {a b} ha hb m hm => by
    have : (a + b).coeff m = a.coeff m + b.coeff m := Finsupp.add_apply _ _ _
    rw [this, ha m hm, hb m hm, add_zero]
  neg_mem' := fun {a} ha m hm => by
    have : (-a).coeff m = -a.coeff m := Finsupp.neg_apply _ _
    rw [this, ha m hm, neg_zero]

variable {k}

theorem mem_negPart {a : k[T;T⁻¹]} : a ∈ negPart k ↔ ∀ m : ℤ, 0 ≤ m → a.coeff m = 0 := Iff.rfl

/-- A Laurent polynomial in negative degrees fixed by `q ↦ q⁻¹` is zero. -/
theorem negPart_fixed (p : k[T;T⁻¹]) (hp : p ∈ negPart k) (h : invert p = p) : p = 0 := by
  refine AddMonoidAlgebra.ext (Finsupp.ext fun m => ?_)
  rcases le_or_gt 0 m with hm | hm
  · exact hp m hm
  · have := congrArg (fun f : k[T;T⁻¹] => f.coeff m) h
    simp only [invert_apply] at this
    rw [← this]
    exact hp (-m) (by omega)

/-- Over `ℤ`, a Laurent polynomial with `bar a = - a` is `b - bar b` with `b` in negative degrees. -/
theorem negPart_split (a : ℤ[T;T⁻¹]) (h : invert a = -a) :
    ∃ b ∈ negPart ℤ, a = b - invert b := by
  have hc : ∀ m : ℤ, a.coeff (-m) = -a.coeff m := fun m => by
    have := congrArg (fun f : ℤ[T;T⁻¹] => f.coeff m) h
    simp only [invert_apply] at this
    exact this.trans (Finsupp.neg_apply _ _)
  let b : ℤ[T;T⁻¹] := .ofCoeff (Finsupp.filter (fun m : ℤ => m < 0) a.coeff)
  have hb : ∀ m : ℤ, b.coeff m = if m < 0 then a.coeff m else 0 := fun m =>
    Finsupp.filter_apply _ _ _
  refine ⟨b, fun m hm => by rw [hb, if_neg (not_lt.mpr hm)],
    AddMonoidAlgebra.ext (Finsupp.ext fun m => ?_)⟩
  have e : (b - invert b).coeff m = b.coeff m - b.coeff (-m) := by
    rw [← invert_apply]; exact Finsupp.sub_apply _ _ _
  rw [e, hb, hb]
  rcases lt_trichotomy m 0 with hm | rfl | hm
  · rw [if_pos hm, if_neg (by omega), sub_zero]
  · have := hc 0
    rw [neg_zero] at this
    simp only [lt_irrefl, if_false, neg_zero, sub_zero]
    omega
  · rw [if_neg (by omega), if_pos (by omega), hc, zero_sub, neg_neg]

end Laurent

/-! ## The Kazhdan–Lusztig basis over `k[q, q⁻¹]` -/

section Generic

variable (k : Type*) [CommRing k] (n : ℕ)

/-- The generic Hecke algebra `H_{n+1}` over `k[q, q⁻¹]`. -/
abbrev Gen : Type _ := Hecke k[T;T⁻¹] (T 1) (T (-1)) n

theorem T_mul_T_neg : (T 1 : k[T;T⁻¹]) * T (-1) = 1 := by rw [← T_add]; simp

theorem invert_T_one : (invert (R := k)).toRingEquiv.toRingHom (T 1) = T (-1) := invert_T 1

theorem invert_T_neg_one : (invert (R := k)).toRingEquiv.toRingHom (T (-1)) = T 1 := by
  change invert (T (-1) : k[T;T⁻¹]) = T 1
  rw [invert_T, neg_neg]

/-- The bar involution of the generic Hecke algebra: `q ↦ q⁻¹`, `σ_i ↦ σ_i⁻¹`. -/
noncomputable def bar : Gen k n →+* Gen k n :=
  heckeBarRingHom (T_mul_T_neg k) (invert (R := k)).toRingEquiv.toRingHom (invert_T_one k)
    (invert_T_neg_one k) n

theorem bar_triangular : IsTriangularBar (stdBasisAny (T 1 : k[T;T⁻¹]) (T (-1)) n) ninv
    (invert (R := k)).toRingEquiv.toRingHom (bar k n).toAddMonoidHom :=
  isTriangularBar (T_mul_T_neg k) _ involutive_invert (invert_T_one k) (invert_T_neg_one k)

/-- **`c` is the Kazhdan–Lusztig element of `w`**: it is bar-invariant, and `c = T_w +` terms
`p T_y` with `ℓ(y) < ℓ(w)` and `p ∈ q⁻¹ k[q⁻¹]`. -/
abbrev IsKL (w : Perm (Fin (n + 1))) (c : Gen k n) : Prop :=
  IsSelfDual (stdBasisAny (T 1 : k[T;T⁻¹]) (T (-1)) n) ninv (bar k n).toAddMonoidHom (negPart k) w c

variable {k n}

theorem IsKL.unique {w : Perm (Fin (n + 1))} {c c' : Gen k n} (h : IsKL k n w c)
    (h' : IsKL k n w c') : c = c' :=
  (bar_triangular k n).selfDual_unique negPart_fixed h h'

theorem existsUnique_int (w : Perm (Fin (n + 1))) : ∃! c, IsKL ℤ n w c :=
  (bar_triangular ℤ n).existsUnique_selfDual negPart_fixed negPart_split w

variable (n) in
/-- The Kazhdan–Lusztig element `C_w` over `ℤ[q, q⁻¹]`. -/
noncomputable def klInt (w : Perm (Fin (n + 1))) : Gen ℤ n := (existsUnique_int w).choose

theorem klInt_isKL (w : Perm (Fin (n + 1))) : IsKL ℤ n w (klInt n w) :=
  (existsUnique_int w).choose_spec.1

/-- **The Kazhdan–Lusztig coefficient** `p_{y,w} ∈ ℤ[q, q⁻¹]`. In terms of the Kazhdan–Lusztig
polynomial, `p_{y,w} = q^{ℓ(y) - ℓ(w)} P_{y,w}(q²)` (from the literature, not proved here). -/
noncomputable def klPoly (y w : Perm (Fin (n + 1))) : ℤ[T;T⁻¹] :=
  (stdBasisAny (T 1 : ℤ[T;T⁻¹]) (T (-1)) n).repr (klInt n w) y

theorem klPoly_self (w : Perm (Fin (n + 1))) : klPoly w w = 1 := (klInt_isKL w).diag

theorem klPoly_mem {y w : Perm (Fin (n + 1))} (h : y ≠ w) : klPoly y w ∈ negPart ℤ :=
  (klInt_isKL w).mem y h

theorem klPoly_eq_zero {y w : Perm (Fin (n + 1))} (h : y ≠ w) (hl : ninv w ≤ ninv y) :
    klPoly y w = 0 :=
  by_contra fun h0 => absurd ((klInt_isKL w).tri y h h0) (not_lt.mpr hl)

end Generic

/-! ## The value at any unit of any commutative ring -/

section At

variable {R : Type*} [CommRing R] (n : ℕ)

/-- The value of an integer Laurent polynomial at a unit `q` of `R`. -/
noncomputable def ev (q : Rˣ) : ℤ[T;T⁻¹] →+* R := eval₂ (Int.castRingHom R) q

theorem ev_T_one (q : Rˣ) : ev q (T 1) = q := by rw [ev, eval₂_T, zpow_one]

theorem ev_T_neg_one (q : Rˣ) : ev q (T (-1)) = (q⁻¹ : Rˣ) := by rw [ev, eval₂_T, zpow_neg_one]

/-- `C_w(q) = Σ_y p_{y,w}(q) T_y` in `H_{n+1}(R, q)`. -/
noncomputable def klAt (q : Rˣ) (w : Perm (Fin (n + 1))) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n :=
  ∑ y, ev q (klPoly y w) • stdElt n y

variable {n}

theorem repr_klAt (q : Rˣ) (y w : Perm (Fin (n + 1))) :
    (stdBasisAny (q : R) ((q⁻¹ : Rˣ) : R) n).repr (klAt n q w) y = ev q (klPoly y w) := by
  simp only [klAt, ← stdBasisAny_apply (q : R) ((q⁻¹ : Rˣ) : R)]
  rw [Module.Basis.repr_sum_self]

variable (n) in
/-- **The Kazhdan–Lusztig elements form a basis of `H_{n+1}(R, q)`**, for every unit `q` of every
commutative ring `R`. -/
noncomputable def klAtBasis (q : Rˣ) :
    Module.Basis (Perm (Fin (n + 1))) R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :=
  basisOfLeading (stdBasisAny (q : R) ((q⁻¹ : Rˣ) : R) n) ninv (klAt n q)
    (fun w => by rw [repr_klAt, klPoly_self, map_one])
    (fun w y hy h0 => by
      rw [repr_klAt] at h0
      by_contra h
      exact h0 (by rw [klPoly_eq_zero hy (not_lt.mp h), map_zero]))

theorem klAtBasis_apply (q : Rˣ) (w : Perm (Fin (n + 1))) : klAtBasis n q w = klAt n q w :=
  basisOfLeading_apply _ _ _ _ _ _

/-- The ring map `H_{n+1}(ℤ[q, q⁻¹]) → H_{n+1}(R, q)`. -/
noncomputable def spec (q : Rˣ) : Gen ℤ n →+* Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n :=
  letI : Algebra ℤ[T;T⁻¹] (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) := Algebra.compHom _ (ev q)
  (Hecke.lift ℤ[T;T⁻¹] (T 1) (T (-1)) n (A := Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n)
    (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n)
    (fun i => by
      have h : Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n i * Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n i
          = ev q (T 1 - T (-1)) • Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n i
            + ev q (T 1 * T (-1)) • 1 := by
        rw [map_sub, map_mul, ev_T_one, ev_T_neg_one]
        exact Hecke.σ_quadratic R (q : R) ((q⁻¹ : Rˣ) : R) n i
      exact h)
    (Hecke.σ_braid R _ _ n) (Hecke.σ_commute R _ _ n)).toRingHom

theorem spec_σ (q : Rˣ) (i : Fin n) :
    spec q (Hecke.σ ℤ[T;T⁻¹] (T 1) (T (-1)) n i) = Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n i := by
  letI : Algebra ℤ[T;T⁻¹] (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) := Algebra.compHom _ (ev q)
  exact Hecke.lift_σ ℤ[T;T⁻¹] (T 1) (T (-1)) n _ _ _ _ i

theorem spec_smul (q : Rˣ) (a : ℤ[T;T⁻¹]) (x : Gen ℤ n) : spec q (a • x) = ev q a • spec q x := by
  letI : Algebra ℤ[T;T⁻¹] (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) := Algebra.compHom _ (ev q)
  exact map_smul (Hecke.lift ℤ[T;T⁻¹] (T 1) (T (-1)) n
    (A := Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) _ _ _ _) a x

theorem spec_stdElt (q : Rˣ) (w : Perm (Fin (n + 1))) : spec q (stdElt n w) = stdElt n w := by
  rw [stdElt_eq_prod_word, stdElt_eq_prod_word, map_list_prod, List.map_map]
  congr 2
  funext i
  exact spec_σ q i

/-- `C_w(q)` is the image of `C_w`. -/
theorem spec_klInt (q : Rˣ) (w : Perm (Fin (n + 1))) : spec q (klInt n w) = klAt n q w := by
  rw [← (stdBasisAny (T 1 : ℤ[T;T⁻¹]) (T (-1)) n).sum_repr (klInt n w), map_sum]
  exact Finset.sum_congr rfl fun y _ => by rw [spec_smul, stdBasisAny_apply, spec_stdElt]; rfl

theorem ev_invert (q : Rˣ) (τ : R →+* R) (hτ : τ q = (q⁻¹ : Rˣ)) (a : ℤ[T;T⁻¹]) :
    ev q (invert a) = τ (ev q a) := by
  have hu : Units.map (τ : R →* R) q = q⁻¹ := Units.ext hτ
  induction a using LaurentPolynomial.induction_on' with
  | add f g hf hg => rw [map_add, map_add, hf, hg, map_add, map_add]
  | C_mul_T m a =>
    have h2 : ((q⁻¹ ^ m : Rˣ) : R) = τ ((q ^ m : Rˣ) : R) := by rw [← hu, ← map_zpow]; rfl
    rw [map_mul, invert_C, invert_T, ev, eval₂_C_mul_T, eval₂_C_mul_T, map_mul, zpow_neg, ← inv_zpow,
      h2]
    simp

/-- **`C_w(q)` is bar-invariant**, whenever `R` has an involution that exchanges `q` and `q⁻¹`. -/
theorem bar_klAt (q : Rˣ) (τ : R →+* R) (hτq : τ q = (q⁻¹ : Rˣ)) (hτqi : τ (q⁻¹ : Rˣ) = q)
    (w : Perm (Fin (n + 1))) :
    heckeBarRingHom (Units.mul_inv q) τ hτq hτqi n (klAt n q w) = klAt n q w := by
  have key : ∀ x : Gen ℤ n,
      heckeBarRingHom (Units.mul_inv q) τ hτq hτqi n (spec q x) = spec q (bar ℤ n x) := by
    intro x
    induction x using HeckeTemperleyLieb.BarAntiInvolution.hecke_induction with
    | scalar c =>
      rw [Algebra.algebraMap_eq_smul_one, spec_smul, map_one, hecke_bar_ring_hom_smul, map_one,
        bar, hecke_bar_ring_hom_smul, map_one, spec_smul, map_one]
      congr 1
      exact (ev_invert q τ hτq c).symm
    | sigma i =>
      rw [spec_σ, hecke_bar_ring_hom_sigma, bar, hecke_bar_ring_hom_sigma, Hecke.σInv, Hecke.σInv,
        map_sub, spec_σ, spec_smul, map_one, map_sub, ev_T_one, ev_T_neg_one]
    | mul x y hx hy => rw [map_mul, map_mul, hx, hy, map_mul, map_mul]
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  rw [← spec_klInt, key]
  exact congrArg _ (klInt_isKL w).bar_eq

end At

/-! ## Over `k[q, q⁻¹]` for every commutative ring `k` -/

section EveryRing

variable (k : Type*) [CommRing k] {n : ℕ}

/-- `q` as a unit of `k[q, q⁻¹]`. -/
noncomputable def qUnit : (k[T;T⁻¹])ˣ :=
  ⟨T 1, T (-1), T_mul_T_neg k, by rw [mul_comm]; exact T_mul_T_neg k⟩

/-- The value of an integer Laurent polynomial at `q ∈ k[q, q⁻¹]` is the same polynomial with
coefficients read in `k`. -/
theorem ev_qUnit (a : ℤ[T;T⁻¹]) (m : ℤ) : (ev (qUnit k) a).coeff m = (a.coeff m : k) := by
  induction a using LaurentPolynomial.induction_on' with
  | add f g hf hg =>
    have e1 : (ev (qUnit k) f + ev (qUnit k) g).coeff m =
        (ev (qUnit k) f).coeff m + (ev (qUnit k) g).coeff m :=
      Finsupp.add_apply _ _ _
    have e2 : (f + g).coeff m = f.coeff m + g.coeff m := Finsupp.add_apply _ _ _
    rw [map_add, e1, hf, hg, e2, Int.cast_add]
  | C_mul_T l a =>
    have hT : ((qUnit k) ^ l : (k[T;T⁻¹])ˣ).val = T l := by
      have : ∀ l : ℕ, (T 1 : k[T;T⁻¹]) ^ l = T l := fun l => by rw [T_pow, mul_one]
      rcases l with l | l
      · rw [Int.ofNat_eq_coe, zpow_natCast, Units.val_pow_eq_pow_val]; exact this l
      · rw [zpow_negSucc, ← inv_pow, Units.val_pow_eq_pow_val]
        change (T (-1) : k[T;T⁻¹]) ^ (l + 1) = _
        rw [T_pow]; congr 1; push_cast; rw [Int.negSucc_eq]; ring
    rw [ev, eval₂_C_mul_T, hT]
    have h1 : ((Int.castRingHom k[T;T⁻¹]) a) * T l = C (a : k) * T l := by
      rw [eq_intCast, map_intCast]
    rw [h1, ← single_eq_C_mul_T, ← single_eq_C_mul_T]
    change (Finsupp.single l (a : k)) m = ((Finsupp.single l a) m : ℤ)
    rw [Finsupp.single_apply, Finsupp.single_apply]
    split_ifs <;> simp

/-- The elements `C_w(q)` at `q ∈ k[q, q⁻¹]` are Kazhdan–Lusztig elements. -/
theorem klAt_isKL (w : Perm (Fin (n + 1))) : IsKL k n w (klAt n (qUnit k) w) where
  bar_eq := bar_klAt (qUnit k) _ (invert_T_one k) (invert_T_neg_one k) w
  diag := (repr_klAt (qUnit k) w w).trans (by rw [klPoly_self, map_one])
  mem y hy m hm := by
    have e := repr_klAt (qUnit k) y w
    refine (congrArg (fun f : k[T;T⁻¹] => f.coeff m) e).trans ?_
    change (ev (qUnit k) (klPoly y w)).coeff m = 0
    rw [ev_qUnit, klPoly_mem hy m hm, Int.cast_zero]
  tri y hy h0 := by
    by_contra h
    refine h0 ((repr_klAt (qUnit k) y w).trans ?_)
    rw [klPoly_eq_zero hy (not_lt.mp h), map_zero]

/-- **Kazhdan–Lusztig**: over every commutative ring `k`, for each `w ∈ S_{n+1}` there is exactly one
bar-invariant element `T_w + Σ_{ℓ(y) < ℓ(w)} p_y T_y` with `p_y ∈ q⁻¹ k[q⁻¹]`. -/
theorem existsUnique_kl (w : Perm (Fin (n + 1))) : ∃! c, IsKL k n w c :=
  ⟨_, klAt_isKL k w, fun _ hc => hc.unique (klAt_isKL k w)⟩

variable (n) in
/-- The Kazhdan–Lusztig basis of `H_{n+1}` over `k[q, q⁻¹]`, self-dual under the bar involution. -/
noncomputable def klBasis : QOU.Mathlib.KL.KLBasis (ULift (Perm (Fin (n + 1)))) k[T;T⁻¹]
    (Gen k n) (heckeLaurentBarInvolution k n) where
  basis := (klAtBasis n (qUnit k)).reindex Equiv.ulift.symm
  bar_invariant w := by
    have e : (klAtBasis n (qUnit k)).reindex Equiv.ulift.symm w = klAt n (qUnit k) w.down :=
      (Module.Basis.reindex_apply _ _ _).trans (klAtBasis_apply _ _)
    exact (congrArg _ e).trans ((klAt_isKL k w.down).bar_eq.trans e.symm)

end EveryRing

/-! ## The value at `q = 1` -/

section One

variable (R : Type*) [CommRing R] {n : ℕ}

/-- The multiplicity `p_{y,w}(1) = P_{y,w}(1) ∈ ℤ`. -/
noncomputable def klMult (y w : Perm (Fin (n + 1))) : ℤ := ev (1 : ℤˣ) (klPoly y w)

theorem klMult_self (w : Perm (Fin (n + 1))) : klMult w w = 1 := by
  rw [klMult, klPoly_self, map_one]

theorem klMult_eq_zero {y w : Perm (Fin (n + 1))} (h : y ≠ w) (hl : ninv w ≤ ninv y) :
    klMult y w = 0 := by
  rw [klMult, klPoly_eq_zero h hl, map_zero]

/-- `C_w` at `q = 1`: the element `Σ_y p_{y,w}(1) y` of the group algebra `R[S_{n+1}]`. -/
noncomputable def klOne (w : Perm (Fin (n + 1))) : MonoidAlgebra R (Perm (Fin (n + 1))) :=
  ∑ y, (klMult y w : R) • MonoidAlgebra.of R _ y

theorem klOne_apply (y w : Perm (Fin (n + 1))) : (klOne R w).coeff y = (klMult y w : R) := by
  have h : klOne R w = ∑ y, MonoidAlgebra.single y (klMult y w : R) :=
    Finset.sum_congr rfl fun y _ => by simp [MonoidAlgebra.of_apply]
  rw [h, MonoidAlgebra.coeff_sum]
  exact (Finsupp.finsetSum_apply _ _ _).trans (by simp [Finsupp.single_apply])

theorem ev_one (a : ℤ[T;T⁻¹]) : ev (1 : Rˣ) a = ((ev (1 : ℤˣ) a : ℤ) : R) := by
  induction a using LaurentPolynomial.induction_on' with
  | add f g hf hg => rw [map_add, hf, hg, map_add, Int.cast_add]
  | C_mul_T m a => simp [ev]

variable (n) in
/-- At `q = 1` the relation `σ_i² = (q - q⁻¹) σ_i + 1` reads `σ_i² = 1`, and `σ_i ↦ s_i` maps the Hecke
algebra to the group algebra. -/
noncomputable def toGroupAlgebra : Hecke R ((1 : Rˣ) : R) (((1 : Rˣ)⁻¹ : Rˣ) : R) n
    →ₐ[R] MonoidAlgebra R (Perm (Fin (n + 1))) :=
  MarkovTraceAtOne.toPerm n

theorem toGroupAlgebra_stdElt (w : Perm (Fin (n + 1))) :
    toGroupAlgebra R n (stdElt n w) = MonoidAlgebra.of R _ w :=
  HeckeIntertwiner.map_stdElt (toGroupAlgebra R n) (MonoidAlgebra.of R _)
    (fun i => MarkovTraceAtOne.toPerm_σ (K := R) n i) w

/-- **At `q = 1` the element `C_w` goes to `klOne w = Σ_y p_{y,w}(1) y`.** -/
theorem toGroupAlgebra_klAt (w : Perm (Fin (n + 1))) :
    toGroupAlgebra R n (klAt n 1 w) = klOne R w := by
  rw [klAt, map_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [map_smul, toGroupAlgebra_stdElt, ev_one, klMult]

/-- The map to the group algebra at `q = 1` is bijective. -/
theorem toGroupAlgebra_bijective : Function.Bijective (toGroupAlgebra R n) := by
  let b : Module.Basis (Perm (Fin (n + 1))) R (MonoidAlgebra R (Perm (Fin (n + 1)))) :=
    MonoidAlgebra.basis (Perm (Fin (n + 1))) R
  let e := (stdBasisAny ((1 : Rˣ) : R) (((1 : Rˣ)⁻¹ : Rˣ) : R) n).equiv b (Equiv.refl _)
  have h : (toGroupAlgebra R n).toLinearMap = (e : _ →ₗ[R] _) := by
    refine (stdBasisAny _ _ n).ext fun w => ?_
    refine Eq.trans ?_ ((stdBasisAny _ _ n).equiv_apply w b (Equiv.refl _)).symm
    rw [stdBasisAny_apply]
    exact (toGroupAlgebra_stdElt R w).trans (MonoidAlgebra.basis_apply R w).symm
  have h' : ⇑(toGroupAlgebra R n) = ⇑e := funext fun x => LinearMap.congr_fun h x
  rw [h']
  exact e.bijective

variable (n) in
/-- **The Kazhdan–Lusztig elements at `q = 1` form a basis of the group algebra `R[S_{n+1}]`.** -/
noncomputable def klOneBasis :
    Module.Basis (Perm (Fin (n + 1))) R (MonoidAlgebra R (Perm (Fin (n + 1)))) :=
  basisOfLeading (MonoidAlgebra.basis (Perm (Fin (n + 1))) R) ninv (klOne R)
    (fun w => by
      change (klOne R w).coeff w = 1
      rw [klOne_apply, klMult_self, Int.cast_one])
    (fun w y hy h0 => by
      change (klOne R w).coeff y ≠ 0 at h0
      by_contra h
      exact h0 (by rw [klOne_apply, klMult_eq_zero hy (not_lt.mp h), Int.cast_zero]))

theorem klOneBasis_apply (w : Perm (Fin (n + 1))) : klOneBasis R n w = klOne R w :=
  basisOfLeading_apply _ _ _ _ _ _

/-- Different permutations give different elements at `q = 1`. -/
theorem klOne_injective [Nontrivial R] : Function.Injective (klOne R (n := n)) := by
  have h := (klOneBasis R n).injective
  intro a b hab
  exact h (by rw [klOneBasis_apply, klOneBasis_apply, hab])

end One

/-- **The Kazhdan–Lusztig basis and its value at `q = 1`.** Let `k` and `R` be commutative rings, `q` a
unit of `R` and `H_{n+1}` the Hecke algebra.

1. Over `k[q, q⁻¹]` there is, for each `w`, exactly one bar-invariant
   `C_w = T_w + Σ_{ℓ(y) < ℓ(w)} p_{y,w} T_y` with `p_{y,w} ∈ q⁻¹ k[q⁻¹]`. Its coefficients are the integer
   polynomials `klPoly y w`, read in `k`.
2. The elements `Σ_y p_{y,w}(q) T_y` form a basis of `H_{n+1}(R, q)`.
3. At `q = 1` the map `σ_i ↦ s_i` is an isomorphism onto `R[S_{n+1}]`. It sends `C_w` to
   `Σ_y p_{y,w}(1) y`, and these elements form a basis of `R[S_{n+1}]`.
4. The `p_{y,w}(1)` are integers, `1` for `y = w` and `0` for `y ≠ w` with `ℓ(y) ≥ ℓ(w)`. -/
-- Ref: [leitner2026] prop:lusztig-canonical-basis-q-eq-1
-- Ref: [kazhdan-lusztig1979] Theorem 1.1
theorem kazhdanLusztig_basis (k R : Type*) [CommRing k] [CommRing R] (n : ℕ) (q : Rˣ) :
    (∀ w, (∃! c, IsKL k n w c) ∧ IsKL k n w (klAt n (qUnit k) w)) ∧
    (∃ b : Module.Basis (Perm (Fin (n + 1))) R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n),
      ∀ w, b w = ∑ y, ev q (klPoly y w) • stdElt n y) ∧
    (Function.Bijective (toGroupAlgebra R n) ∧
      (∀ w, toGroupAlgebra R n (klAt n 1 w) = ∑ y, (klMult y w : R) • MonoidAlgebra.of R _ y) ∧
      ∃ b : Module.Basis (Perm (Fin (n + 1))) R (MonoidAlgebra R (Perm (Fin (n + 1)))),
        ∀ w, b w = ∑ y, (klMult y w : R) • MonoidAlgebra.of R _ y) ∧
    (∀ w : Perm (Fin (n + 1)), klMult w w = 1) ∧
    ∀ y w : Perm (Fin (n + 1)), y ≠ w → ninv w ≤ ninv y → klMult y w = 0 :=
  ⟨fun w => ⟨existsUnique_kl k w, klAt_isKL k w⟩, ⟨klAtBasis n q, klAtBasis_apply q⟩,
    ⟨toGroupAlgebra_bijective R, toGroupAlgebra_klAt R, klOneBasis R n, klOneBasis_apply R⟩,
    klMult_self, fun _ _ => klMult_eq_zero⟩

end QOU.SchurWeyl.KazhdanLusztigSn
