import MathlibExt.LRSymmetry.Defs

/-!
# Branching over a two-block alphabet

A semistandard filling of `ν` by `Fin (n + n)` splits into the cells holding
entries `< n`, which form a Young diagram `κ ≤ ν` filled semistandardly by
`Fin n`, and the skew filling of `ν / κ` by the remaining entries shifted down
by `n`:

`Σ_{T ∈ SSYT_{n+n}(ν)} g(wt₁ T) h(wt₂ T) = Σ_{κ ≤ ν} (Σ_{A ∈ SSYT_n(κ)} g(wt A)) (Σ_{B ∈ SSYT_n(ν/κ)} h(wt B))`.
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

/-- The Young diagrams contained in `ν`. -/
noncomputable def subdiagrams (nu : YoungDiagram) : Finset YoungDiagram := sorry

theorem mem_subdiagrams {nu kappa : YoungDiagram} : kappa ∈ subdiagrams nu ↔ kappa ≤ nu := sorry

theorem ssytSum_branch {R : Type*} [CommSemiring R] (nu : YoungDiagram)
    (g h : (Fin n → ℕ) → R) :
    ssytSum (n + n) nu ⊥
        (fun w => g (fun i => w (Fin.castAdd n i)) * h (fun i => w (Fin.natAdd n i))) =
      ∑ kappa ∈ subdiagrams nu, ssytSum n kappa ⊥ g * ssytSum n nu kappa h := sorry

end LittlewoodRichardson
