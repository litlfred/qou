/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.DiagramConway
import BraidKnotOctonion.Topology.PL.Seifert.GeneralSurface
import BraidKnotOctonion.Topology.PL.Seifert.ColourSystem
import BraidKnotOctonion.Topology.PL.Seifert.SurfaceDiagram

set_option autoImplicit false

/-!
# The degree of the Conway polynomial is a lower bound for the genus

**Every connected Seifert surface `S` of a link satisfies `deg ∇ ≤ 1 - χ(S)`** (`SeifertSurface.exists_conway`), where `∇` is the Conway
polynomial. For a knot, `1 - χ(S)` is twice the genus of `S`.

The proof: the surface in general position over the plane gives a diagram with at most `1 - χ(S)` independent colourings. Their number is
at least half the span of the determinant of the colouring equations, and this determinant is a power of `q` times `∇(q - q⁻¹)`.

-- Ref: [seifert1935] H. Seifert, Über das Geschlecht von Knoten, Math. Ann. 110 (1935) 571–592.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open LaurentPolynomial GeomBraid

section Degree

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

/-- The two extreme coefficients of `P(q - q⁻¹)`. -/
lemma coeff_eval_sub (P : Polynomial ℤ) (hP : P ≠ 0) :
    (P.eval₂ (Int.castRingHom K[T;T⁻¹]) (T 1 - T (-1))).coeff P.natDegree ≠ 0 ∧
      (P.eval₂ (Int.castRingHom K[T;T⁻¹]) (T 1 - T (-1))).coeff (-P.natDegree) ≠ 0 := by
  -- the powers of `q - q⁻¹`
  have mulT : ∀ (f : K[T;T⁻¹]) (m i : ℤ), (f * T m : K[T;T⁻¹]).coeff i = f.coeff (i - m) := fun f m i => by
    have := AddMonoidAlgebra.coeff_mul_single_apply f 1 m i
    rw [mul_one] at this; exact this
  have pw : ∀ n : ℕ, (∀ i : ℤ, (n : ℤ) < |i| → ((T 1 - T (-1) : K[T;T⁻¹]) ^ n).coeff i = 0) ∧ ((T 1 - T (-1) : K[T;T⁻¹]) ^ n).coeff n = 1 ∧
      ((T 1 - T (-1) : K[T;T⁻¹]) ^ n).coeff (-n) = (-1) ^ n := by
    intro n
    induction n with
    | zero =>
      have h : ∀ i : ℤ, ((T 1 - T (-1) : K[T;T⁻¹]) ^ 0).coeff i = if 0 = i then 1 else 0 := fun i => by
        rw [pow_zero, ← T_zero]; exact T_apply i 0
      refine ⟨fun i hi => ?_, ?_, ?_⟩
      · rw [h, if_neg]; rintro rfl; simp at hi
      · rw [h]; simp
      · rw [h]; simp
    | succ n ih =>
      obtain ⟨h1, h2, h3⟩ := ih
      have h : ∀ i : ℤ, ((T 1 - T (-1) : K[T;T⁻¹]) ^ (n + 1)).coeff i =
          ((T 1 - T (-1) : K[T;T⁻¹]) ^ n).coeff (i - 1) - ((T 1 - T (-1) : K[T;T⁻¹]) ^ n).coeff (i + 1) := fun i => by
        rw [pow_succ, mul_sub]
        refine (Finsupp.sub_apply _ _ _).trans ((congrArg₂ (· - ·) (mulT _ 1 i) (mulT _ (-1) i)).trans ?_)
        rw [sub_neg_eq_add]
      push_cast
      refine ⟨fun i hi => ?_, ?_, ?_⟩
      · rw [h, h1, h1, sub_zero]
        · rcases lt_abs.1 hi with hi | hi
          · exact lt_abs.2 (Or.inl (by omega))
          · exact lt_abs.2 (Or.inr (by omega))
        · rcases lt_abs.1 hi with hi | hi
          · exact lt_abs.2 (Or.inl (by omega))
          · exact lt_abs.2 (Or.inr (by omega))
      · rw [h, add_sub_cancel_right, h2, h1, sub_zero]
        exact lt_abs.2 (Or.inl (by omega))
      · rw [h, h1, show -((n : ℤ) + 1) + 1 = -n by ring, h3, pow_succ]
        · ring
        · exact lt_abs.2 (Or.inr (by omega))
  have ev : ∀ j : ℤ, P.natDegree ≤ |j| → (P.eval₂ (Int.castRingHom K[T;T⁻¹]) (T 1 - T (-1))).coeff j =
      (P.leadingCoeff : K) * ((T 1 - T (-1) : K[T;T⁻¹]) ^ P.natDegree).coeff j := by
    intro j hj
    have cm : ∀ (c : ℤ) (f : K[T;T⁻¹]), (Int.castRingHom K[T;T⁻¹] c * f).coeff j = (c : K) * f.coeff j := fun c f => by
      have e : (Int.castRingHom K[T;T⁻¹] c * f) = c • f := (zsmul_eq_mul f c).symm
      rw [e]
      exact (Finsupp.smul_apply c f.coeff j).trans (zsmul_eq_mul _ _)
    rw [Polynomial.eval₂_eq_sum_range, AddMonoidAlgebra.coeff_sum]
    refine (Finsupp.finset_sum_apply _ _ _).trans ?_
    rw [Finset.sum_eq_single P.natDegree]
    · exact cm _ _
    · intro i hi hne
      refine (cm _ _).trans ?_
      have : i < P.natDegree := lt_of_le_of_ne (Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)) hne
      rw [(pw i).1 j (by omega), mul_zero]
    · exact fun h => absurd (Finset.self_mem_range_succ _) h
  have hl : (P.leadingCoeff : K) ≠ 0 := Int.cast_ne_zero.2 (Polynomial.leadingCoeff_ne_zero.2 hP)
  constructor
  · rw [ev _ (le_abs_self _), (pw _).2.1, mul_one]; exact hl
  · rw [ev _ (by rw [abs_neg]; exact le_abs_self _), (pw _).2.2]
    exact mul_ne_zero hl (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero))

