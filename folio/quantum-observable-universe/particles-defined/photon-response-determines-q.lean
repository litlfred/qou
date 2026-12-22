import QOU.MassTheory.PhotonTraceLemmas
import QOU.StandardModel.PhotonAudibilityRing
import Mathlib.Tactic.Ring

/-!
# Co-located sibling — `prop:photon-response-determines-q`

Proves both halves of `prop:photon-response-determines-q`, over a commutative ring:
1. `photon_markov_trace_eq`: for any `R`-algebra `A` carrying `HeckeH3Rel h a b` and any
   `R`-linear trace `t : A →ₗ[R] R` with the Markov rules `t 1 = 1`, `t a = z`, `t b = z`,
   `t (a * b) = z ^ 2`, the trace of the photon
   `γ(φ₀, φ₁, φ₀₁) = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹` equals
   `1 + z * (φ₀ + φ₁) + z * (z - h) * φ₀₁`.
2. `photon_response_determines_q`: with `q² − δq + 1 = 0`, `h = 2q − δ = q − q⁻¹` and convention
   D written as `z δ = q²`, a second root `p` of `x² − εx + 1` with `z' ε = p²` and the same
   response function satisfies `(p − q) · [4]_q = 0` (`QOU.PhotonAudibilityRing`).

No field, no division.

-- Ref: [leitner2026] particles-defined/photon-response-determines-q
-- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/

namespace QOU.PhotonResponseDeterminesQ

open QOU.Photon (photon Colour)
open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel)
open QOU.Mass.PhotonTraceLemmas (photon_eq_straight)
open QOU.PhotonAudibilityRing (response)

/-- **One-photon Markov trace formula** over any commutative ring `R`. -/
theorem photon_markov_trace_eq {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {h z : R} {a b : A} (H : HeckeH3Rel h a b)
    (t : A →ₗ[R] R) (h1 : t 1 = 1) (ha : t a = z) (hb : t b = z) (hab : t (a * b) = z ^ 2)
    (φ₀ φ₁ φ₀₁ : R) :
    t (photon a H.unitB (⟨φ₀, φ₁, φ₀₁⟩ : Colour R)) =
      1 + z * (φ₀ + φ₁) + z * (z - h) * φ₀₁ := by
  rw [photon_eq_straight H]
  simp only [map_add, map_smul, h1, ha, hb, hab, smul_eq_mul]
  ring

/-- **Full `prop:photon-response-determines-q`, bundled, over a commutative ring `k`.** The
one-photon Markov trace is `1 + z(φ₀ + φ₁) + z(z − h)φ₀₁`; at `h = 2q − δ`, `z δ = q²`, equal
response functions for two roots `q`, `p` force `(p − q) · [4]_q = 0`. -/
theorem photon_response_determines_q {k : Type*} [CommRing k] :
    (∀ {A : Type*} [Ring A] [Algebra k A] {h z : k} {a b : A} (H : HeckeH3Rel h a b)
        (t : A →ₗ[k] k),
      t 1 = 1 → t a = z → t b = z → t (a * b) = z ^ 2 →
      ∀ φ₀ φ₁ φ₀₁ : k,
        t (photon a H.unitB (⟨φ₀, φ₁, φ₀₁⟩ : Colour k)) =
          1 + z * (φ₀ + φ₁) + z * (z - h) * φ₀₁) ∧
    (∀ {q δ p ε z z' : k}, q ^ 2 - δ * q + 1 = 0 → p ^ 2 - ε * p + 1 = 0 →
      z * δ = q ^ 2 → z' * ε = p ^ 2 →
      (∀ φ₀ φ₁ φ₀₁ : k, response δ q z φ₀ φ₁ φ₀₁ = response ε p z' φ₀ φ₁ φ₀₁) →
      (p - q) * QStep.qIntSym q (δ - q) 4 = 0) :=
  ⟨fun H t h1 ha hb hab φ₀ φ₁ φ₀₁ => photon_markov_trace_eq H t h1 ha hb hab φ₀ φ₁ φ₀₁,
    fun hq hp hz hz' hresp =>
      QOU.PhotonAudibilityRing.response_determines_q_qInt4 hq hp hz hz' hresp⟩

end QOU.PhotonResponseDeterminesQ
