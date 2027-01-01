import MathlibExt.OrbitChainsMatching
import QOU.Core.IdealGluingCombinatorics

/-!
# Every cycle of ideal tetrahedra is a gluing

A group `Γ` acts on a set `S` of ideal vertices. Let `c i` be finitely many tetrahedra with four different vertices in `S`, whose boundary vanishes modulo
translates and signed permutations. If no element of `Γ` except `1` permutes three vertices, then the faces of the tetrahedra are glued in pairs by
elements of `Γ`, and the gluing is oriented (`exists_gluing_of_cycle`).
-/

set_option autoImplicit false

namespace QOU.Core.IdealGluingCombinatorics

open MathlibExt.OrbitChains Finsupp Equiv

/-- An odd relation between two faces gives an odd map of the vertices of the tetrahedra. -/
private theorem inversions_insertNth : ∀ (k k' : Fin 4) (ρ : Perm (Fin 3)), (-1 : ℤˣ) ^ (k' : ℕ) = -(Perm.sign ρ * (-1) ^ (k : ℕ)) →
    inversions (k.insertNth (α := fun _ => Fin 4) k' (k'.succAbove ∘ ⇑(ρ⁻¹))) % 2 = 1 := by decide

/-- **Every cycle of ideal tetrahedra is an oriented gluing.** -/
theorem exists_gluing_of_cycle {R : Type} [CommRing R] [CharZero R] {Γ S : Type} [Group Γ] [MulAction Γ S] {n : ℕ} {c : Fin n → Fin 4 → S}
    (hc : ∀ i, Function.Injective (c i)) (H : ∀ (γ : Γ) (s : Fin 3 → S) (π : Perm (Fin 3)), Function.Injective s → γ • s = s ∘ π → γ = 1)
    (hz : d R S 3 (∑ i, single (c i) 1) ∈ rel R Γ S 3) :
    ∃ (G : Gluing n) (γ : Fin n → Fin 4 → Γ), G.WellFormed ∧ ∀ i k a, a ≠ k → c (G.partner i k).1 (G.perm i k a) = γ i k • c i a := by
  let t : Fin n × Fin 4 → Fin 3 → S := fun f => c f.1 ∘ f.2.succAbove
  have ht : ∀ f, Function.Injective (t f) := fun f => (hc f.1).comp Fin.succAbove_right_injective
  have H1 : ∀ f (g : Γ) (π : Perm (Fin 3)), g • t f = t f ∘ π → g = 1 ∧ π = 1 := fun f g π h => by
    have h1 := H g (t f) π (ht f) h
    refine ⟨h1, Equiv.ext fun j => ht f ?_⟩
    have h2 := congrFun h j
    rw [h1, one_smul] at h2
    exact h2.symm
  have hsum : d R S 3 (∑ i, single (c i) 1) = ∑ f, single (t f) ((((-1 : ℤˣ) ^ (f.2 : ℕ) : ℤˣ) : ℤ) : R) := by
    rw [map_sum, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [d_single, dS]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [smul_single, smul_eq_mul, mul_one]
    push_cast
    rfl
  rw [hsum] at hz
  obtain ⟨σ, h1, h2⟩ := exists_matching ht (fun f => (-1 : ℤˣ) ^ (f.2 : ℕ)) (fun f g π h => (H1 f g π h).2) hz
  choose g π h3 h4 using h2
  -- the element and the permutation of the inverse gluing
  have h5 : ∀ f, π f * π (σ f) = 1 := fun f => by
    refine (H1 f (g (σ f) * g f)⁻¹ (π f * π (σ f)) (funext fun j => ?_)).2
    have e1 := congrFun (h3 (σ f)) j
    have e2 := congrFun (h3 f) (π (σ f) j)
    rw [h1] at e1
    change t f j = g (σ f) • t (σ f) (π (σ f) j) at e1
    change _ = g f • t f (π f (π (σ f) j)) at e2
    show (g (σ f) * g f)⁻¹ • t f j = t f (π f (π (σ f) j))
    rw [e1, e2, ← mul_smul (g (σ f)), inv_smul_smul]
  refine ⟨⟨fun i k => σ (i, k), fun i k => k.insertNth (α := fun _ => Fin 4) (σ (i, k)).2 ((σ (i, k)).2.succAbove ∘ ⇑((π (i, k))⁻¹))⟩, fun i k => g (i, k),
    ⟨fun i k h => ?_, fun i k => h1 (i, k), fun i k => Fin.insertNth_apply_same (α := fun _ => Fin 4) _ _ _, fun i k m => ?_, fun i k => ?_⟩,
    fun i k a ha => ?_⟩
  · have e1 := h3 (i, k)
    have e2 := h4 (i, k)
    rw [show σ (i, k) = (i, k) from h] at e1 e2
    obtain ⟨-, e3⟩ := H1 (i, k) (g (i, k))⁻¹ (π (i, k)) (by conv_lhs => rw [e1, inv_smul_smul])
    rw [e3, map_one, one_mul] at e2
    obtain h | h := Int.units_eq_one_or ((-1 : ℤˣ) ^ (k : ℕ)) <;> exact absurd (by simpa only [h] using e2) (by decide)
  · show (σ (i, k)).2.insertNth (α := fun _ => Fin 4) (σ (σ (i, k))).2 ((σ (σ (i, k))).2.succAbove ∘ ⇑((π (σ (i, k)))⁻¹))
      (k.insertNth (α := fun _ => Fin 4) (σ (i, k)).2 ((σ (i, k)).2.succAbove ∘ ⇑((π (i, k))⁻¹)) m) = m
    rw [h1]
    refine Fin.succAboveCases k ?_ (fun j => ?_) m
    · rw [Fin.insertNth_apply_same, Fin.insertNth_apply_same]
    · rw [Fin.insertNth_apply_succAbove, Function.comp_apply, Fin.insertNth_apply_succAbove]
      show k.succAbove (((π (σ (i, k)))⁻¹ * (π (i, k))⁻¹) j) = _
      rw [← mul_inv_rev, h5, inv_one, Perm.one_apply]
  · exact inversions_insertNth k _ _ (h4 (i, k))
  · obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq ha
    show c (σ (i, k)).1 (k.insertNth (α := fun _ => Fin 4) (σ (i, k)).2 ((σ (i, k)).2.succAbove ∘ ⇑((π (i, k))⁻¹)) (k.succAbove j)) = _
    rw [Fin.insertNth_apply_succAbove]
    have e1 := congrFun (h3 (i, k)) ((π (i, k))⁻¹ j)
    change t (σ (i, k)) ((π (i, k))⁻¹ j) = g (i, k) • t (i, k) (π (i, k) ((π (i, k))⁻¹ j)) at e1
    exact e1.trans (congrArg (g (i, k) • t (i, k) ·) ((π (i, k)).apply_symm_apply j))

end QOU.Core.IdealGluingCombinatorics
