/-
# The diagram fold cannot stand in for parity

Content block [`prop:type-b-fold-not-parity`](type-b-fold-not-parity.md). It replaces the
retired conjecture `conj:type-b-folding-cpt` (owner card "Replace it, merge when checks pass",
2026-12-29), which read the diagram fold `θ(σᵢ) = σ_{n-2-i}` (letters σ₀ … σ_{n-2}) as the parity factor `P` in a
decomposition `CPT = C · P · T`.

Parity is pinned down in the corpus by its profile on letters (block `conj:type-b-folding-cpt`,
section "Scope at fixed q", and `QOU.QuarkState.Helicity`): for each Hecke letter `s`, `P`
exchanges the eigenprojector `P₊(s)` (eigenvalue `q`) with `P₋(s)` (eigenvalue `−q⁻¹`), and it
sends the electron `e⁻ = σ₀σ₁σ₀` to `−e⁻`. This file proves that the fold has neither half.

## What is proved

* `algHom_Pp`, `algHom_Pm`, `algHom_letter` — a `K`-algebra map `φ` sends a letter to a letter
  and the projectors of `s` to the projectors of `φ s`, eigenvalue for eigenvalue.
* `Pp_ne_Pm` — the two projectors of a letter differ in any nontrivial algebra.
* `no_algHom_exchanges_lines` — **no** `K`-algebra map sends `P₊(s)` to `P₋(φ s)`. The fold is
  such a map, so it keeps every letter's chirality line.
* `fold_fixes_electron`, `electron_ne_neg` — on the normal-form algebra `H₃(q)`, any algebra map
  swapping `σ₀` and `σ₁` fixes `e⁻`, and `e⁻ ≠ −e⁻` in characteristic `≠ 2`.
* `composite_with_fold`, `composite_with_parity`, `fold_composite_ne_cpt` — reading `C` letter by
  letter (`σ ↦ σ⁻¹`) and `T` as word reversal, the composite with `θ` in the middle sends `e⁻` to
  the time-reversed electron `e⁺`, while the composite with `P` (`σ ↦ −σ`) sends it to `−e⁺`.
  The two differ, so `θ` cannot take the place of `P`.

No hypothesis class, no `sorry`, no measured input. Base ring: any field `K` (§7c); the
`H₃` part takes `(2 : K) ≠ 0`.

-- Ref: [lusztig2003] https://arxiv.org/abs/math/0208154
-/
import QOU.Confinement.HelicityCommonSource

namespace QOU.QuarkState.TypeBFoldNotParity

open QOU.QuarkState.Helicity

/-! ## Any algebra map keeps the chirality lines -/

section Abstract

variable {K A : Type*} [Field K] [Ring A] [Algebra K A] {q : K} {s : A}

/-- An algebra map sends the `q`-projector of `s` to the `q`-projector of its image. -/
theorem algHom_Pp (φ : A →ₐ[K] A) : φ (Pp q s) = Pp q (φ s) := by
  simp only [Pp, map_smul, map_add, map_one]

/-- An algebra map sends the `(−q⁻¹)`-projector of `s` to that of its image. -/
theorem algHom_Pm (φ : A →ₐ[K] A) : φ (Pm q s) = Pm q (φ s) := by
  simp only [Pm, map_smul, map_sub, map_one]

/-- An algebra map sends a letter at parameter `q` to a letter at the same parameter. -/
theorem algHom_letter (φ : A →ₐ[K] A) (hs : IsLetter q s) : IsLetter q (φ s) := by
  unfold IsLetter at hs ⊢
  have h := congrArg φ hs
  simpa only [map_mul, map_add, map_smul, map_one] using h

/-- **The two chirality lines of a letter are different.** -/
theorem Pp_ne_Pm [Nontrivial A] (hq : q ≠ 0) (hq2 : q + q⁻¹ ≠ 0) (hs : IsLetter q s) :
    Pp q s ≠ Pm q s := by
  intro h
  have h0 : Pp q s = 0 := by
    calc Pp q s = Pp q s * Pp q s := (Pp_idem hq hq2 hs).symm
      _ = Pp q s * Pm q s := by rw [← h]
      _ = 0 := Pp_mul_Pm hq hs
  have h1 := Pp_add_Pm (s := s) hq2
  rw [← h, h0, add_zero] at h1
  exact zero_ne_one h1

