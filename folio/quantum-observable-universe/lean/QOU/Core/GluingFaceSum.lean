import QOU.Core.GluingFlags
import Mathlib.Data.Prod.Lex
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The sum of the terms of the faces of a gluing

A term `Φ` of the faces of the tetrahedra, with values in an abelian group, may change its sign up to a fixed element `κ` when the order of the
vertices changes, and may change by an element `X` of order two when one goes through the face. Then the signed sum over all faces is the
sum of the elements `X` over the glued pairs and a multiple of `κ` that depends on the gluing only.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §4.
-/

set_option autoImplicit false

namespace QOU.Core.GluingFlags

open QOU.Core.IdealGluingCombinatorics Equiv Finset

variable {n : ℕ} {G : Gluing n}

/-- The vertices of the face opposite `k` in increasing order, then `k`. -/
def facePerm : Fin 4 → Perm (Fin 4)
  | 0 => swap 0 1 * swap 1 2 * swap 2 3
  | 1 => swap 1 2 * swap 2 3
  | 2 => swap 2 3
  | 3 => 1

/-- One face of each glued pair. -/
def faceRep (G : Gluing n) : Finset (Fin n × Fin 4) := univ.filter fun f => toLex f < toLex (G.partner f.1 f.2)

theorem sum_faceRep (h : G.WellFormed) {M : Type*} [AddCommMonoid M] (θ : Fin n × Fin 4 → M) :
    ∑ f, θ f = ∑ f ∈ faceRep G, (θ f + θ (G.partner f.1 f.2)) := by
  rw [sum_add_distrib, ← sum_filter_add_sum_filter_not univ fun f : Fin n × Fin 4 => toLex f < toLex (G.partner f.1 f.2)]
  congr 1
  have hp : ∀ f : Fin n × Fin 4, G.partner (G.partner f.1 f.2).1 (G.partner f.1 f.2).2 = f := fun f => h.2.1 f.1 f.2
  refine (sum_bij (fun f _ => G.partner f.1 f.2) (fun f hf => ?_) (fun a _ b _ e => ?_) (fun f hf => ⟨G.partner f.1 f.2, ?_, hp f⟩) fun f _ => rfl).symm
  · simp only [faceRep, mem_filter, mem_univ, true_and] at hf ⊢
    rw [hp]
    exact hf.asymm
  · exact (hp a).symm.trans ((congrArg (fun f => G.partner f.1 f.2) e).trans (hp b))
  · simp only [faceRep, mem_filter, mem_univ, true_and] at hf ⊢
    rw [hp]
    exact lt_of_le_of_ne (not_lt.1 hf) fun e => h.1 f.1 f.2 (toLex.injective e)

