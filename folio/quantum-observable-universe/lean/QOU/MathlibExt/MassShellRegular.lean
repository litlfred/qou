/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.MvPolynomial.MonomialOrder
import Mathlib.Data.Finsupp.MonomialOrder
import QOU.MathlibExt.SpinorHelicity
import QOU.MathlibExt.TotalMomentum

/-!
# The mass-shell quadrics form a regular sequence

The quadric `P² = P₀P₃ − P₁P₂` has leading term `P₀P₃` with coefficient `1` in the
lexicographic order, so it is a nonzerodivisor in `S[P₀, …, P₃]` for every commutative ring `S`
(`transSq_mul_eq_zero`).  Hence it is a nonzerodivisor modulo every extended ideal `J·R[P]`
(`mem_map_C_of_mul_transSq_mem`).  Splitting the variables by particle, `P_k²` is a
nonzerodivisor modulo any ideal generated without particle `k` (`mem_span_of_mul_pSq_mem`), so
the `n` quadrics form a regular sequence (`isRegularSeq_pSqSeq`): the equations of motion of
`n` massless scalars cost exactly one factor `1 − t²` each.  Together with
`TotalMomentumRegular` (proved for `n ≥ 3` in `TotalMomentumProof.lean`), this gives the full
on-shell count with integration by parts (`codim_onShell_ibp`).

Tier A (`MathlibExt`) staging file; no `QOU.*` physics import and no physical input.
-/

set_option autoImplicit false

namespace ConformalEOM

open MvPolynomial

section AnyRing

variable {S : Type*} [CommRing S]

/-- `P²` is a nonzerodivisor over any commutative ring. -/
theorem transSq_mul_eq_zero {h : MvPolynomial (Fin 4) S} (hh : h * transSq = 0) : h = 0 := by
  rcases subsingleton_or_nontrivial S with hS | hS
  · exact Subsingleton.elim _ _
  by_contra hne
  let m : MonomialOrder (Fin 4) := MonomialOrder.lex
  have e03 : (X 0 * X 3 : MvPolynomial (Fin 4) S) =
      monomial (Finsupp.single 0 1 + Finsupp.single 3 1) 1 := by
    simp [X, monomial_mul]
  have e12 : (X 1 * X 2 : MvPolynomial (Fin 4) S) =
      monomial (Finsupp.single 1 1 + Finsupp.single 2 1) 1 := by
    simp [X, monomial_mul]
  have hd03 : m.toSyn (Finsupp.single 0 1 + Finsupp.single 3 1) ≤
      m.toSyn (m.degree (X 0 * X 3 : MvPolynomial (Fin 4) S)) :=
    m.le_degree (by rw [e03, mem_support_iff, coeff_monomial, if_pos rfl]; exact one_ne_zero)
  have hlt : m.toSyn (m.degree (X 1 * X 2 : MvPolynomial (Fin 4) S)) <
      m.toSyn (m.degree (X 0 * X 3 : MvPolynomial (Fin 4) S)) := by
    refine lt_of_le_of_lt (e12 ▸ m.degree_monomial_le 1) (lt_of_lt_of_le ?_ hd03)
    exact MonomialOrder.lex_lt_iff.2
      ⟨0, fun j hj => absurd hj (Fin.not_lt_zero j), by simp [ofLex_toLex]⟩
  have hlc : m.leadingCoeff (transSq : MvPolynomial (Fin 4) S) = 1 := by
    rw [transSq, m.leadingCoeff_sub_of_lt hlt, e03, m.leadingCoeff_monomial]
  have := m.leadingCoeff_mul_of_isRegular_right (f := h) (hlc ▸ isRegular_one)
  rw [hh, hlc, mul_one, m.leadingCoeff_zero] at this
  exact (m.leadingCoeff_ne_zero_iff.2 hne) this.symm

