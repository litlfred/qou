/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.DirectSum.Decomposition
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Module.Defs
import Mathlib.Algebra.Module.NatInt
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# A harmonic form of a contact pair is invariant under the Reeb flow

Let `ξ` be the Reeb generator, `ι` the contraction with it, `θ` the exterior product with the
contact form, and `L = dι + ιd` the Lie derivative. The `q`-Laplacian is `Δ = Dδ + δD`, where `δ` is
the adjoint of `D` for a positive definite symmetric pairing, and where `D` is one of

* `a d + (1 - a) θιd`, the definition of the deformed differential, with `a = q⁻¹ > 0`;
* `a d + (1 - a) θL`, the form used for the codifferential, with any `a`.

**Theorem** (`lie_eq_zero_of_harmonic`, `lie_eq_zero_of_harmonic'`). If `Δ α = 0` and `δ` commutes
with `L`, then `L α = 0`.

So `α` has weight zero for the torus that `ξ` generates (`mem_zero_of_harmonic`). At `a = 1` this is
the classical fact that a connected group of isometries fixes every harmonic form.

*Proof.* Positivity gives `D α = 0` and `δ α = 0`. In the second case `Dι + ιD = L`, so
`L α = D ι α`, and `⟨L α, L α⟩ = ⟨ι α, δ L α⟩ = ⟨ι α, L δ α⟩ = 0`. In the first case `D = T d` with
`T = a + (1 - a) θι`. This `T` is positive, so `d α = 0` and `L α = d ι α`, and
`⟨T L α, L α⟩ = ⟨D ι α, L α⟩ = 0`, so `L α = 0`.

**An eigenform with a part of non-zero weight has a positive eigenvalue** (`fermion_eigenvalue`). If
`Δ α = μ α`, then `μ ⟨α, α⟩ = |δ α|² + |D α|²`, so `μ ≥ 0`, and `μ = 0` makes `α` harmonic.

**A connection only shifts the weight** (`mem_of_harmonic_connection`). The proof never uses
`d² = 0`, so `d` can be a covariant derivative. If `L` is then `n + k` on weight `n`, every harmonic
form has weight `-k`.

The maps are only additive, and `R` is any commutative ordered ring. The hypotheses hold on a circle
with any weight (`circle_example`).
-/

set_option autoImplicit false

namespace HarmonicOfContactPair