/-- **The order of the vertices of a face.** -/
theorem exists_order_defect : ∃ r : Perm (Fin 4) → ℤ, ∀ {M : Type} [AddCommGroup M] {κ : M} {Φ : Fin 4 → Fin 4 → Fin 4 → Fin 4 → M},
    (∀ σ : Perm (Fin 4), Φ (σ 1) (σ 0) (σ 2) (σ 3) = -Φ (σ 0) (σ 1) (σ 2) (σ 3)) →
    (∀ σ : Perm (Fin 4), Φ (σ 0) (σ 2) (σ 1) (σ 3) = -Φ (σ 0) (σ 1) (σ 2) (σ 3) + κ) → ∀ σ : Perm (Fin 4),
      (Perm.sign σ : ℤ) • Φ (σ 0) (σ 1) (σ 2) (σ 3) = (Perm.sign (facePerm (σ 3)) : ℤ) •
        Φ (facePerm (σ 3) 0) (facePerm (σ 3) 1) (facePerm (σ 3) 2) (σ 3) + r σ • κ := by
  have key : ∀ σ : Perm (Fin 4), facePerm (σ 3) 3 = σ 3 ∧ (σ = facePerm (σ 3) ∨ σ = facePerm (σ 3) * swap 0 1 ∨ σ = facePerm (σ 3) * swap 1 2 ∨
      σ = facePerm (σ 3) * swap 1 2 * swap 0 1 ∨ σ = facePerm (σ 3) * swap 0 1 * swap 1 2 ∨ σ = facePerm (σ 3) * swap 0 1 * swap 1 2 * swap 0 1) := by
    decide
  have s1 : ∀ τ : Perm (Fin 4), (Perm.sign (τ * swap 0 1) : ℤ) = -Perm.sign τ := fun τ => by simp [Perm.sign_mul]
  have s2 : ∀ τ : Perm (Fin 4), (Perm.sign (τ * swap 1 2) : ℤ) = -Perm.sign τ := fun τ => by simp [Perm.sign_mul]
  have k1 : ∀ {M : Type} [AddCommGroup M] {Φ : Fin 4 → Fin 4 → Fin 4 → Fin 4 → M},
      (∀ σ : Perm (Fin 4), Φ (σ 1) (σ 0) (σ 2) (σ 3) = -Φ (σ 0) (σ 1) (σ 2) (σ 3)) → ∀ τ : Perm (Fin 4),
      (fun σ : Perm (Fin 4) => (Perm.sign σ : ℤ) • Φ (σ 0) (σ 1) (σ 2) (σ 3)) (τ * swap 0 1) =
        (fun σ : Perm (Fin 4) => (Perm.sign σ : ℤ) • Φ (σ 0) (σ 1) (σ 2) (σ 3)) τ := fun h τ => by
    dsimp only
    rw [s1]
    simp only [Perm.mul_apply, swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne (show (2 : Fin 4) ≠ 0 by decide) (show (2 : Fin 4) ≠ 1 by decide),
      swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 0 by decide) (show (3 : Fin 4) ≠ 1 by decide)]
    rw [h, smul_neg, neg_smul, neg_neg]
  have k2 : ∀ {M : Type} [AddCommGroup M] {κ : M} {Φ : Fin 4 → Fin 4 → Fin 4 → Fin 4 → M},
      (∀ σ : Perm (Fin 4), Φ (σ 0) (σ 2) (σ 1) (σ 3) = -Φ (σ 0) (σ 1) (σ 2) (σ 3) + κ) → ∀ τ : Perm (Fin 4),
      (fun σ : Perm (Fin 4) => (Perm.sign σ : ℤ) • Φ (σ 0) (σ 1) (σ 2) (σ 3)) (τ * swap 1 2) =
        (fun σ : Perm (Fin 4) => (Perm.sign σ : ℤ) • Φ (σ 0) (σ 1) (σ 2) (σ 3)) τ + (-Perm.sign τ : ℤ) • κ := fun h τ => by
    dsimp only
    rw [s2]
    simp only [Perm.mul_apply, swap_apply_left, swap_apply_right, swap_apply_of_ne_of_ne (show (0 : Fin 4) ≠ 1 by decide) (show (0 : Fin 4) ≠ 2 by decide),
      swap_apply_of_ne_of_ne (show (3 : Fin 4) ≠ 1 by decide) (show (3 : Fin 4) ≠ 2 by decide)]
    rw [h, smul_add, smul_neg, neg_smul, neg_neg]
  have main : ∀ σ : Perm (Fin 4), ∃ r : ℤ, ∀ {M : Type} [AddCommGroup M] {κ : M} {Φ : Fin 4 → Fin 4 → Fin 4 → Fin 4 → M},
      (∀ σ : Perm (Fin 4), Φ (σ 1) (σ 0) (σ 2) (σ 3) = -Φ (σ 0) (σ 1) (σ 2) (σ 3)) →
      (∀ σ : Perm (Fin 4), Φ (σ 0) (σ 2) (σ 1) (σ 3) = -Φ (σ 0) (σ 1) (σ 2) (σ 3) + κ) →
      (fun σ : Perm (Fin 4) => (Perm.sign σ : ℤ) • Φ (σ 0) (σ 1) (σ 2) (σ 3)) σ =
        (fun σ : Perm (Fin 4) => (Perm.sign σ : ℤ) • Φ (σ 0) (σ 1) (σ 2) (σ 3)) (facePerm (σ 3)) + r • κ := fun σ => by
    generalize hτ : facePerm (σ 3) = τ
    have h := (key σ).2
    rw [hτ] at h
    rcases h with h | h | h | h | h | h
    · exact ⟨0, fun _ _ => by rw [h, zero_smul, add_zero]⟩
    · exact ⟨0, fun h1 _ => by rw [h, k1 h1, zero_smul, add_zero]⟩
    · exact ⟨_, fun _ h2 => by rw [h, k2 h2]⟩
    · exact ⟨_, fun h1 h2 => by rw [h, k1 h1, k2 h2]⟩
    · exact ⟨_, fun h1 h2 => by rw [h, k2 h2, k1 h1]⟩
    · exact ⟨_, fun h1 h2 => by rw [h, k1 h1, k2 h2, k1 h1]⟩
  choose r hr using main
  refine ⟨r, fun h1 h2 σ => (hr σ h1 h2).trans ?_⟩
  dsimp only
  rw [(key σ).1]

