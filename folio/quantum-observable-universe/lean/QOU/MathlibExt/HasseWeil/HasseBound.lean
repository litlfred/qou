import QOU.MathlibExt.HasseWeil.DegreeRecurrence
import QOU.MathlibExt.HasseWeil.PointCount
import QOU.MathlibExt.HasseWeil.QuadraticBound
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Hasse's bound for elliptic curves over finite fields

For an elliptic curve `W` over a finite field with `q` elements, `(#W(F) - q - 1) ^ 2 ≤ 4 q`
(`hasse_bound`), that is `|#W(F) - (q + 1)| ≤ 2 √q`. The statement stays in `ℤ`. It holds in every
characteristic, including `2` and `3`, for a general Weierstrass equation.

The proof is Manin's elementary one, in the function field of the curve: the degree of
`Frob - n` is a monic quadratic in `n` (`DegreeRecurrence`), its values at `0` and `1` are `q` and the
number of points (`PointCount`), and it is never negative (`QuadraticBound`). No isogeny theory and
no zeta function are used.

This is the genus-one case of `thm:hasse-weil-bound` (bean `qou-8e6n`, milestone M1).

## References

* [Yu. I. Manin, *On cubic congruences to a prime modulus*, Izv. Akad. Nauk SSSR 20 (1956)]
* [J. S. Chahal and B. Osserman, *The Riemann hypothesis for elliptic curves*, Amer. Math. Monthly
  115 (2008)]
* [J. H. Silverman, *The Arithmetic of Elliptic Curves*, V.1]
-/

set_option autoImplicit false

open Polynomial WeierstrassCurve WeierstrassCurve.Affine

namespace WeierstrassCurve.Manin

variable {F : Type*} [Field F] [Fintype F] (W : WeierstrassCurve F)

local notation "R" => W.toAffine.CoordinateRing
local notation "ι" => algebraMap F[X] W.toAffine.CoordinateRing
local notation "𝐲" => CoordinateRing.mk W.toAffine Polynomial.X

omit [Fintype F] in
/-- The defining relation in the coordinate ring. -/
theorem coord_rel : (𝐲 : R) ^ 2 + ι (C W.a₁) * ι Polynomial.X * 𝐲 + ι (C W.a₃) * 𝐲
    - (ι Polynomial.X ^ 3 + ι (C W.a₂) * ι Polynomial.X ^ 2 + ι (C W.a₄) * ι Polynomial.X
      + ι (C W.a₆)) = 0 := by
  have h : CoordinateRing.mk W.toAffine W.toAffine.polynomial = 0 := AdjoinRoot.mk_self
  have e : ∀ p : F[X], ι p = CoordinateRing.mk W.toAffine (C p) := fun p => rfl
  simp only [e, ← map_pow, ← map_mul, ← map_add, ← map_sub]
  rw [← h]
  refine congrArg (CoordinateRing.mk W.toAffine) ?_
  simp only [Affine.polynomial, map_add, map_mul, map_pow]
  ring

omit [Fintype F] in
/-- Evaluation of the coordinate ring at a solution in an `F[X]`-algebra. -/
theorem exists_eval {S : Type*} [CommRing S] (i : F[X] →+* S) (b : S)
    (h : b ^ 2 + i (C W.a₁) * i Polynomial.X * b + i (C W.a₃) * b
      - (i Polynomial.X ^ 3 + i (C W.a₂) * i Polynomial.X ^ 2 + i (C W.a₄) * i Polynomial.X
        + i (C W.a₆)) = 0) :
    ∃ e : R →+* S, (∀ p, e (ι p) = i p) ∧ e 𝐲 = b := by
  have h0 : W.toAffine.polynomial.eval₂ i b = 0 := by
    rw [← h]
    simp only [Affine.polynomial, eval₂_add, eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C,
      map_add, map_mul, map_pow]
    ring
  exact ⟨AdjoinRoot.lift i b h0, fun p => AdjoinRoot.lift_of h0, AdjoinRoot.lift_root h0⟩