variable {R M : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  [AddCommGroup M] [Module R M]

/-- A positive definite symmetric pairing. -/
structure IsPositivePairing (B : M →+ M →+ R) : Prop where
  symm : ∀ x y, B x y = B y x
  smul : ∀ (r : R) x y, B (r • x) y = r * B x y
  nonneg : ∀ x, 0 ≤ B x x
  definite : ∀ x, B x x = 0 → x = 0

/-- The data of a contact pair: `d`, contraction `ι` with the Reeb generator and exterior product
`θ` with the contact form. -/
structure IsContactPair (ι θ : M →+ M) : Prop where
  contract_sq : ∀ x, ι (ι x) = 0
  wedge_sq : ∀ x, θ (θ x) = 0
  contract_wedge : ∀ x, ι (θ x) + θ (ι x) = x

variable {B : M →+ M →+ R} {d ι θ D δ : M →+ M} {a : R}

/-- For a positive pairing, a harmonic element is closed and coclosed. -/
theorem closed_coclosed (hB : IsPositivePairing B) (hadj : ∀ x y, B (D x) y = B x (δ y)) {α : M}
    (hα : D (δ α) + δ (D α) = 0) : D α = 0 ∧ δ α = 0 := by
  have h : B (D (δ α) + δ (D α)) α = 0 := by rw [hα, map_zero, AddMonoidHom.zero_apply]
  rw [map_add, AddMonoidHom.add_apply, hadj, hB.symm (δ (D α)) α, ← hadj α] at h
  have h1 := hB.nonneg (δ α)
  have h2 := hB.nonneg (D α)
  exact ⟨hB.definite _ (by linarith), hB.definite _ (by linarith)⟩

theorem IsContactPair.vertical_sq (hc : IsContactPair ι θ) (x : M) :
    θ (ι (θ (ι x))) = θ (ι x) := by
  have h := hc.contract_wedge (ι x)
  rw [hc.contract_sq, map_zero, add_zero] at h
  rw [h]

/-- The operator `a + (1 - a) θι` is positive for `a > 0`. -/
theorem eq_zero_of_scaled (hB : IsPositivePairing B) (hc : IsContactPair ι θ)
    (hP : ∀ x y, B (θ (ι x)) y = B x (θ (ι y))) (ha : 0 < a) {y : M}
    (h : B (a • y + (1 - a) • θ (ι y)) y = 0) : y = 0 := by
  have h1 : B (θ (ι y)) y = B (θ (ι y)) (θ (ι y)) := by
    rw [hP (y) (θ (ι y)), hc.vertical_sq, ← hP]
  have h2 : B (y - θ (ι y)) (y - θ (ι y)) = B y y - B (θ (ι y)) (θ (ι y)) := by
    simp only [map_sub, AddMonoidHom.sub_apply]
    rw [hB.symm y (θ (ι y)), h1]
    ring
  rw [map_add, AddMonoidHom.add_apply, hB.smul, hB.smul, h1] at h
  have h3 : a * B (y - θ (ι y)) (y - θ (ι y)) + B (θ (ι y)) (θ (ι y)) = 0 := by
    rw [h2]; linear_combination h
  have h4 := mul_nonneg ha.le (hB.nonneg (y - θ (ι y)))
  have h5 := hB.nonneg (θ (ι y))
  have h6 := hB.definite _ (show B (θ (ι y)) (θ (ι y)) = 0 by linarith)
  have h7 := hB.definite _ ((mul_eq_zero.1 (show a * B (y - θ (ι y)) (y - θ (ι y)) = 0 by
    linarith)).resolve_left ha.ne')
  rwa [h6, sub_zero] at h7

/-- **A `q`-harmonic form is invariant under the Reeb flow.** Here `D = a d + (1 - a) θιd`. -/
theorem lie_eq_zero_of_harmonic (hB : IsPositivePairing B) (hc : IsContactPair ι θ)
    (hP : ∀ x y, B (θ (ι x)) y = B x (θ (ι y))) (ha : 0 < a)
    (hD : ∀ x, D x = a • d x + (1 - a) • θ (ι (d x))) (hadj : ∀ x y, B (D x) y = B x (δ y))
    (hL : ∀ x, δ (d (ι x) + ι (d x)) = d (ι (δ x)) + ι (d (δ x))) {α : M}
    (hα : D (δ α) + δ (D α) = 0) : d (ι α) + ι (d α) = 0 := by
  obtain ⟨h1, h2⟩ := closed_coclosed hB hadj hα
  have hd : d α = 0 := eq_zero_of_scaled hB hc hP ha (by
    rw [← hD, h1, map_zero, AddMonoidHom.zero_apply])
  have h3 := hL α
  rw [h2] at h3
  simp only [hd, map_zero, add_zero] at h3 ⊢
  exact eq_zero_of_scaled hB hc hP ha (by rw [← hD, hadj, h3, map_zero])

/-- **A `q`-harmonic form is invariant under the Reeb flow.** Here `D = a d + (1 - a) θL`. -/
theorem lie_eq_zero_of_harmonic' (hB : IsPositivePairing B) (hc : IsContactPair ι θ)
    (hι : ∀ (r : R) x, ι (r • x) = r • ι x)
    (hD : ∀ x, D x = a • d x + (1 - a) • θ (d (ι x) + ι (d x)))
    (hadj : ∀ x y, B (D x) y = B x (δ y))
    (hL : ∀ x, δ (d (ι x) + ι (d x)) = d (ι (δ x)) + ι (d (δ x))) {α : M}
    (hα : D (δ α) + δ (D α) = 0) : d (ι α) + ι (d α) = 0 := by
  obtain ⟨h1, h2⟩ := closed_coclosed hB hadj hα
  have hcartan : D (ι α) + ι (D α) = d (ι α) + ι (d α) := by
    have h := hc.contract_wedge (d (ι α) + ι (d α))
    have h' : ι (d (ι α) + ι (d α)) = ι (d (ι α)) := by rw [map_add, hc.contract_sq, add_zero]
    rw [hD, hD, hc.contract_sq, map_zero, zero_add, map_add, hι, hι]
    rw [h'] at h
    calc _ = a • (d (ι α) + ι (d α)) +
        (1 - a) • (ι (θ (d (ι α) + ι (d α))) + θ (ι (d (ι α)))) := by
          simp only [smul_add]; abel
      _ = _ := by rw [h, ← add_smul, add_sub_cancel, one_smul]
  rw [h1, map_zero, add_zero] at hcartan
  have h3 := hL α
  rw [h2] at h3
  simp only [map_zero, add_zero] at h3
  refine hB.definite _ ?_
  nth_rw 1 [← hcartan]
  rw [hadj, h3, map_zero]

/-- **An element that `L` kills has weight `-k`**, if `L` is multiplication by `n + k` on the weight
space `𝒜 n`. -/
theorem mem_of_lie_eq_zero [IsAddTorsionFree M] (𝒜 : ℤ → AddSubgroup M)
    [DirectSum.Decomposition 𝒜] {L : M →+ M} (k : ℤ) (hw : ∀ n, ∀ x ∈ 𝒜 n, L x = (n + k) • x)
    {α : M} (hα : L α = 0) : α ∈ 𝒜 (-k) := by
  have h : ∀ (x : M) (n : ℤ), (DirectSum.decompose 𝒜 (L x) n : M) =
      (n + k) • (DirectSum.decompose 𝒜 x n : M) := by
    intro x n
    induction x using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => simp
    | @homogeneous i y =>
      rw [hw i y y.2]
      by_cases hi : i = n
      · subst hi
        rw [DirectSum.decompose_of_mem_same 𝒜 y.2,
          DirectSum.decompose_of_mem_same 𝒜 ((𝒜 i).zsmul_mem y.2 (i + k))]
      · rw [DirectSum.decompose_of_mem_ne 𝒜 y.2 hi,
          DirectSum.decompose_of_mem_ne 𝒜 ((𝒜 i).zsmul_mem y.2 (i + k)) hi, smul_zero]
    | add x y hx hy =>
      simp only [map_add, DirectSum.decompose_add, DirectSum.add_apply, AddSubgroup.coe_add,
        smul_add, hx, hy]
  have : HasUniqueDiv M := ⟨fun _ hn a b h => ((AddCommute.all a b).nsmul_right_inj hn).mp h⟩
  have h0 : DirectSum.decompose 𝒜 α = DirectSum.of (fun n => 𝒜 n) (-k)
      (DirectSum.decompose 𝒜 α (-k)) := by
    refine DFinsupp.ext fun n => ?_
    by_cases hn : n = -k
    · subst hn; rw [DirectSum.of_eq_same]
    · have h1 := h α n
      rw [hα, DirectSum.decompose_zero, DirectSum.zero_apply, ZeroMemClass.coe_zero] at h1
      rw [DirectSum.of_eq_of_ne (-k) n _ hn]
      exact Subtype.ext (zsmul_right_injective (show n + k ≠ 0 by omega)
        (h1.symm.trans (smul_zero _).symm))
  have h2 := congrArg (DirectSum.decompose 𝒜).symm h0
  rw [Equiv.symm_apply_apply, DirectSum.decompose_symm_of] at h2
  exact h2 ▸ SetLike.coe_mem _

/-- **There is no harmonic form of non-zero weight.** Every `q`-harmonic form has weight
zero. -/
theorem mem_zero_of_harmonic [IsAddTorsionFree M] (𝒜 : ℤ → AddSubgroup M)
    [DirectSum.Decomposition 𝒜] (hB : IsPositivePairing B) (hc : IsContactPair ι θ)
    (hP : ∀ x y, B (θ (ι x)) y = B x (θ (ι y))) (ha : 0 < a)
    (hD : ∀ x, D x = a • d x + (1 - a) • θ (ι (d x))) (hadj : ∀ x y, B (D x) y = B x (δ y))
    (hL : ∀ x, δ (d (ι x) + ι (d x)) = d (ι (δ x)) + ι (d (δ x)))
    (hw : ∀ n, ∀ x ∈ 𝒜 n, d (ι x) + ι (d x) = n • x) {α : M}
    (hα : D (δ α) + δ (D α) = 0) : α ∈ 𝒜 0 :=
  neg_zero (G := ℤ) ▸ mem_of_lie_eq_zero 𝒜 (L := d.comp ι + ι.comp d) 0
    (fun n x hx => by rw [add_zero]; exact hw n x hx)
    (lie_eq_zero_of_harmonic hB hc hP ha hD hadj hL hα)

/-- **The eigenvalues of `Dδ + δD` are not negative**, for every pair of adjoint operators. -/
theorem eigenvalue_nonneg (hB : IsPositivePairing B) (hadj : ∀ x y, B (D x) y = B x (δ y))
    {α : M} {μ : R} (hne : α ≠ 0) (hα : D (δ α) + δ (D α) = μ • α) : 0 ≤ μ := by
  have hpos : 0 < B α α := (hB.nonneg α).lt_of_ne fun h => hne (hB.definite α h.symm)
  have h1 : B (δ α) (δ α) + B (D α) (D α) = μ * B α α := by
    have h3 : B (D (δ α)) α = B (δ α) (δ α) := hadj _ _
    have h4 : B (δ (D α)) α = B (D α) (D α) := by rw [hB.symm, ← hadj]
    rw [← hB.smul, ← hα, map_add, AddMonoidHom.add_apply, h3, h4]
  refine le_of_not_gt fun h => ?_
  have := mul_neg_of_neg_of_pos h hpos
  linarith [hB.nonneg (δ α), hB.nonneg (D α)]

/-- **The eigenvalue of a fermion is positive** (`prop:harmonic-forms-weight-zero`). Let `α ≠ 0` and
`Δ α = μ α`. Then `μ ≥ 0`; if `μ = 0` then `α` has weight zero; and if `α` has a part of non-zero
weight then `μ > 0`. -/
theorem fermion_eigenvalue [IsAddTorsionFree M] (𝒜 : ℤ → AddSubgroup M)
    [DirectSum.Decomposition 𝒜] (hB : IsPositivePairing B) (hc : IsContactPair ι θ)
    (hP : ∀ x y, B (θ (ι x)) y = B x (θ (ι y))) (ha : 0 < a)
    (hD : ∀ x, D x = a • d x + (1 - a) • θ (ι (d x))) (hadj : ∀ x y, B (D x) y = B x (δ y))
    (hL : ∀ x, δ (d (ι x) + ι (d x)) = d (ι (δ x)) + ι (d (δ x)))
    (hw : ∀ n, ∀ x ∈ 𝒜 n, d (ι x) + ι (d x) = n • x) {α : M} {μ : R} (hne : α ≠ 0)
    (hα : D (δ α) + δ (D α) = μ • α) :
    0 ≤ μ ∧ (μ = 0 → α ∈ 𝒜 0) ∧ (α ∉ 𝒜 0 → 0 < μ) := by
  have h0 : μ = 0 → α ∈ 𝒜 0 := fun h =>
    mem_zero_of_harmonic 𝒜 hB hc hP ha hD hadj hL hw (by rw [hα, h, zero_smul])
  refine ⟨eigenvalue_nonneg hB hadj hne hα, h0, fun h => ?_⟩
  exact (eigenvalue_nonneg hB hadj hne hα).lt_of_ne fun h1 => h (h0 h1.symm)

/-- **A connection only shifts the weight.** Replace `d` by a covariant derivative `d` for which
`dι + ιd` is `n + k` on the weight space `𝒜 n`. Then every harmonic form has the one weight `-k`. -/
theorem mem_of_harmonic_connection [IsAddTorsionFree M] (𝒜 : ℤ → AddSubgroup M)
    [DirectSum.Decomposition 𝒜] (hB : IsPositivePairing B) (hc : IsContactPair ι θ)
    (hP : ∀ x y, B (θ (ι x)) y = B x (θ (ι y))) (ha : 0 < a)
    (hD : ∀ x, D x = a • d x + (1 - a) • θ (ι (d x))) (hadj : ∀ x y, B (D x) y = B x (δ y))
    (hL : ∀ x, δ (d (ι x) + ι (d x)) = d (ι (δ x)) + ι (d (δ x))) (k : ℤ)
    (hw : ∀ n, ∀ x ∈ 𝒜 n, d (ι x) + ι (d x) = (n + k) • x) {α : M}
    (hα : D (δ α) + δ (D α) = 0) : α ∈ 𝒜 (-k) := by
  exact mem_of_lie_eq_zero 𝒜 (L := d.comp ι + ι.comp d) k hw
    (lie_eq_zero_of_harmonic hB hc hP ha hD hadj hL hα)

/-- The hypotheses hold on the circle: the forms `f + g θ` of weight `n`, with `d f = n f θ`. Every
`a` is allowed, since a circle has no horizontal direction. -/
theorem circle_example (n a : R) : ∃ (B : R × R →+ R × R →+ R) (d ι θ δ : R × R →+ R × R),
    IsPositivePairing B ∧ IsContactPair ι θ ∧ (∀ x y, B (θ (ι x)) y = B x (θ (ι y))) ∧
    (∀ x y, B (a • d x + (1 - a) • θ (ι (d x))) y = B x (δ y)) ∧
    (∀ x, δ (d (ι x) + ι (d x)) = d (ι (δ x)) + ι (d (δ x))) ∧
    ∀ x, d (ι x) + ι (d x) = n • x := by
  let i₁ := AddMonoidHom.inl R R
  let i₂ := AddMonoidHom.inr R R
  let p₁ := AddMonoidHom.fst R R
  let p₂ := AddMonoidHom.snd R R
  let μ := AddMonoidHom.mulLeft n
  refine ⟨AddMonoidHom.mk' (fun x => AddMonoidHom.mk' (fun y => x.1 * y.1 + x.2 * y.2) ?_) ?_,
    i₂.comp (μ.comp p₁), i₁.comp p₂, i₂.comp p₁, i₁.comp (μ.comp p₂), ⟨?_, ?_, ?_, ?_⟩,
    ⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro y z; simp only [Prod.fst_add, Prod.snd_add]; ring
  · intro x z
    refine AddMonoidHom.ext fun y => ?_
    simp only [AddMonoidHom.mk'_apply, AddMonoidHom.add_apply, Prod.fst_add, Prod.snd_add]
    ring
  · intro x y; simp [mul_comm]
  · intro r x y; simp [mul_add, mul_assoc]
  · intro x; simpa using add_nonneg (mul_self_nonneg x.1) (mul_self_nonneg x.2)
  · intro x hx
    have h1 := mul_self_nonneg x.1
    have h2 := mul_self_nonneg x.2
    have hx' : x.1 * x.1 + x.2 * x.2 = 0 := hx
    exact Prod.ext (mul_self_eq_zero.1 (by linarith)) (mul_self_eq_zero.1 (by linarith))
  · intro x; simp [i₁, p₂]
  · intro x; simp [i₂, p₁]
  · intro x; simp [i₁, i₂, p₁, p₂]
  · intro x y; simp [i₁, i₂, p₁, p₂]
  · intro x y; simp [i₁, i₂, p₁, p₂, μ]; ring
  · intro x; simp [i₁, i₂, p₁, p₂, μ]
  · intro x; simp [i₁, i₂, p₁, p₂, μ]; rfl

end HarmonicOfContactPair