/-- `P²` is a nonzerodivisor modulo every extended ideal. -/
theorem mem_map_C_of_mul_transSq_mem (J : Ideal S) {h : MvPolynomial (Fin 4) S}
    (hh : h * transSq ∈ Ideal.map (C : S →+* MvPolynomial (Fin 4) S) J) :
    h ∈ Ideal.map (C : S →+* MvPolynomial (Fin 4) S) J := by
  have hk : RingHom.ker (map (Ideal.Quotient.mk J) : MvPolynomial (Fin 4) S →+* _) =
      Ideal.map C J := by
    rw [MvPolynomial.ker_map, Ideal.mk_ker]
  rw [← hk, RingHom.mem_ker] at hh ⊢
  rw [map_mul, map_transSq] at hh
  exact transSq_mul_eq_zero hh

end AnyRing

section Particles

variable {K : Type*} [CommRing K] {n : ℕ}

/-- Split the momentum variables into those of particle `k` and the rest. -/
def splitIdx (k : Fin n) : Fin n × Fin 4 ≃ Fin 4 ⊕ {p : Fin n × Fin 4 // p.1 ≠ k} where
  toFun p := if h : p.1 = k then Sum.inl p.2 else Sum.inr ⟨p, h⟩
  invFun := Sum.elim (fun μ => (k, μ)) Subtype.val
  left_inv p := by
    by_cases h : p.1 = k
    · simp only [h, dite_true, Sum.elim_inl]; exact Prod.ext h.symm rfl
    · simp [h]
  right_inv := by
    rintro (μ | ⟨p, hp⟩)
    · simp
    · simp [hp]

/-- The polynomial ring in all momenta, as polynomials in particle `k`'s momenta over the
polynomial ring in the others. -/
noncomputable def splitEquiv (k : Fin n) :
    MvPolynomial (Fin n × Fin 4) K ≃ₐ[K]
      MvPolynomial (Fin 4) (MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ k} K) :=
  (renameEquiv K (splitIdx k)).trans (sumAlgEquiv K (Fin 4) _)

theorem splitEquiv_X_self (k : Fin n) (μ : Fin 4) :
    splitEquiv (K := K) k (X (k, μ)) = X μ := by
  simp [splitEquiv, splitIdx, sumToIter_Xl]

theorem splitEquiv_rename (k : Fin n) (g : MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ k} K) :
    splitEquiv k (rename Subtype.val g) = C g := by
  have : (splitEquiv (K := K) k).toAlgHom.comp (rename Subtype.val) =
      IsScalarTower.toAlgHom K (MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ k} K)
        (MvPolynomial (Fin 4) (MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ k} K)) := by
    ext ⟨p, hp⟩
    simp [splitEquiv, splitIdx, hp, sumToIter_Xr]
  exact DFunLike.congr_fun this g

theorem splitEquiv_pSq (k : Fin n) : splitEquiv (K := K) k (pSq n k) = transSq := by
  simp [pSq, transSq, splitEquiv_X_self]

