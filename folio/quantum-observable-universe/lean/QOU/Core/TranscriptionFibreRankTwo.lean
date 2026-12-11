import QOU.Core.FunctorialQOUModelsAndNaturality
import QOU.BraidsAndKnots.FibreRankGrowth

/-!
# Bundled statement of `prop:transcription-fibre-rank-two` (items 1 and 3)

Items 1 and 3 of the proposition are statements over `ℕ` and `ℤ`; they are bundled here.
Item 2 is a statement about a Bichon rank-two duality matrix over an ordered field and is
proved by `bichon_rank_two_discriminant_identities` and `rank_two_emergent_unitarity`
in `QOU.Core.FunctorialModels`.
-/

namespace QOU.Core.FunctorialModels

open QOU.BraidsAndKnots.FibreRankGrowth QOU.BraidsAndKnots.WeakDoublet

/-- **Items 1 and 3 of `prop:transcription-fibre-rank-two`.**
(1) `C(n,2) = 1 ↔ n = 2`, and under rank-naturality with antisymmetric channel of rank one,
`n = 2`; (3) for ranks obeying the Clebsch–Gordan rule of an additive monoidal rank datum,
non-negative and polynomially bounded: `rank τ(V₁) = 2` and `rank τ(V_k) = k + 1`. -/
theorem transcription_fibre_rank_two_statement :
    ((∀ n : ℕ, n.choose 2 = 1 ↔ n = 2) ∧ (∀ n s : ℕ, RankNaturality n s 1 → n = 2)) ∧
    (∀ {Obj : Type} (D : RankDatum Obj) (V : ℕ → Obj), ClebschGordan D V →
      (∀ k, 0 ≤ D.rank (V k)) → PolyBounded (fun k => D.rank (V k)) →
        D.rank (V 1) = 2 ∧ ∀ k : ℕ, D.rank (V k) = (k : ℤ) + 1) := by
  refine ⟨⟨fun n => (classical_limit_forces_rank_two n).2,
      fun n s h => RankNaturality.dim_eq_two h⟩, ?_⟩
  intro Obj D V hCG hd hpoly
  have h2 : D.rank (V 1) = 2 := rank_two_of_clebschGordan D V hCG hd hpoly
  refine ⟨h2, fun k => ?_⟩
  have hF := fibreRanks_of_clebschGordan D V hCG
  rw [h2] at hF
  exact eq_succ_of_two hF k

end QOU.Core.FunctorialModels
