import FothLeitner2003.QuaternionicMatrices
import FothLeitner2003.Bruhat
import FothLeitner2003.Iwasawa

/-!
# Results [fothleitner2003] cites rather than proves

Each statement here is used in [fothleitner2003, §2, §7] and is proved in the cited
source, not in the paper. Each carries `sorry` with its `-- Ref:` (Bruhat existence and uniqueness, and Iwasawa, are now proved). The only other
`sorry`s in the `FothLeitner2003` library are the errata's statements as printed
(`lemma_3_6_as_printed`, `comm_S_E_as_printed`, `comm_S_H_as_printed`, `g_as_printed`,
`theorem_5_7_as_printed`, `lemma_5_5_as_printed`, `prop_5_1_as_printed`),
each kept beside its proved correction (process `paper-erratum-formalisation`).

| declaration | source |
|---|---|
| `bruhat_normal_form_exists` | proved in `Bruhat.lean` (was cited from [draxl1983]) |
| `bruhat_normal_form_unique` | proved in `Bruhat.lean` (was cited from [draxl1983]) |
| `iwasawa_exists` | none: stated in [fothleitner2003, §7] without proof or citation |

Not stated here, recorded as gaps on issue #11246: the Dieudonné determinant
[dieudonne1943] (Mathlib has none), the claim that `Sp(n)` has Dieudonné
determinant 1 (uncited in the paper), and the identification of the inversion count
of `w` with its Coxeter length [bjornerbrenti2005, §1.5].
-/

namespace FothLeitner2003

open Matrix Quaternion

variable {n : Type*} [DecidableEq n] [Fintype n] [LinearOrder n]
variable {K : Type*}

/-- **Strict Bruhat normal form, existence** [fothleitner2003, §2]: every invertible
matrix over a division ring is `U D P_w V` with `U ∈ 𝒰`, `D ∈ 𝒟`, `V ∈ 𝒱_w`.
A division ring is needed (`isUnit_of_bruhat_exists`).
Proved (not merely cited) in `FothLeitner2003.Bruhat` by row elimination from the bottom row
[draxl1983]. -/
theorem bruhat_normal_form_exists [DivisionRing K] (G : Matrix n n K) (hG : IsUnit G) :
    ∃ (U D : Matrix n n K) (w : Equiv.Perm n) (V : Matrix n n K),
      U ∈ (UU : Set (Matrix n n K)) ∧ D ∈ (DD : Set (Matrix n n K)) ∧
      V ∈ (VV w : Set (Matrix n n K)) ∧ G = U * D * paperPerm w * V :=
  bruhat_exists G hG

/-- **Strict Bruhat normal form, uniqueness** [fothleitner2003, §2]: "all the matrices are
uniquely determined", here over every nontrivial ring. Proved in `FothLeitner2003.Bruhat`
(downward induction on the rows, comparing leading columns). -/
theorem bruhat_normal_form_unique [Ring K] [Nontrivial K] {U D V U' D' V' : Matrix n n K}
    {w w' : Equiv.Perm n}
    (hU : U ∈ (UU : Set (Matrix n n K))) (hD : D ∈ (DD : Set (Matrix n n K)))
    (hV : V ∈ (VV w : Set (Matrix n n K)))
    (hU' : U' ∈ (UU : Set (Matrix n n K))) (hD' : D' ∈ (DD : Set (Matrix n n K)))
    (hV' : V' ∈ (VV w' : Set (Matrix n n K)))
    (h : U * D * paperPerm w * V = U' * D' * paperPerm w' * V') :
    U = U' ∧ D = D' ∧ w = w' ∧ V = V' :=
  bruhat_unique hU hD hV hU' hD' hV' h

/-- **Iwasawa decomposition** `GL_n(ℍ) = ℛ 𝒰 Sp(n)` [fothleitner2003, §7], with `ℛ` the
positive real diagonal matrices. The paper states this without proof or citation. -/
theorem iwasawa_exists (G : Matrix n n ℍ[ℝ]) (hG : IsUnit G) :
    ∃ (r : n → ℝ) (U : Matrix n n ℍ[ℝ]) (k : Matrix n n ℍ[ℝ]),
      (∀ i, 0 < r i) ∧ U ∈ (UU : Set (Matrix n n ℍ[ℝ])) ∧ k ∈ Sp n ∧
      G = diagonal (fun i => (r i : ℍ[ℝ])) * U * k := by
  obtain ⟨u, rfl⟩ := hG
  have hind : RowInd (u : Matrix n n ℍ[ℝ]) := by
    intro x hx
    have h1 : x = x ᵥ* ((u : Matrix n n ℍ[ℝ]) * (↑u⁻¹ : Matrix n n ℍ[ℝ])) := by
      rw [Units.mul_inv, Matrix.vecMul_one]
    rw [← Matrix.vecMul_vecMul, hx, Matrix.zero_vecMul] at h1
    exact h1
  obtain ⟨r, U, k, hr, hU, hk, hG⟩ := gs_aux _ hind
  have h1 : k * star k = 1 := by
    refine Matrix.ext fun i j => ?_
    have := hk i j
    rw [Matrix.mul_apply, Matrix.one_apply]
    simpa [ip, Matrix.star_apply] using this
  exact ⟨r, U, k, hr, hU, ⟨star_mul_self_of_mul_star k h1, h1⟩, hG⟩

end FothLeitner2003