/-- **One mass-shell quadric is regular.** `P_k²` is a nonzerodivisor modulo any ideal generated
by polynomials not involving particle `k`. -/
theorem mem_span_of_mul_pSq_mem (k : Fin n) (G : Set (MvPolynomial (Fin n × Fin 4) K))
    (hG : ∀ g ∈ G, ∃ g' : MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ k} K,
      g = rename Subtype.val g') {h : MvPolynomial (Fin n × Fin 4) K}
    (hh : h * pSq n k ∈ Ideal.span G) : h ∈ Ideal.span G := by
  set e := splitEquiv (K := K) k
  set I := Ideal.span G
  set J := Ideal.comap (C : _ →+* MvPolynomial (Fin 4) _) (Ideal.map e I)
  have hIJ : Ideal.map e I = Ideal.map C J := by
    refine le_antisymm ?_ Ideal.map_comap_le
    rw [Ideal.map_span, Ideal.span_le]
    rintro _ ⟨g, hg, rfl⟩
    obtain ⟨g', rfl⟩ := hG g hg
    have hC : e (rename Subtype.val g') = C g' := splitEquiv_rename k g'
    rw [SetLike.mem_coe, hC]
    refine Ideal.mem_map_of_mem _ ?_
    rw [Ideal.mem_comap, ← hC]
    exact Ideal.mem_map_of_mem _ (Ideal.subset_span hg)
  have h1 : e h * transSq ∈ Ideal.map C J := by
    rw [← hIJ, ← splitEquiv_pSq k, ← map_mul]
    exact Ideal.mem_map_of_mem _ hh
  have h2 := mem_map_C_of_mul_transSq_mem J h1
  rw [← hIJ, Ideal.mem_map_of_equiv] at h2
  obtain ⟨x, hx, hxe⟩ := h2
  rwa [← e.injective hxe]

/-- `P_k²` does not involve particle `j ≠ k`. -/
theorem pSq_eq_rename {k j : Fin n} (hkj : k ≠ j) :
    ∃ g' : MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ j} K, pSq n k = rename Subtype.val g' :=
  ⟨X ⟨(k, 0), hkj⟩ * X ⟨(k, 3), hkj⟩ - X ⟨(k, 1), hkj⟩ * X ⟨(k, 2), hkj⟩, by simp [pSq]⟩

theorem pSq_ne_zero [Nontrivial K] (k : Fin n) : pSq (K := K) n k ≠ 0 := by
  intro h
  have := congrArg (eval (fun p : Fin n × Fin 4 => if p = (k, 0) ∨ p = (k, 3) then (1 : K) else 0)) h
  simp [pSq] at this

theorem isRegularSeq_pSq_aux [Nontrivial K] :
    ∀ (l : List (Fin n)) (G : Set (MvPolynomial (Fin n × Fin 4) K)), l.Nodup →
      (∀ g ∈ G, ∀ j ∈ l, ∃ g' : MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ j} K,
        g = rename Subtype.val g') →
      IsRegularSeq (wN n) (Ideal.span G) (l.map fun i => (pSq n i, ((2, (0, 0)) : ℤ × (ℤ × ℤ))))
  | [], _, _, _ => trivial
  | k :: l, G, hnd, hG => by
    refine ⟨pSq_isWeightedHomogeneous n k, pSq_ne_zero k,
      fun h hh => mem_span_of_mul_pSq_mem k G (fun g hg => hG g hg k List.mem_cons_self) hh, ?_⟩
    rw [← Ideal.span_union]
    refine isRegularSeq_pSq_aux l _ (List.nodup_cons.1 hnd).2 ?_
    rintro g (hg | hg) j hj
    · exact hG g hg j (List.mem_cons_of_mem _ hj)
    · rw [Set.mem_singleton_iff.1 hg]
      exact pSq_eq_rename fun h => (List.nodup_cons.1 hnd).1 (h ▸ hj)

/-- **The mass-shell quadrics form a regular sequence.** -/
theorem isRegularSeq_pSqSeq [Nontrivial K] (n : ℕ) :
    IsRegularSeq (wN n) (⊥ : Ideal (MvPolynomial (Fin n × Fin 4) K)) (pSqSeq n) := by
  have := isRegularSeq_pSq_aux (K := K) (List.finRange n) ∅ (List.nodup_finRange n)
    (by simp)
  rwa [Ideal.span_empty] at this

/-- **The on-shell count with integration by parts.** For `n` massless scalars, under
`TotalMomentumRegular`, the codimension of the ideal `(P_1², …, P_n², P_0, …, P_3)` is the
codimension of `0` (the monomial count) with one Koszul step per mass-shell quadric and one
per total momentum: `(1 − t²)ⁿ ∏_μ (1 − P_μ)`. -/
theorem codim_onShell_ibp [IsDomain K] (n : ℕ) [TotalMomentumRegular K n] :
    codim (wN n) (seqIdeal (massShell (K := K) n) (ptotSeq n)) =
      (ptotSeq (K := K) n).foldl (fun c p => koszulStep p.2 c)
        ((pSqSeq (K := K) n).foldl (fun c p => koszulStep p.2 c)
          (codim (wN n) (⊥ : Ideal (MvPolynomial (Fin n × Fin 4) K)))) := by
  rw [codim_massShell_ptot, massShell,
    codim_seqIdeal _ (wN_fibre_finite n) _ (isWeightedHomogeneousIdeal_bot _)
      (isRegularSeq_pSqSeq n)]

end Particles

end ConformalEOM