/-- **No `K`-algebra map exchanges the chirality lines.** If `φ` sends the `q`-projector of a
letter to the `(−q⁻¹)`-projector of the image letter, the algebra is trivial or `q` is
degenerate. The diagram fold is a `K`-algebra map, so it keeps every line. -/
theorem no_algHom_exchanges_lines [Nontrivial A] (hq : q ≠ 0) (hq2 : q + q⁻¹ ≠ 0)
    (hs : IsLetter q s) (φ : A →ₐ[K] A) : φ (Pp q s) ≠ Pm q (φ s) := by
  rw [algHom_Pp]
  exact Pp_ne_Pm hq hq2 (algHom_letter φ hs)

end Abstract

/-! ## On `H₃(q)`: the electron -/

section NF

open QOU.Machinery.H3

variable {K : Type*} [Field K]

/-- The braid relation for the corpus letters `σ₀`, `σ₁`. -/
theorem sig_braid (q : K) : sig0 q * sig1 q * sig0 q = sig1 q * sig0 q * sig1 q := by
  ext i
  fin_cases i <;> simp [sig0, sig1, H3A.mul_v, mulNF, mulσ₀, mulσ₁, s0, s1]

/-- **The fold fixes the electron.** Any algebra map swapping `σ₀` and `σ₁` sends
`e⁻ = σ₀σ₁σ₀` to `σ₁σ₀σ₁ = e⁻`. -/
theorem fold_fixes_electron (q : K) (θ : H3A K (q - q⁻¹) →ₐ[K] H3A K (q - q⁻¹))
    (h0 : θ (sig0 q) = sig1 q) (h1 : θ (sig1 q) = sig0 q) : θ (electron q) = electron q := by
  simp only [electron, map_mul, h0, h1]
  exact (sig_braid q).symm

/-- The electron is not its own negative (characteristic `≠ 2`). -/
theorem electron_ne_neg (q : K) (h2 : (2 : K) ≠ 0) : electron q ≠ -electron q := by
  intro he
  have := congrArg (fun x => x.v 5) he
  simp only [H3A.neg_v, Pi.neg_apply, electron_top] at this
  apply h2; linear_combination this

/-- **The fold does not have the electron half of the parity profile**: it fixes `e⁻`, while
parity sends `e⁻` to `−e⁻`. -/
theorem fold_not_parity_on_electron (q : K) (h2 : (2 : K) ≠ 0)
    (θ : H3A K (q - q⁻¹) →ₐ[K] H3A K (q - q⁻¹))
    (h0 : θ (sig0 q) = sig1 q) (h1 : θ (sig1 q) = sig0 q) : θ (electron q) ≠ -electron q := by
  rw [fold_fixes_electron q θ h0 h1]
  exact electron_ne_neg q h2

/-- `C·θ·T` on the electron: `T` reverses `σ₀σ₁σ₀` (a palindrome), `θ` swaps the letters, and
`C` inverts each letter. The result is the time-reversed electron `e⁺`. -/
theorem composite_with_fold (q : K) :
    flip q (sig1 q) * flip q (sig0 q) * flip q (sig1 q) = electronTimeReversed q :=
  (flip_braid q).symm

/-- `C·P·T` on the electron, with `P : σ ↦ −σ`: the result is `−e⁺`. -/
theorem composite_with_parity (q : K) :
    (-flip q (sig0 q)) * (-flip q (sig1 q)) * (-flip q (sig0 q)) = -electronTimeReversed q := by
  simp only [electronTimeReversed, neg_mul, mul_neg, neg_neg]

/-- The time-reversed electron is not its own negative (characteristic `≠ 2`). -/
theorem electronTimeReversed_ne_neg (q : K) (h2 : (2 : K) ≠ 0) :
    electronTimeReversed q ≠ -electronTimeReversed q := by
  intro he
  have := congrArg (fun x => x.v 5) he
  simp only [H3A.neg_v, Pi.neg_apply, electronTimeReversed_top] at this
  apply h2; linear_combination this

/-- **The decomposition with the fold in the parity slot fails.** On the electron, `C·θ·T`
gives `e⁺` and `C·P·T` gives `−e⁺`, and these differ. -/
theorem fold_composite_ne_cpt (q : K) (h2 : (2 : K) ≠ 0) :
    flip q (sig1 q) * flip q (sig0 q) * flip q (sig1 q) ≠
      (-flip q (sig0 q)) * (-flip q (sig1 q)) * (-flip q (sig0 q)) := by
  rw [composite_with_fold, composite_with_parity]
  exact electronTimeReversed_ne_neg q h2

end NF

end QOU.QuarkState.TypeBFoldNotParity
