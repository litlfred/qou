/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# The block cable cut for every shape and every number of strands

`CableOctetCut.quasi_transfer_cut` cuts a trace through a cable window given quasi
matrix units of one block inside the window. The octet `(2,1)`, `(2,2)` and `(3,1)`
cases supplied those units by explicit certificates. This file removes the
certificates: the units may be any matrix units of a block of the Hecke algebra
`H_{p+1}(q)` itself, carried into the window `g_n, …, g_{n+p}` of a braided tower by
the shift homomorphism.

* `shiftHom`: the algebra map `H_{p+1}(q) → A`, `σ_i ↦ g_{n+i}`, on any braided tower
  whose generators satisfy `g² = (q − qi) g + 1` (universal property of `H_{p+1}(q)`).
* `window_le_range`: every element of the window `shiftedUpTo n (n+p)` is the image of
  an element of `H_{p+1}(q)`.
* `block_cable_cut`: for any family `u` of matrix units of one block of `H_{p+1}(q)`
  (`u_ik u_lm = δ_kl u_im`, `u_00 h = Σ_k u_00 h u_kk`, `u_00 h u_00 ∈ R u_00`), the
  trace through the window factorises:
  `tr(a e_00 b) tr(e_00) = Σ_k tr(a e_0k) tr(e_k0 b)`, with `e = shiftHom ∘ u`.

The units themselves come from the ring Wedderburn splitting of `H_{p+1}(q)`
(`heckeWedderburnOf`); that instantiation is the only step that names matrices and
is kept out of this file. Ring first: commutative base ring, `q * qi = 1`, no division.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the
--      symmetric group (AMS, 1999), ch. 3 (seminormal forms, Wedderburn splitting).
-/
import QOU.MassTheory.MTower.CableOctetCut
import HeckeTemperleyLieb.HeckeInclusion

namespace QOU.MassTheory.MTower.CableBlockCut

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion
open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
open QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
open QOU.MassTheory.MTower.CableOctetCut

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A} [hbt : BraidedTower T]
variable {q qi : R} (hq : q * qi = 1)
variable (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1)

/-- **The shift homomorphism** `H_{p+1}(q) → A`, `σ_i ↦ g_{n+i}`. -/
noncomputable def shiftHom (n p : ℕ) : Hecke R q qi (p + 1) →ₐ[R] A :=
  Hecke.lift R q qi (p + 1) (fun i => T.g (n + i))
    (fun i => by rw [hq, one_smul]; exact hquad _)
    (fun i hi => by
      have h := hbt.braid (n + i)
      simpa [Nat.add_assoc] using h.symm)
    (fun i j hij => hbt.far (n + i) (n + j) (by omega))

theorem shiftHom_σ (n p : ℕ) (i : Fin (p + 1)) :
    shiftHom hq hquad n p (σ R q qi (p + 1) i) = T.g (n + i) := by
  simp [shiftHom]

/-- The image of the shift lies in the window `g_n, …, g_{n+p}`. -/
theorem shiftHom_mem (n p : ℕ) (x : Hecke R q qi (p + 1)) :
    shiftHom hq hquad n p x ∈ shiftedUpTo T n (n + p) := by
  have htop := adjoin_range_σ_eq_top R q qi (p + 1)
  have hx : x ∈ Algebra.adjoin R (Set.range (σ R q qi (p + 1))) := by rw [htop]; trivial
  have hle : Algebra.adjoin R (Set.range (σ R q qi (p + 1)))
      ≤ (shiftedUpTo T n (n + p)).comap (shiftHom hq hquad n p) := by
    refine Algebra.adjoin_le ?_
    rintro _ ⟨i, rfl⟩
    show shiftHom hq hquad n p (σ R q qi (p + 1) i) ∈ shiftedUpTo T n (n + p)
    rw [shiftHom_σ]
    exact Algebra.subset_adjoin ⟨n + i, by omega, by omega, Or.inl rfl⟩
  exact hle hx