/-- **The signed sum over the faces.** The integer `C` depends on the gluing only. -/
theorem exists_sum_faces (h : G.WellFormed) : ∃ C : ℤ, ∀ {M : Type} [AddCommGroup M] {κ : M} {Φ : Fin n → Fin 4 → Fin 4 → Fin 4 → Fin 4 → M} {X : Fin n × Fin 4 → M},
    (∀ i, ∀ σ : Perm (Fin 4), Φ i (σ 1) (σ 0) (σ 2) (σ 3) = -Φ i (σ 0) (σ 1) (σ 2) (σ 3)) →
    (∀ i, ∀ σ : Perm (Fin 4), Φ i (σ 0) (σ 2) (σ 1) (σ 3) = -Φ i (σ 0) (σ 1) (σ 2) (σ 3) + κ) →
    (∀ f, X f + X f = 0) →
    (∀ i, ∀ σ : Perm (Fin 4), Φ (G.partner i (σ 3)).1 (G.perm i (σ 3) (σ 0)) (G.perm i (σ 3) (σ 1)) (G.perm i (σ 3) (σ 2)) (G.perm i (σ 3) (σ 3)) =
      Φ i (σ 0) (σ 1) (σ 2) (σ 3) + X (i, σ 3)) →
    ∑ i, (Φ i 0 1 2 3 - Φ i 0 1 3 2 + Φ i 0 2 3 1 - Φ i 1 2 3 0) = ∑ f ∈ faceRep G, X f + C • κ := by
  obtain ⟨r, hr⟩ := exists_order_defect
  refine ⟨∑ f ∈ faceRep G, -r (permEquiv h f.1 f.2 * facePerm f.2), fun {M} _ {κ Φ X} h1 h2 hX hg => ?_⟩
  let θ : Fin n × Fin 4 → M := fun f => (Perm.sign (facePerm f.2) : ℤ) • Φ f.1 (facePerm f.2 0) (facePerm f.2 1) (facePerm f.2 2) f.2
  have e : ∀ i, Φ i 0 1 2 3 - Φ i 0 1 3 2 + Φ i 0 2 3 1 - Φ i 1 2 3 0 = ∑ k, θ (i, k) := fun i => by
    have p0 : (Perm.sign (facePerm 0) : ℤ) = -1 ∧ facePerm 0 0 = 1 ∧ facePerm 0 1 = 2 ∧ facePerm 0 2 = 3 := by decide
    have p1 : (Perm.sign (facePerm 1) : ℤ) = 1 ∧ facePerm 1 0 = 0 ∧ facePerm 1 1 = 2 ∧ facePerm 1 2 = 3 := by decide
    have p2 : (Perm.sign (facePerm 2) : ℤ) = -1 ∧ facePerm 2 0 = 0 ∧ facePerm 2 1 = 1 ∧ facePerm 2 2 = 3 := by decide
    have p3 : (Perm.sign (facePerm 3) : ℤ) = 1 ∧ facePerm 3 0 = 0 ∧ facePerm 3 1 = 1 ∧ facePerm 3 2 = 2 := by decide
    rw [Fin.sum_univ_four]
    simp only [θ, p0, p1, p2, p3]
    module
  have h3 : ∀ k, facePerm k 3 = k := by decide
  rw [sum_congr rfl fun i _ => e i, ← Fintype.sum_prod_type (f := θ), sum_faceRep h θ, sum_smul, ← sum_add_distrib]
  refine sum_congr rfl fun f _ => ?_
  obtain ⟨i, k⟩ := f
  have a := hg i (facePerm k)
  have b := hr (h1 (G.partner i k).1) (h2 (G.partner i k).1) (permEquiv h i k * facePerm k)
  have c : (permEquiv h i k * facePerm k) 3 = (G.partner i k).2 := by
    show G.perm i k (facePerm k 3) = _
    rw [h3, h.2.2.1]
  have s : (Perm.sign (permEquiv h i k * facePerm k) : ℤ) = -Perm.sign (facePerm k) := by
    have : Perm.sign (permEquiv h i k) = -1 := GluingPermSign.sign_eq_neg_one_of_inversions _ (h.2.2.2.2 i k)
    simp [Perm.sign_mul, this]
  rw [c, s] at b
  rw [h3] at a
  have d : ∀ j, (permEquiv h i k * facePerm k) j = G.perm i k (facePerm k j) := fun _ => rfl
  rw [d, d, d, ← c, d, h3, a] at b
  have hs := hX (i, k)
  rw [h.2.2.1] at b
  simp only [θ]
  rw [eq_sub_of_add_eq b.symm]
  rcases Int.units_eq_one_or (Perm.sign (facePerm k)) with q | q
  · rw [q]
    linear_combination (norm := (push_cast; module)) (-1 : ℤ) • hs
  · rw [q]
    push_cast
    module

end QOU.Core.GluingFlags
