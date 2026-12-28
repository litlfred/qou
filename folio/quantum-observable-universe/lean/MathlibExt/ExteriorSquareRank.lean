import MathlibExt.TranscriptionFibreRankTwo
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.InvariantBasisNumber

/-!
# The exterior square of a free module, and rank two

`extSquareEquiv`: the exterior square of `Sⁿ` is free on the wedges `eᵢ ∧ eⱼ`, `i < j`, over any commutative
ring. `extSquare_rank`: its rank is `C(n,2)`, and it is isomorphic to `S ≠ 0` exactly for `n = 2`.

`transcription_fibre_every_item`: every item of `prop:transcription-fibre-rank-two`.
-/

set_option autoImplicit false

namespace MathlibExt.ExteriorSquareRank

open Finset Module

universe u v u₁ u₂ u₃

section
variable (S : Type u) [CommRing S] (n : ℕ)

/-- Pairs `i < j`. -/
abbrev Pairs : Type := {p : Fin n × Fin n // p.1 < p.2}

/-- The `2 × 2` minors of two vectors. -/
def minors : (Fin n → S) [⋀^Fin 2]→ₗ[S] (Pairs n → S) where
  toFun m p := m 0 p.1.1 * m 1 p.1.2 - m 0 p.1.2 * m 1 p.1.1
  map_update_add' m i x y := by
    funext p
    fin_cases i <;> simp [Function.update] <;> ring
  map_update_smul' m i c x := by
    funext p
    fin_cases i <;> simp [Function.update] <;> ring
  map_eq_zero_of_eq' m i j h hij := by
    funext p
    have h01 : m 0 = m 1 := by
      fin_cases i <;> fin_cases j
      · exact absurd rfl hij
      · exact h
      · exact h.symm
      · exact absurd rfl hij
    simp only [h01, Pi.zero_apply]
    ring

/-- The wedge `eᵢ ∧ eⱼ`. -/
noncomputable def wedge (i j : Fin n) : ⋀[S]^2 (Fin n → S) :=
  exteriorPower.ιMulti S 2 ![Pi.single i 1, Pi.single j 1]

theorem wedge_swap (i j : Fin n) (h : i ≠ j) : wedge S n i j = -wedge S n j i := by
  have e := (exteriorPower.ιMulti S 2).map_swap (M := Fin n → S) ![Pi.single j 1, Pi.single i 1]
    (i := 0) (j := 1) (by decide)
  rw [wedge, wedge, ← e]
  congr 1
  funext k
  fin_cases k <;> rfl

theorem minors_wedge (i j : Fin n) (p : Pairs n) (h : i < j) :
    minors S n ![Pi.single i 1, Pi.single j 1] p = if p = ⟨(i, j), h⟩ then 1 else 0 := by
  obtain ⟨⟨a, b⟩, hp⟩ := p
  change (Pi.single i (1 : S) : Fin n → S) a * (Pi.single j (1 : S) : Fin n → S) b -
    (Pi.single i (1 : S) : Fin n → S) b * (Pi.single j (1 : S) : Fin n → S) a = _
  simp only [Pi.single_apply, Subtype.mk.injEq, Prod.mk.injEq]
  have hp' : a < b := hp
  by_cases h1 : a = i <;> by_cases h2 : b = j <;> by_cases h3 : b = i <;> by_cases h4 : a = j <;>
    simp [h1, h2, h3, h4] <;> omega

theorem minors_swap (x y : Fin n → S) : minors S n ![x, y] = -minors S n ![y, x] := by
  funext p
  change x _ * y _ - x _ * y _ = -(y _ * x _ - y _ * x _)
  ring

/-- **The exterior square of `Sⁿ` is free on the wedges `eᵢ ∧ eⱼ`, `i < j`.** -/
noncomputable def extSquareEquiv : ⋀[S]^2 (Fin n → S) ≃ₗ[S] (Pairs n → S) :=
  LinearEquiv.ofLinear (exteriorPower.alternatingMapLinearEquiv (minors S n))
    (Fintype.linearCombination S fun p : Pairs n => wedge S n p.1.1 p.1.2)
    (by
      refine (Pi.basisFun S (Pairs n)).ext fun p => ?_
      rw [Pi.basisFun_apply, LinearMap.comp_apply, Fintype.linearCombination_apply_single, one_smul, wedge,
        exteriorPower.alternatingMapLinearEquiv_apply_ιMulti]
      funext r
      rw [minors_wedge S n _ _ _ p.2, LinearMap.id_apply, Pi.single_apply])
    (by
      refine exteriorPower.linearMap_ext ((Pi.basisFun S (Fin n)).ext_alternating fun v hv => ?_)
      have key : ∀ i j, i < j → Fintype.linearCombination S (fun p : Pairs n => wedge S n p.1.1 p.1.2)
          (minors S n ![Pi.single i 1, Pi.single j 1]) = wedge S n i j := fun i j h => by
        have e : minors S n ![Pi.single i 1, Pi.single j 1] = Pi.single ⟨(i, j), h⟩ 1 := by
          funext r; rw [minors_wedge S n _ _ _ h, Pi.single_apply]
        rw [e, Fintype.linearCombination_apply_single, one_smul]
      have hfun : (fun i => Pi.basisFun S (Fin n) (v i)) = ![Pi.single (v 0) 1, Pi.single (v 1) 1] := by
        funext k; fin_cases k <;> simp
      simp only [LinearMap.compAlternatingMap_apply, LinearMap.comp_apply, LinearMap.id_apply,
        exteriorPower.alternatingMapLinearEquiv_apply_ιMulti]
      rw [hfun]
      change _ = wedge S n (v 0) (v 1)
      rcases lt_trichotomy (v 0) (v 1) with h | h | h
      · exact key _ _ h
      · exact absurd (hv h) (by decide)
      · have e : minors S n ![Pi.single (v 0) 1, Pi.single (v 1) 1] =
            -minors S n ![Pi.single (v 1) 1, Pi.single (v 0) 1] := minors_swap S n _ _
        rw [e, map_neg, key _ _ h, wedge_swap S n _ _ h.ne'])

end

/-- There are `C(n,2)` pairs `i < j`. -/
theorem card_pairs (n : ℕ) : Fintype.card (Pairs n) = n.choose 2 := by
  have h1 : Fintype.card (Pairs n) = Fintype.card {p : Fin n × Fin n // p.2 < p.1} :=
    Fintype.card_congr ((Equiv.prodComm _ _).subtypeEquiv fun _ => Iff.rfl)
  have h2 : Fintype.card {p : Fin n × Fin n // p.1 = p.2} = n := by
    rw [Fintype.card_congr (⟨fun p => p.1.1, fun i => ⟨(i, i), rfl⟩, fun p => Subtype.ext
      (Prod.ext rfl p.2), fun _ => rfl⟩ : {p : Fin n × Fin n // p.1 = p.2} ≃ Fin n), Fintype.card_fin]
  have h3 : Fintype.card (Pairs n) + (Fintype.card {p : Fin n × Fin n // p.1 = p.2} +
      Fintype.card {p : Fin n × Fin n // p.2 < p.1}) = n * n := by
    rw [Fintype.card_subtype, Fintype.card_subtype, Fintype.card_subtype,
      ← Finset.card_union_of_disjoint, ← Finset.card_union_of_disjoint]
    · have : (univ.filter fun p : Fin n × Fin n => p.1 < p.2) ∪ ((univ.filter fun p => p.1 = p.2) ∪
          univ.filter fun p => p.2 < p.1) = univ := by
        ext p; simpa using lt_trichotomy p.1 p.2
      rw [this, Finset.card_univ, Fintype.card_prod, Fintype.card_fin]
    · rw [Finset.disjoint_left]; simp only [mem_filter, mem_union, mem_univ, true_and]; omega
    · rw [Finset.disjoint_left]; simp only [mem_filter, mem_univ, true_and]; omega
  rw [← h1, h2] at h3
  rw [Nat.choose_two_right, Nat.mul_sub, mul_one]
  omega

/-- **The rank of the exterior square.** It is free of rank `C(n,2)`, and over a nonzero ring it is isomorphic to
the ring exactly for `n = 2`. -/
theorem extSquare_rank (S : Type u) [CommRing S] {M : Type v} [AddCommGroup M] [Module S M] {n : ℕ}
    (b : Basis (Fin n) S M) :
    Nonempty (⋀[S]^2 M ≃ₗ[S] (Fin (n.choose 2) → S)) ∧
      (Nontrivial S → (Nonempty (⋀[S]^2 M ≃ₗ[S] S) ↔ n = 2)) := by
  have e₀ : ⋀[S]^2 M ≃ₗ[S] ⋀[S]^2 (Fin n → S) :=
    LinearEquiv.ofLinear (exteriorPower.map 2 b.equivFun.toLinearMap)
      (exteriorPower.map 2 b.equivFun.symm.toLinearMap)
      (by rw [← exteriorPower.map_comp, LinearEquiv.comp_symm, exteriorPower.map_id])
      (by rw [← exteriorPower.map_comp, LinearEquiv.symm_comp, exteriorPower.map_id])
  have e : ⋀[S]^2 M ≃ₗ[S] (Fin (n.choose 2) → S) := (e₀.trans (extSquareEquiv S n)).trans
    (LinearEquiv.funCongrLeft S S (Fintype.equivFinOfCardEq (card_pairs n)).symm)
  have hc := (QOU.Core.FunctorialModels.transcription_fibre_rank_two_statement.1.1 n)
  refine ⟨⟨e⟩, fun _ => ⟨fun ⟨f⟩ => hc.1 ?_, fun h => ?_⟩⟩
  · exact Fin.equiv_iff_eq.1 ⟨((Pi.basisFun S (Fin (n.choose 2))).map (e.symm.trans f)).indexEquiv
      (Basis.singleton (Fin 1) S)⟩
  · rw [hc.2 h] at e
    exact ⟨e.trans (LinearEquiv.funUnique (Fin 1) S S)⟩

open MathlibExt.UqRankTwoFibre MathlibExt.RankTwoPairing MathlibExt.VacuumAlgebra TensorProduct
open QOU.BraidsAndKnots.FibreRankGrowth QOU.BraidsAndKnots.WeakDoublet MathlibExt.TranscriptionFibreRankTwo

/-- **`prop:transcription-fibre-rank-two`, every item.** Item 1: the exterior square of a free module of rank `n`
over a commutative ring `S` is free of rank `C(n,2)`; over `S ≠ 0` it is isomorphic to `S` exactly for `n = 2`. Item 2:
the identities of a rank-two pairing with the loop equation, its two isotropic lines, its standard form, and the
positive metric. Item 3: the Clebsch–Gordan rule gives ranks `k + 1` when the ranks are polynomially bounded, and also
when the vacuum algebra is Noetherian; for a non-degenerate element `w` the vacuum algebra is Noetherian exactly when
`n ≤ 2`. -/
theorem transcription_fibre_every_item :
    ((∀ {S : Type u₁} [CommRing S] {M : Type u₂} [AddCommGroup M] [Module S M] {n : ℕ}, Basis (Fin n) S M →
        Nonempty (⋀[S]^2 M ≃ₗ[S] (Fin (n.choose 2) → S)) ∧
          (Nontrivial S → (Nonempty (⋀[S]^2 M ≃ₗ[S] S) ↔ n = 2))) ∧
      (∀ n : ℕ, n.choose 2 = 1 ↔ n = 2)) ∧
    ((∀ {R : Type u₁} [CommRing R] {q p : R} (_ : q * p = 1) {E : T R} (_ : Loop q p E)
        (_ : IsUnit (det E)),
      (q * (E 0 1 - E 1 0) ^ 2 = (q + 1) ^ 2 * det E ∧
        q * ((E 0 1 + E 1 0) ^ 2 - 4 * (E 0 0 * E 1 1)) = (q - 1) ^ 2 * det E) ∧
      (IsUnit (q ^ 2 - 1) → IsCompl (line E p) (line (tr E) p) ∧
        ((∃ G : T R, IsUnit (det G) ∧ cong G E = std p) ↔ Nonempty (R ≃ₗ[R] line E p)) ∧
        ((IsLocalRing R ∨ (IsDomain R ∧ IsPrincipalIdealRing R)) →
          ∃ G : T R, IsUnit (det G) ∧ cong G E = std p))) ∧
      (∀ {K : Type u₁} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {G Gi : T K},
        mul Gi G = mk 1 0 0 1 → mul G Gi = mk 1 0 0 1 →
        mul (mul G (tr G)) (mul (tr Gi) Gi) = mk 1 0 0 1 ∧
        ∀ v : Fin 2 → K, v ≠ 0 → 0 < ∑ i, ∑ j, v i * mul (tr Gi) Gi i j * v j)) ∧
    ((∀ {Obj : Type u₁} (D : RankDatum Obj) (V : ℕ → Obj), ClebschGordan D V →
      (∀ k, 0 ≤ D.rank (V k)) → PolyBounded (fun k => D.rank (V k)) →
        D.rank (V 1) = 2 ∧ ∀ k : ℕ, D.rank (V k) = (k : ℤ) + 1) ∧
      (∀ {Obj : Type u₁} (D : RankDatum Obj) (V : ℕ → Obj), ClebschGordan D V →
        (∀ k, 0 ≤ D.rank (V k)) → ∀ {R : Type u₂} {M : Type u₃} [CommRing R] [Nontrivial R] [AddCommGroup M]
          [Module R M] {n : ℕ} (_ : Basis (Fin n) R M) (w : M ⊗[R] M), D.rank (V 1) = n →
          IsNoetherianAlg (Vac R w) → n = 2 ∧ ∀ k : ℕ, D.rank (V k) = (k : ℤ) + 1) ∧
      (∀ {R : Type u₂} {M : Type u₃} [CommRing R] [Nontrivial R] [IsNoetherianRing R] [AddCommGroup M]
        [Module R M] {n : ℕ} (b : Basis (Fin n) R M) (w : M ⊗[R] M), Nondegenerate b w →
          (IsNoetherianAlg (Vac R w) ↔ n ≤ 2))) := by
  refine ⟨⟨fun b => extSquare_rank _ b, QOU.Core.FunctorialModels.transcription_fibre_rank_two_statement.1.1⟩,
    ⟨fun h _ hE hD => rank_two_pairing h hE hD, fun h1 h2 => gram_pos h1 h2⟩, ?_,
    fun D V hCG hd _ _ _ _ _ _ _ b w hn h => rank_two_of_noetherian D V hCG hd b hn w h,
    fun b _ hw => isNoetherianAlg_iff b hw⟩
  intro Obj D V hCG hd hpoly
  have h2 : D.rank (V 1) = 2 := rank_two_of_clebschGordan D V hCG hd hpoly
  refine ⟨h2, fun k => ?_⟩
  have hF := fibreRanks_of_clebschGordan D V hCG
  rw [h2] at hF
  exact eq_succ_of_two hF k

end MathlibExt.ExteriorSquareRank
