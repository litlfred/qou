import QOU.StandardModel.PhotonStoppingDepthExact

/-!
# `prop:photon-stopping-depth` — the photon stopping depth is `⌊n²/4⌋`

LaTeX label: `prop:photon-stopping-depth`

With `n = m + 1`, `F₁ = photonSpace K q qi m` in `H_n(q)` over any nontrivial commutative ring,
`q qi` arbitrary (the text has `qi = q⁻¹`), and `blockLen w = Σ_v ⌈r_v(w)/2⌉`:

1. the `T_w` with `blockLen w ≤ k` are linearly independent and span `F₁^k`;
2. `blockLen` is at most `⌊n²/4⌋`, with equality at the reversal, and `⌊n²/4⌋` is the least `k`
   with `F₁^k = H_n(q)`.
-/

set_option autoImplicit false

namespace QOU.PhotonStoppingDepth

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.BlockLength

variable (K : Type*) [CommRing K] [Nontrivial K] (q qi : K) (m : ℕ)

theorem photon_filtration_exact :
    (∀ k : ℕ,
      LinearIndependent K (fun w : {w : Equiv.Perm (Fin (m + 1)) // blockLen w ≤ k} =>
        stdElt (K := K) (q := q) (qi := qi) m w) ∧
      photonSpace K q qi m ^ k
        = Submodule.span K (stdElt (K := K) (q := q) (qi := qi) m '' {w | blockLen w ≤ k})) ∧
    (∀ w : Equiv.Perm (Fin (m + 1)), blockLen w ≤ (m + 1) ^ 2 / 4) ∧
    blockLen (Fin.revPerm : Equiv.Perm (Fin (m + 1))) = (m + 1) ^ 2 / 4 ∧
    IsLeast {k : ℕ | photonSpace K q qi m ^ k = ⊤} ((m + 1) ^ 2 / 4) :=
  ⟨fun k => ⟨(stdElt_linearIndependent_any (K := K) q qi m).comp _ Subtype.val_injective,
      photonSpace_pow_eq k⟩,
    blockLen_le, by rw [blockLen_rev_eq_sum, sum_ceil_half], photon_stopping_depth K q qi m⟩

end QOU.PhotonStoppingDepth
