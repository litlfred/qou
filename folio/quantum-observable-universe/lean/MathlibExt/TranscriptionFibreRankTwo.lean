import MathlibExt.RankTwoPairing
import QOU.Core.TranscriptionFibreRankTwo

/-!
# The statement of `prop:transcription-fibre-rank-two`

The three items in one theorem: the rank count at `q = 1`, the standard form of the duality pairing
over a commutative ring with its positive metric, and rank two from polynomial growth.
-/

set_option autoImplicit false

namespace MathlibExt.TranscriptionFibreRankTwo

open MathlibExt.UqRankTwoFibre MathlibExt.RankTwoPairing
open QOU.BraidsAndKnots.FibreRankGrowth QOU.BraidsAndKnots.WeakDoublet

/-- **`prop:transcription-fibre-rank-two`.** Item 1: `C(n,2) = 1` exactly for `n = 2`, and rank
naturality with an antisymmetric channel of rank one gives `n = 2`. Item 2: `rank_two_pairing` and
`gram_pos`. Item 3: the Clebsch–Gordan rule with polynomially bounded ranks gives ranks `k + 1`. -/
theorem transcription_fibre_rank_two :
    ((∀ n : ℕ, n.choose 2 = 1 ↔ n = 2) ∧ (∀ n s : ℕ, RankNaturality n s 1 → n = 2)) ∧
    ((∀ {R : Type} [CommRing R] {q p : R} (_ : q * p = 1) {E : T R} (_ : Loop q p E)
        (_ : IsUnit (det E)),
      (q * (E 0 1 - E 1 0) ^ 2 = (q + 1) ^ 2 * det E ∧
        q * ((E 0 1 + E 1 0) ^ 2 - 4 * (E 0 0 * E 1 1)) = (q - 1) ^ 2 * det E) ∧
      (IsUnit (q ^ 2 - 1) → IsCompl (line E p) (line (tr E) p) ∧
        ((∃ G : T R, IsUnit (det G) ∧ cong G E = std p) ↔ Nonempty (R ≃ₗ[R] line E p)) ∧
        ((IsLocalRing R ∨ (IsDomain R ∧ IsPrincipalIdealRing R)) →
          ∃ G : T R, IsUnit (det G) ∧ cong G E = std p))) ∧
      (∀ {K : Type} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {G Gi : T K},
        mul Gi G = mk 1 0 0 1 → mul G Gi = mk 1 0 0 1 →
        mul (mul G (tr G)) (mul (tr Gi) Gi) = mk 1 0 0 1 ∧
        ∀ v : Fin 2 → K, v ≠ 0 → 0 < ∑ i, ∑ j, v i * mul (tr Gi) Gi i j * v j)) ∧
    (∀ {Obj : Type} (D : RankDatum Obj) (V : ℕ → Obj), ClebschGordan D V →
      (∀ k, 0 ≤ D.rank (V k)) → PolyBounded (fun k => D.rank (V k)) →
        D.rank (V 1) = 2 ∧ ∀ k : ℕ, D.rank (V k) = (k : ℤ) + 1) :=
  ⟨QOU.Core.FunctorialModels.transcription_fibre_rank_two_statement.1,
    ⟨fun h _ hE hD => rank_two_pairing h hE hD, fun h1 h2 => gram_pos h1 h2⟩,
    QOU.Core.FunctorialModels.transcription_fibre_rank_two_statement.2⟩

end MathlibExt.TranscriptionFibreRankTwo
