import MathlibExt.LRSymmetry.BenderKnuth

/-!
# Stembridge's sign-reversing involution, row reading order

For a skew shape `ν / λ` and a partition `β` with at most `n` rows,
`Σ_{T ∈ SSYT_n(ν/λ)} eps (wt T + δ) (β + δ) = #LR_n(ν/λ, β)`.

A semistandard `T` that is not a lattice tableau has a first cell `x` (in the
reverse reading order) at which the reading word stops being a lattice word;
`x` holds some `k+1`, and applying the Bender–Knuth involution `σ_k` to the
cells read after `x` (`bk k (some x)`) is a sign-reversing involution on these
`T`: `wt T* + δ = s_k (wt T + δ)`, so `eps` changes sign. The survivors are the
lattice tableaux, whose weight is a partition, and for two strictly decreasing
vectors `eps γ η = [γ = η]`.

Ref: J. R. Stembridge, *A concise proof of the Littlewood–Richardson rule*,
Electron. J. Combin. 9 (2002) N5 (there with column truncations; here with the
row reading order of `IsLRTableau`).
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

theorem stembridge (nu la beta : YoungDiagram) (hle : la ≤ nu) (hbeta : beta.card ≤ n) :
    ssytSum n nu la (fun w => eps (shiftWt w) (shiftWt (rowVec n beta))) =
      (LRcount n nu la beta : ℤ) := sorry

end LittlewoodRichardson