/-- Multiplication by a power of `q` moves the coefficients. -/
lemma T_mul_apply_add {R : Type*} [CommRing R] (f : R[T;T⁻¹]) (m j : ℤ) : (T m * f : R[T;T⁻¹]).coeff (j + m) = f.coeff j := by
  have h := AddMonoidAlgebra.coeff_mul_single_apply f 1 m (j + m)
  rw [mul_one, show j + m + -m = j by ring] at h
  rw [T_mul]; exact h

end Degree

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface L}

/-- **The degree of the Conway polynomial is at most `1 - χ(S)`**, for every connected Seifert surface `S` of a link. The polynomial `P`
gives the value of every function with the Conway skein relation, over every commutative ring. -/
theorem exists_conway.{u} (hc : S.Connected) (hL : L.dedges.Nonempty) :
    ∃ P : Polynomial ℤ, HasConway.{0} ⟦L⟧ P ∧ HasConway.{u} ⟦L⟧ P ∧ ∀ i, P.coeff i ≠ 0 → (i : ℤ) ≤ 1 - S.euler := by
  obtain ⟨L', S', e, hS, hc', hL', hχ⟩ := exists_generic S hc hL
  obtain ⟨M, _, _, D, ε, e', -, hf, hl, ⟨v₀, hv⟩, ⟨n, hn⟩, hd⟩ := hS.exists_diagram hc' hL'
  haveI : Nonempty M.Vtx := ⟨v₀⟩
  have hLM : (⟦L⟧ : LinkClass) = ⟦M⟧ := (Quotient.sound e).trans (Quotient.sound e')
  obtain ⟨P, h0, hu⟩ := exists_hasConway.{u} hf hl
  rw [hLM, ← hχ]
  refine ⟨P, h0, hu, fun i hi => ?_⟩
  have hP : P ≠ 0 := fun h => hi (by rw [h, Polynomial.coeff_zero])
  obtain ⟨m, hm⟩ := colourDet_eq_eval (R := ℚ) hv hf hl h0
  obtain ⟨c1, c2⟩ := coeff_eval_sub (K := ℚ) P hP
  rw [← T_mul_apply_add _ m, ← hm] at c1 c2
  have h1 := Shadow.sub_le_two_mul_finrank (K := ℚ) hn c2 c1
  haveI := Shadow.finite_col (K := ℚ) hn (ε := ε) (v₀ := v₀) fun h => c1 (by rw [h]; rfl)
  have h2 := hd ℚ v₀
  have h3 := Polynomial.le_natDegree_of_ne_zero hi
  omega

/-- **The bound for one function** with the Conway skein relation over a commutative ring: its value on the link is a polynomial in
`s - s⁻¹` of degree at most `1 - χ(S)`. -/
theorem conway_bound (hc : S.Connected) (hL : L.dedges.Nonempty) {R : Type*} [CommRing R] {s : Rˣ} {F : QOU.LinkCarrier.BraidClosure → R}
    (hF : QOU.LinkCarrier.IsConway s F) : ∃ P : Polynomial ℤ, (∀ i, P.coeff i ≠ 0 → (i : ℤ) ≤ 1 - S.euler) ∧
      classF F ⟦L⟧ = P.eval₂ (Int.castRingHom R) ((s : R) - ((s⁻¹ : Rˣ) : R)) := by
  obtain ⟨P, -, h, hd⟩ := exists_conway hc hL
  exact ⟨P, hd, h R s F hF⟩

end SeifertSurface

end QOU.MathlibExt.PL