local notation "q" => Fintype.card F

theorem frob_add (a b : R) : (a + b) ^ q = a ^ q + b ^ q :=
  map_add (FiniteField.frobeniusAlgHom F R) a b

theorem frob_neg (a : R) : (-a) ^ q = -a ^ q := map_neg (FiniteField.frobeniusAlgHom F R) a

theorem frob_C (a : F) : (ι (C a)) ^ q = ι (C a) := by
  rw [← map_pow, ← map_pow, FiniteField.pow_card]

/-- The numerator of `x(Frob - 1)` is a polynomial in `x`. -/
theorem exists_numer : ∃ M : F[X], ι M =
    ((𝐲 : R) ^ q + 𝐲 + ι (C W.a₁) * ι Polynomial.X + ι (C W.a₃)) ^ 2
      + ι (C W.a₁) * (ι Polynomial.X ^ q - ι Polynomial.X)
        * ((𝐲 : R) ^ q + 𝐲 + ι (C W.a₁) * ι Polynomial.X + ι (C W.a₃))
      - (ι (C W.a₂) + ι Polynomial.X ^ q + ι Polynomial.X)
        * (ι Polynomial.X ^ q - ι Polynomial.X) ^ 2 := by
  obtain ⟨p, r, hpr⟩ := CoordinateRing.exists_smul_basis_eq (W' := W.toAffine) ((𝐲 : R) ^ q)
  have hpr' : (𝐲 : R) ^ q = ι p + ι r * 𝐲 := by
    rw [← hpr, Algebra.smul_def, Algebra.smul_def, mul_one]
  -- the conjugation `y ↦ - y - a₁ x - a₃`
  obtain ⟨σ, h1, h2⟩ := exists_eval W ι (-(𝐲 : R) - ι (C W.a₁) * ι Polynomial.X - ι (C W.a₃))
    (by linear_combination coord_rel W)
  have hσ : (-(𝐲 : R) - ι (C W.a₁) * ι Polynomial.X - ι (C W.a₃)) ^ q
      = ι p + ι r * (-(𝐲 : R) - ι (C W.a₁) * ι Polynomial.X - ι (C W.a₃)) := by
    have := congrArg σ hpr'
    rwa [map_pow, map_add, map_mul, h1, h1, h2] at this
  rw [sub_eq_add_neg, sub_eq_add_neg, frob_add, frob_add, frob_neg, frob_neg, frob_neg, mul_pow,
    frob_C, frob_C] at hσ
  -- norm of `s = y ^ q + y + a₁ x + a₃`
  have hN := CoordinateRing.coe_norm_smul_basis (W' := W.toAffine)
    (p + C W.a₁ * Polynomial.X + C W.a₃) (r + 1)
  have hN' : ι (Algebra.norm F[X] ((p + C W.a₁ * Polynomial.X + C W.a₃) • (1 : R)
      + (r + 1) • 𝐲)) = (ι p + ι (C W.a₁) * ι Polynomial.X + ι (C W.a₃) + (ι r + 1) * 𝐲)
        * (ι p + ι (C W.a₁) * ι Polynomial.X + ι (C W.a₃)
          + (ι r + 1) * (-(𝐲 : R) - ι (C W.a₁) * ι Polynomial.X - ι (C W.a₃))) := by
    refine Eq.trans hN ?_
    have e : ∀ p : F[X], CoordinateRing.mk W.toAffine (C p) = ι p := fun p => rfl
    simp only [map_mul, map_add, map_sub, map_neg, map_one, e]
    ring
  refine ⟨-(Algebra.norm F[X] ((p + C W.a₁ * Polynomial.X + C W.a₃) • (1 : R) + (r + 1) • 𝐲))
    - (C W.a₂ + Polynomial.X ^ q + Polynomial.X) * (Polynomial.X ^ q - Polynomial.X) ^ 2, ?_⟩
  rw [map_sub, map_neg, hN']
  simp only [map_mul, map_add, map_sub, map_pow]
  rw [hpr'] at hσ ⊢
  linear_combination (ι p + ι (C W.a₁) * ι Polynomial.X + ι (C W.a₃) + (ι r + 1) * 𝐲) * hσ

variable [W.IsElliptic]

omit [Fintype F] in
theorem disc_ne_zero : W.Δ ≠ 0 := W.isUnit_Δ.ne_zero

/-- Number of affine points above `a`. -/
noncomputable def fibre (a : F) : ℕ := Nat.card {b : F // W.toAffine.Equation a b}

theorem card_point : Nat.card W.toAffine.Point = 1 + ∑ a, fibre W a := by
  let e : W.toAffine.Point ≃ Option (Σ a : F, {b : F // W.toAffine.Equation a b}) :=
    { toFun := fun P => match P with
        | .zero => none
        | .some (x := x) (y := y) h => some ⟨x, y, h.1⟩
      invFun := fun o => match o with
        | none => .zero
        | some ⟨_, _, h⟩ => .some _ _ (equation_iff_nonsingular.1 h)
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | ⟨_, _, _⟩) <;> rfl }
  rw [Nat.card_congr e, Finite.card_option, Nat.card_sigma, add_comm]
  rfl

omit [W.IsElliptic] in
/-- The trichotomy for the fibre above `a`, read off the value of the numerator at `a`. -/
theorem fibre_cases [DecidableEq F] (M : F[X]) (hM : ι M =
    ((𝐲 : R) ^ q + 𝐲 + ι (C W.a₁) * ι Polynomial.X + ι (C W.a₃)) ^ 2
      + ι (C W.a₁) * (ι Polynomial.X ^ q - ι Polynomial.X)
        * ((𝐲 : R) ^ q + 𝐲 + ι (C W.a₁) * ι Polynomial.X + ι (C W.a₃))
      - (ι (C W.a₂) + ι Polynomial.X ^ q + ι Polynomial.X)
        * (ι Polynomial.X ^ q - ι Polynomial.X) ^ 2) (a : F) :
    (4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ = 0 ∧ fibre W a = 1) ∨
      (4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ ≠ 0 ∧ fibre W a = 2 ∧ M.eval a ≠ 0) ∨
      (4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ ≠ 0 ∧ fibre W a = 0 ∧ M.eval a = 0) := by
  let K := AlgebraicClosure F
  let j : F →+* K := algebraMap F K
  have hj : Function.Injective j := j.injective
  -- a root of the fibre polynomial over the algebraic closure
  obtain ⟨b, hb⟩ : ∃ b : K, b ^ 2 + j W.a₁ * j a * b + j W.a₃ * b
      - (j a ^ 3 + j W.a₂ * j a ^ 2 + j W.a₄ * j a + j W.a₆) = 0 := by
    have hd : (Cubic.toPoly ⟨0, 1, j W.a₁ * j a + j W.a₃,
        -(j a ^ 3 + j W.a₂ * j a ^ 2 + j W.a₄ * j a + j W.a₆)⟩).degree ≠ 0 := by
      rw [Cubic.degree_of_b_ne_zero rfl one_ne_zero]; decide
    obtain ⟨b, hb⟩ := IsAlgClosed.exists_root _ hd
    refine ⟨b, ?_⟩
    simp only [Cubic.toPoly, IsRoot, eval_add, eval_mul, eval_C, eval_pow, eval_X] at hb
    linear_combination hb
  let b' : K := -b - j W.a₁ * j a - j W.a₃
  have hpow : ∀ c : F, j c ^ q = j c := fun c => by rw [← map_pow, FiniteField.pow_card]
  have fr_add : ∀ u v : K, (u + v) ^ q = u ^ q + v ^ q :=
    fun u v => map_add (FiniteField.frobeniusAlgHom F K) u v
  have fr_neg : ∀ u : K, (-u) ^ q = - u ^ q := fun u => map_neg (FiniteField.frobeniusAlgHom F K) u
  have hfac : ∀ c : K, c ^ 2 + j W.a₁ * j a * c + j W.a₃ * c
      - (j a ^ 3 + j W.a₂ * j a ^ 2 + j W.a₄ * j a + j W.a₆) = (c - b) * (c - b') := fun c => by
    simp only [b']; linear_combination hb
  have hroot : ∀ c : F, W.toAffine.Equation a c ↔ (j c = b ∨ j c = b') := by
    intro c
    rw [equation_iff', ← sub_eq_zero (a := j c) (b := b), ← sub_eq_zero (a := j c) (b := b'),
      ← mul_eq_zero, ← hfac, ← map_eq_zero_iff j hj]
    simp only [map_add, map_sub, map_mul, map_pow]
  have hdisc : (b - b') ^ 2 = j (4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆) := by
    simp only [b', WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆, map_add, map_mul,
      map_pow, map_ofNat]
    linear_combination 4 * hb
  have hev : j (M.eval a) = (b ^ q - b') ^ 2 := by
    obtain ⟨e, e1, e2⟩ := exists_eval W (eval₂RingHom j (j a)) b (by simpa using hb)
    have := congrArg e hM
    simp only [map_add, map_sub, map_mul, map_pow, e1, e2, coe_eval₂RingHom, eval₂_X, eval₂_C,
      hpow] at this
    rw [eval₂_at_apply] at this
    rw [this]; simp only [b']; ring
  have hbq : b ^ q = b ∨ b ^ q = b' := by
    have h := congrArg (fun z => z ^ q) hb
    simp only [sub_eq_add_neg, fr_add, fr_neg, mul_pow, hpow, zero_pow Fintype.card_ne_zero] at h
    have h2 := hfac (b ^ q)
    have h3 : ∀ (u : K) (n : ℕ), (u ^ n) ^ q = (u ^ q) ^ n := fun u n => by
      rw [← pow_mul, ← pow_mul, mul_comm]
    simp only [h3, hpow] at h
    have : (b ^ q - b) * (b ^ q - b') = 0 := by rw [← h2]; linear_combination h
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl (sub_eq_zero.1 h)
    · exact Or.inr (sub_eq_zero.1 h)
  have hrange : ∀ z : K, z ^ q = z → ∃ c : F, j c = z := by
    intro z hz
    have hs := FiniteField.X_pow_card_sub_X_ne_zero K (Fintype.one_lt_card (α := F))
    let S : Multiset K := (Finset.univ : Finset F).val.map j
    have hnd : S.Nodup := Multiset.Nodup.map hj Finset.univ.nodup
    have hsub : S ≤ (Polynomial.X ^ q - Polynomial.X : K[X]).roots := by
      refine (Multiset.le_iff_subset hnd).2 fun w hw => ?_
      obtain ⟨c, -, rfl⟩ := Multiset.mem_map.1 hw
      rw [mem_roots hs]
      simp [hpow]
    have hcard : (Polynomial.X ^ q - Polynomial.X : K[X]).roots.card ≤ S.card := by
      rw [Multiset.card_map, Finset.card_val, Finset.card_univ]
      exact (card_roots' _).trans
        (FiniteField.X_pow_card_sub_X_natDegree_eq K (Fintype.one_lt_card (α := F))).le
    have heq := Multiset.eq_of_le_of_card_le hsub hcard
    have : z ∈ S := by
      rw [heq, mem_roots hs]
      simp [hz]
    obtain ⟨c, -, h⟩ := Multiset.mem_map.1 this
    exact ⟨c, h⟩
  by_cases h0 : 4 * a ^ 3 + W.b₂ * a ^ 2 + 2 * W.b₄ * a + W.b₆ = 0
  · left
    refine ⟨h0, ?_⟩
    rw [h0, map_zero] at hdisc
    have hbb : b = b' := sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 hdisc)
    rw [← hbb, or_self] at hbq
    obtain ⟨c, hc⟩ := hrange b hbq
    rw [fibre, Nat.card_eq_one_iff_unique]
    refine ⟨⟨?_⟩, ⟨⟨c, (hroot c).2 (Or.inl hc)⟩⟩⟩
    rintro ⟨u, hu⟩ ⟨v, hv⟩
    rw [hroot, ← hbb, or_self] at hu hv
    exact Subtype.ext (hj (hu.trans hv.symm))
  · right
    have hbb : b ≠ b' := by
      rintro h; rw [h, sub_self, zero_pow two_ne_zero, eq_comm, map_eq_zero_iff j hj] at hdisc
      exact h0 hdisc
    rcases hbq with h | h
    · left
      refine ⟨h0, ?_, ?_⟩
      · obtain ⟨c, hc⟩ := hrange b h
        have hc' : j (-c - W.a₁ * a - W.a₃) = b' := by
          simp only [b', ← hc, map_sub, map_neg, map_mul]
        rw [fibre, Nat.card_eq_two_iff]
        refine ⟨⟨c, (hroot _).2 (Or.inl hc)⟩, ⟨_, (hroot _).2 (Or.inr hc')⟩, ?_, ?_⟩
        · intro h
          apply hbb
          rw [← hc, ← hc']; exact congrArg j (Subtype.ext_iff.1 h)
        · ext ⟨u, hu⟩
          simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_univ, iff_true,
            Subtype.mk.injEq]
          rcases (hroot u).1 hu with h | h
          · exact Or.inl (hj (h.trans hc.symm))
          · exact Or.inr (hj (h.trans hc'.symm))
      · intro hM0
        rw [hM0, map_zero, h, eq_comm] at hev
        exact hbb (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 hev))
    · right
      refine ⟨h0, ?_, ?_⟩
      · rw [fibre, Nat.card_eq_zero]
        left
        refine ⟨?_⟩
        rintro ⟨c, hc⟩
        rcases (hroot c).1 hc with h1 | h1
        · rw [← h1, hpow, h1] at h; exact hbb h
        · have h2 : b = j (-c - W.a₁ * a - W.a₃) := by
            simp only [map_sub, map_neg, map_mul, h1, b']; ring
          rw [h2, hpow, ← h2] at h; exact hbb h
      · rw [h, sub_self, zero_pow two_ne_zero, map_eq_zero_iff j hj] at hev
        exact hev

/-- Hasse's bound, given an embedding of the coordinate ring into a field. -/
theorem hasse_bound_aux [DecidableEq F] {L : Type*} [Field L] [DecidableEq L] (κ : R →+* L) (φ : F[X] →+* L)
    (he : ∀ p, φ p = κ (ι p)) (hφ : Function.Injective φ) :
    ((Nat.card W.toAffine.Point : ℤ) - q - 1) ^ 2 ≤ 4 * q := by
  have hW := disc_ne_zero W
  obtain ⟨M, hM⟩ := exists_numer W
  let V : Affine L := (W.map (φ.comp C)).toAffine
  have ea1 : V.a₁ = κ (ι (C W.a₁)) := he _
  have ea2 : V.a₂ = κ (ι (C W.a₂)) := he _
  have ea3 : V.a₃ = κ (ι (C W.a₃)) := he _
  have ea4 : V.a₄ = κ (ι (C W.a₄)) := he _
  have ea6 : V.a₆ = κ (ι (C W.a₆)) := he _
  have hVΔ : V.Δ ≠ 0 := by
    change (W.map (φ.comp C)).Δ ≠ 0
    rw [WeierstrassCurve.map_Δ, RingHom.comp_apply]
    exact (map_ne_zero_iff φ hφ).2 (C_ne_zero.2 hW)
  have hE : V.Equation (φ Polynomial.X) (κ 𝐲) := by
    rw [equation_iff', ea1, ea2, ea3, ea4, ea6, he]
    have := congrArg κ (coord_rel W)
    simp only [map_add, map_sub, map_mul, map_pow, map_zero] at this
    exact this
  have hQ : V.Nonsingular (φ Polynomial.X) (κ 𝐲) :=
    (equation_iff_nonsingular_of_Δ_ne_zero hVΔ).1 hE
  have hE0 : V.Equation (φ (Polynomial.X ^ q)) (κ 𝐲 ^ q) := by
    rw [equation_iff', ea1, ea2, ea3, ea4, ea6, he]
    have h := congrArg (fun z => z ^ q) (coord_rel W)
    have h3 : ∀ (u : R) (n : ℕ), (u ^ n) ^ q = (u ^ q) ^ n := fun u n => by
      rw [← pow_mul, ← pow_mul, mul_comm]
    simp only [sub_eq_add_neg, frob_add, frob_neg, mul_pow, frob_C, h3,
      zero_pow Fintype.card_ne_zero] at h
    have h := congrArg κ h
    simp only [map_add, map_neg, map_mul, map_pow, map_zero] at h ⊢
    linear_combination h
  have hP : V.Nonsingular (φ (Polynomial.X ^ q)) (κ 𝐲 ^ q) :=
    (equation_iff_nonsingular_of_Δ_ne_zero hVΔ).1 hE0
  have hq := Fintype.one_lt_card (α := F)
  have hDne : (Polynomial.X ^ q - Polynomial.X : F[X]) ≠ 0 :=
    FiniteField.X_pow_card_sub_X_ne_zero F hq
  have hx : φ (Polynomial.X ^ q) ≠ φ Polynomial.X := fun h => hDne (sub_eq_zero.2 (hφ h))
  -- the numerator of `x(P₀ - Q)`
  have hMφ : (κ 𝐲 ^ q - V.negY (φ Polynomial.X) (κ 𝐲)) ^ 2
      + V.a₁ * (φ (Polynomial.X ^ q) - φ Polynomial.X)
        * (κ 𝐲 ^ q - V.negY (φ Polynomial.X) (κ 𝐲))
      - (V.a₂ + φ (Polynomial.X ^ q) + φ Polynomial.X)
        * (φ (Polynomial.X ^ q) - φ Polynomial.X) ^ 2 = φ M := by
    have h := congrArg κ hM
    simp only [map_add, map_sub, map_mul, map_pow] at h
    rw [he M, h, negY, map_pow, ea1, ea2, ea3, he Polynomial.X]
    ring
  have hB : psi V (φ (Polynomial.X ^ q)) (φ Polynomial.X)
      = φ (formB W (Polynomial.X ^ q) 1) := by
    simp only [psi, V, map_b₂, map_b₄, map_b₆, RingHom.comp_apply, formB, map_mul, map_add,
      map_pow, map_ofNat, map_one]
    ring
  have hC : phi V (φ (Polynomial.X ^ q)) (φ Polynomial.X)
      = φ (formC W (Polynomial.X ^ q) 1) := by
    simp only [phi, V, map_b₄, map_b₆, map_b₈, RingHom.comp_apply, formC, map_mul, map_add,
      map_sub, map_pow, map_one]
    ring
  have hadd := numer_add V hE0 hE
  have hmul := numer_mul V hE0 hE
  rw [hMφ, hB] at hadd
  rw [hMφ, hC] at hmul
  have hcount := count_reduce W hW M (formB W (Polynomial.X ^ q) 1 - M) (fibre W) (by ring)
    (hφ (by
      rw [map_mul, map_mul, map_sub, map_pow, map_sub, ← hadd, ← hmul]; ring))
    (fibre_cases W M hM)
  rw [← card_point] at hcount
  obtain ⟨X₁, Z₁, hc₁, he₁, hd₁⟩ := hcount
  have hZ₁ : φ Z₁ ≠ 0 := by
    intro h
    have h := (map_eq_zero_iff φ hφ).1 h
    rw [h, mul_zero, zero_eq_mul] at he₁
    rcases he₁ with h' | h'
    · rw [h, h'] at hc₁; exact not_isCoprime_zero_zero hc₁
    · exact pow_ne_zero 2 hDne h'
  have hDφ : (φ (Polynomial.X ^ q) - φ Polynomial.X) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.2 hx)
  have hR₁ : Rep W φ (Point.some _ _ hP - Point.some _ _ hQ) X₁ Z₁ := by
    refine ⟨hc₁, ?_⟩
    rw [sub_eq_add_neg, Point.neg_some, Point.add_of_X_ne hx]
    change φ X₁ = _ * φ Z₁
    have h1 := addX_mul (V := V) (y₁ := κ 𝐲 ^ q) (y₂ := V.negY (φ Polynomial.X) (κ 𝐲)) hx
    rw [hMφ] at h1
    apply mul_right_cancel₀ hDφ
    have h2 := congrArg φ he₁
    rw [map_mul, map_mul, map_pow φ _ 2, map_sub] at h2
    rw [mul_right_comm, h1, h2]
  have hR₀ : Rep W φ (Point.some _ _ hP) (Polynomial.X ^ q) 1 :=
    ⟨isCoprime_one_right, by simp [XRel]⟩
  have hd₀ : IsDeg (Polynomial.X ^ q : F[X]) 1 q :=
    ⟨natDegree_X_pow_le _, by simp, Or.inl (by simp)⟩
  obtain ⟨d, h1, h2⟩ := exists_degree hW hφ hQ (Point.some _ _ hP) ⟨_, _, hR₀⟩ ⟨_, _, hR₁⟩
  have e0 : d 0 = q := by
    obtain ⟨X, Z, a, b⟩ := h1 0
    rw [zero_smul, sub_zero] at a
    have := a.2.cross hR₀.2
    rw [← map_mul, ← map_mul] at this
    exact isDeg_unique a.1 hR₀.1 (hφ this) b hd₀
  have e1 : d 1 = Nat.card W.toAffine.Point := by
    obtain ⟨X, Z, a, b⟩ := h1 1
    rw [one_smul] at a
    have := a.2.cross hR₁.2
    rw [← map_mul, ← map_mul] at this
    exact isDeg_unique a.1 hR₁.1 (hφ this) b hd₁
  have hquad := quadratic_of_recurrence (fun n => (d n : ℤ)) (fun n => by
    have := h2 n; beta_reduce; exact_mod_cast this)
  simp only [e0, e1] at hquad
  refine trace_bound (FiniteField.isPrimePow_card F) ?_ ?_ fun n => ?_
  · rw [card_point]; omega
  · have : ∑ a, fibre W a ≤ ∑ _a : F, 2 := Finset.sum_le_sum fun a _ => by
      rcases fibre_cases W M hM a with h | h | h <;> omega
    rw [Finset.sum_const, Finset.card_univ, smul_eq_mul] at this
    rw [card_point]; omega
  · rw [← hquad n]; positivity

/-- **Hasse's bound** for an elliptic curve over a finite field with `q` elements:
`|#E(F_q) - q - 1| ≤ 2 √q`, stated without square roots.

The two `DecidableEq` hypotheses are used only to compute in the group of points over the
function field; the statement does not depend on them. -/
theorem hasse_bound [DecidableEq F] [DecidableEq W.toAffine.FunctionField] : ((Nat.card W.toAffine.Point : ℤ) - q - 1) ^ 2 ≤ 4 * q := by
  have hκ := IsFractionRing.injective R W.toAffine.FunctionField
  have hι : Function.Injective ι := by
    rw [injective_iff_map_eq_zero]
    intro p hp
    suffices h0 : p • (1 : R) + (0 : F[X]) • 𝐲 = 0 by
      exact (CoordinateRing.smul_basis_eq_zero h0).1
    rw [zero_smul, add_zero, Algebra.smul_def, mul_one]; exact hp
  exact hasse_bound_aux W (algebraMap R W.toAffine.FunctionField)
    ((algebraMap R W.toAffine.FunctionField).comp ι) (fun _ => rfl) (hκ.comp hι)

end WeierstrassCurve.Manin