/-- Every element of the window is the image of an element of `H_{p+1}(q)`. -/
theorem window_le_range (n p : ℕ) :
    shiftedUpTo T n (n + p) ≤ (shiftHom hq hquad n p).range := by
  refine Algebra.adjoin_le ?_
  rintro x ⟨m, hnm, hmp, rfl | rfl⟩
  · obtain ⟨i, rfl⟩ : ∃ i : ℕ, m = n + i := ⟨m - n, by omega⟩
    exact ⟨σ R q qi (p + 1) ⟨i, by omega⟩, shiftHom_σ hq hquad n p ⟨i, by omega⟩⟩
  · obtain ⟨i, rfl⟩ : ∃ i : ℕ, m = n + i := ⟨m - n, by omega⟩
    rw [T.gen_inv_eq_of_quadratic (n + i) (q - qi) (hquad _)]
    refine ⟨σ R q qi (p + 1) ⟨i, by omega⟩ - (q - qi) • 1, ?_⟩
    show shiftHom hq hquad n p (σ R q qi (p + 1) ⟨i, by omega⟩ - (q - qi) • 1) = _
    rw [map_sub, map_smul, map_one, shiftHom_σ]

/-- Window elements as images, in a form `obtain` can use. -/
theorem window_exists (n p : ℕ) {y : A} (hy : y ∈ shiftedUpTo T n (n + p)) :
    ∃ h : Hecke R q qi (p + 1), shiftHom hq hquad n p h = y := by
  obtain ⟨h, hh⟩ := window_le_range hq hquad n p hy
  exact ⟨h, hh⟩

/-- **The block cable cut, every shape, every number of strands.** Matrix units `u` of
one block of `H_{p+1}(q)`, shifted into the window `g_n, …, g_{n+p}`, cut the trace:
`tr(a e₀₀ b) tr(e₀₀) = Σ_k tr(a e₀ₖ) tr(eₖ₀ b)`. -/
theorem block_cable_cut (OE : OcneanuExpectation T) (n p j : ℕ) (d : ℕ) [NeZero d]
    (u : Fin d → Fin d → Hecke R q qi (p + 1))
    (hu_mul : ∀ i k l m, u i k * u l m = if k = l then u i m else 0)
    (hu_full : ∀ h, u 0 0 * h = ∑ k, u 0 0 * h * u k k)
    (hu_min : ∀ h, ∃ μ : R, u 0 0 * h * u 0 0 = μ • u 0 0)
    (a : A) (ha : a ∈ shiftedUpTo T 0 (n + p)) (b : A) (hb : b ∈ shiftedUpTo T n (n + p + j)) :
    T.tr (a * shiftHom hq hquad n p (u 0 0) * b) * T.tr (shiftHom hq hquad n p (u 0 0))
      = ∑ k, T.tr (a * shiftHom hq hquad n p (u 0 k))
          * T.tr (shiftHom hq hquad n p (u k 0) * b) := by
  set φ := shiftHom hq hquad n p
  have h := quasi_transfer_cut OE n (n + p) j (by omega) d (1 : R) (fun i k => φ (u i k))
    (fun i k => shiftHom_mem hq hquad n p _)
    (fun i k l m => by
      rw [← map_mul, hu_mul]
      split_ifs <;> simp)
    (fun y hy => by
      obtain ⟨h, rfl⟩ := window_exists hq hquad n p hy
      show (1 : R) • (φ (u 0 0) * φ h) = ∑ k, φ (u 0 0) * φ h * φ (u k k)
      conv_lhs => rw [one_smul, ← map_mul, hu_full, map_sum]
      simp only [map_mul])
    (fun y hy => by
      obtain ⟨h, rfl⟩ := window_exists hq hquad n p hy
      obtain ⟨μ, hμ⟩ := hu_min h
      exact ⟨μ, by
        show φ (u 0 0) * φ h * φ (u 0 0) = μ • φ (u 0 0)
        rw [← map_mul, ← map_mul, hμ, map_smul]⟩)
    a ha b hb
  simpa using h

end QOU.MassTheory.MTower.CableBlockCut
