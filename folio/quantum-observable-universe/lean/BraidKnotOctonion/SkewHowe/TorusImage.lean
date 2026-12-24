import BraidKnotOctonion.SkewHowe.DegreeAction
import BraidKnotOctonion.QuantumGLNotRootOfUnity

/-!
# The Cartan elements that the quantum groups need

On `(L^n)^{⊗K}` over a field, for `q` not a root of unity, the operators `K_i` of `U_q(sl_n)` already
generate every diagonal operator `e_x ↦ (∏ c(x_k)) e_x` (`cartanEnd_mem_sl`), and so do the `L_p` of
`U_q(gl_n)` (`cartanEnd_mem_gl`): the eigenvalues of the `K_i` give the differences of the letter
counts of `x`, and the counts add up to `K`. So both have the same image as the algebra `uqImage` of
Schur–Weyl duality.
-/

namespace QOU.SkewHowe

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing MathlibExt.QuantumExterior GenericParameter

section Interpolation

variable {L X : Type*} [CommRing L]

/-- **Interpolation**: over a field, a function on a finite set that is constant wherever all
functions of `S` agree lies in the algebra that `S` generates. -/
theorem mem_adjoin_of_separates (hL : IsField L) [Fintype X] (S : Set (X → L)) (f : X → L)
    (hf : ∀ x y, (∀ g ∈ S, g x = g y) → f x = f y) : f ∈ Algebra.adjoin L S := by
  letI := hL.toField
  have hA : ∀ a ∈ Algebra.adjoin L S, ∀ x y, (∀ g ∈ S, g x = g y) → a x = a y := by
    intro a ha x y hxy
    induction ha using Algebra.adjoin_induction with
    | mem g hg => exact hxy g hg
    | algebraMap r => rfl
    | add a b _ _ h1 h2 => rw [Pi.add_apply, Pi.add_apply, h1, h2]
    | mul a b _ _ h1 h2 => rw [Pi.mul_apply, Pi.mul_apply, h1, h2]
  have hsep : ∀ x y, (∃ g ∈ S, g x ≠ g y) → ∃ h ∈ Algebra.adjoin L S, h x = 1 ∧ h y = 0 := by
    rintro x y ⟨g, hg, hne⟩
    refine ⟨(g x - g y)⁻¹ • (g - algebraMap L _ (g y)), Subalgebra.smul_mem _
      (Subalgebra.sub_mem _ (Algebra.subset_adjoin hg) (Subalgebra.algebraMap_mem _ _)) _, ?_, ?_⟩
    · change (g x - g y)⁻¹ * (g x - g y) = 1
      exact inv_mul_cancel₀ (sub_ne_zero.2 hne)
    · change (g x - g y)⁻¹ * (g y - g y) = 0
      rw [sub_self, mul_zero]
  have hbump : ∀ (x : X) (T : Finset X), ∃ h ∈ Algebra.adjoin L S, h x = 1 ∧
      ∀ y ∈ T, (∃ g ∈ S, g x ≠ g y) → h y = 0 := by
    intro x T
    induction T using Finset.cons_induction with
    | empty => exact ⟨1, Subalgebra.one_mem _, rfl, by simp⟩
    | cons z T _ ih =>
      obtain ⟨h, hh, h1, h0⟩ := ih
      by_cases hz : ∃ g ∈ S, g x ≠ g z
      · obtain ⟨k, hk, k1, k0⟩ := hsep x z hz
        refine ⟨h * k, Subalgebra.mul_mem _ hh hk, by simp [h1, k1], fun y hy hs => ?_⟩
        rcases Finset.mem_cons.1 hy with rfl | hy
        · simp [k0]
        · simp [h0 y hy hs]
      · refine ⟨h, hh, h1, fun y hy hs => ?_⟩
        rcases Finset.mem_cons.1 hy with rfl | hy
        · exact absurd hs hz
        · exact h0 y hy hs
  have key : ∀ T : Finset X, ∃ a ∈ Algebra.adjoin L S, ∀ x ∈ T, a x = f x := by
    intro T
    induction T using Finset.cons_induction with
    | empty => exact ⟨0, Subalgebra.zero_mem _, by simp⟩
    | cons z T _ ih =>
      obtain ⟨a, ha, h⟩ := ih
      obtain ⟨b, hb, b1, b0⟩ := hbump z T
      refine ⟨a + (f z - a z) • b, Subalgebra.add_mem _ ha (Subalgebra.smul_mem _ hb _), ?_⟩
      intro x hx
      change a x + (f z - a z) * b x = f x
      rcases Finset.mem_cons.1 hx with rfl | hx
      · rw [b1]; ring
      · by_cases hs : ∃ g ∈ S, g z ≠ g x
        · rw [b0 x hx hs, mul_zero, add_zero, h x hx]
        · push_neg at hs
          rw [hA a ha z x hs, hf z x hs, h x hx, sub_self, zero_mul, add_zero]
  obtain ⟨a, ha, h⟩ := key Finset.univ
  rwa [show f = a from funext fun x => (h x (Finset.mem_univ x)).symm]

end Interpolation

variable {L : Type*} [CommRing L] {n K : ℕ}

/-- Multiplication by a function of the word. -/
def diagOp : ((Fin K → Fin n) → L) →ₐ[L] Module.End L (Tensor L n K) :=
  Algebra.lmul L ((Fin K → Fin n) → L)

theorem cartanEnd_eq (c : Fin n → L) : cartanEnd (n := K) c = diagOp fun x => ∏ k, c (x k) := rfl

/-- The number of letters `p` in a word. -/
def count (p : Fin n) (x : Fin K → Fin n) : ℕ := (Finset.univ.filter fun k => x k = p).card

theorem sum_count (x : Fin K → Fin n) : ∑ p, count p x = K := by
  have := Finset.card_eq_sum_card_fiberwise (f := x) (s := Finset.univ) (t := Finset.univ)
    (fun _ _ => Finset.mem_univ _)
  rw [Finset.card_univ, Fintype.card_fin] at this
  exact this.symm

theorem prod_eq_count {M : Type*} [CommMonoid M] (c : Fin n → M) (x : Fin K → Fin n) :
    ∏ k, c (x k) = ∏ p, c p ^ count p x := by
  rw [← Finset.prod_fiberwise (s := Finset.univ) (g := x)]
  refine Finset.prod_congr rfl fun p _ => ?_
  rw [Finset.prod_congr rfl (g := fun _ => c p) fun k hk => by rw [(Finset.mem_filter.1 hk).2],
    Finset.prod_const, count]

theorem cartanEnd_mem_of (hL : IsField L) {G : Set (Fin n → L)} (c : Fin n → L)
    (hG : ∀ x y : Fin K → Fin n, (∀ g ∈ G, ∏ k, g (x k) = ∏ k, g (y k)) → ∀ p, count p x = count p y) :
    cartanEnd (n := K) c ∈ Algebra.adjoin L (cartanEnd (n := K) '' G) := by
  have h := mem_adjoin_of_separates hL ((fun g (x : Fin K → Fin n) => ∏ k, g (x k)) '' G)
    (fun x => ∏ k, c (x k)) fun x y hxy => by
      change ∏ k, c (x k) = ∏ k, c (y k)
      rw [prod_eq_count, prod_eq_count]
      have := hG x y fun g hg => hxy _ ⟨g, hg, rfl⟩
      exact Finset.prod_congr rfl fun p _ => by rw [this p]
  have h' : diagOp (fun x : Fin K → Fin n => ∏ k, c (x k)) ∈
      (Algebra.adjoin L ((fun g (x : Fin K → Fin n) => ∏ k, g (x k)) '' G)).map diagOp :=
    ⟨_, h, rfl⟩
  rw [AlgHom.map_adjoin, Set.image_image] at h'
  exact h'

variable (q : Lˣ)

/-- The weights of the `L_p`: `q` on the letter `p`. -/
def glWt (p x : Fin n) : L := if x = p then q else 1

theorem prod_glWt (p : Fin n) (x : Fin K → Fin n) : ∏ k, glWt q p (x k) = (q : L) ^ count p x := by
  unfold glWt
  rw [Finset.prod_ite, Finset.prod_const, Finset.prod_const_one, mul_one, count]

theorem cartanEnd_mem_gl (hL : IsField L) (hq : ∀ k : ℕ, 0 < k → (q : L) ^ k ≠ 1) (c : Fin n → L) :
    cartanEnd (n := K) c ∈ Algebra.adjoin L (cartanEnd (n := K) '' Set.range (glWt q)) := by
  letI := hL.toField
  refine cartanEnd_mem_of hL c fun x y h p => ?_
  have := h _ ⟨p, rfl⟩
  rw [prod_glWt, prod_glWt] at this
  exact GenericParameter.pow_left_injective (K := L) q.ne_zero hq this

theorem prod_move_wt (μ : Move n) (x : Fin K → Fin n) : (∏ k, μ.wt q (x k)) * (q : L) ^ count μ.j x
    = (q : L) ^ count μ.i x := by
  have hne : μ.i ≠ μ.j := fun h => by have := μ.succ; rw [h] at this; omega
  have e : ∀ y, μ.wt q y * glWt q μ.j y = glWt q μ.i y := fun y => by
    unfold Move.wt MathlibExt.QuantumExterior.wt glWt
    by_cases h1 : y = μ.j
    · rw [if_pos h1, if_pos h1, if_neg (by rw [h1]; exact hne.symm), q.inv_mul]
    · rw [if_neg h1, if_neg h1, mul_one]
  rw [← prod_glWt, ← prod_glWt, ← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl fun k _ => e _

/-- Equal differences of neighbours and equal sums give equal families. -/
theorem eq_of_differences {a b : Fin n → ℕ} (hs : ∑ p, a p = ∑ p, b p)
    (hd : ∀ i j : Fin n, (j : ℕ) = i + 1 → a i + b j = b i + a j) : a = b := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact funext fun p => p.elim0
  have h0 : ∀ (k : ℕ) (hk : k < n), a ⟨k, hk⟩ + b ⟨0, hn⟩ = b ⟨k, hk⟩ + a ⟨0, hn⟩ := by
    intro k
    induction k with
    | zero => intro hk; omega
    | succ k ih =>
      intro hk
      have h1 := ih (by omega)
      have h2 := hd ⟨k, by omega⟩ ⟨k + 1, hk⟩ rfl
      omega
  have h1 : ∑ p, (a p + b ⟨0, hn⟩) = ∑ p, (b p + a ⟨0, hn⟩) :=
    Finset.sum_congr rfl fun p _ => h0 p p.2
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, hs, Finset.sum_const, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, smul_eq_mul, smul_eq_mul] at h1
  have h2 : b ⟨0, hn⟩ = a ⟨0, hn⟩ := Nat.eq_of_mul_eq_mul_left hn (by omega)
  funext p
  have := h0 p p.2
  change a p + _ = b p + _ at this
  omega

theorem cartanEnd_mem_sl (hL : IsField L) (hq : ∀ k : ℕ, 0 < k → (q : L) ^ k ≠ 1) (c : Fin n → L) :
    cartanEnd (n := K) c ∈
      Algebra.adjoin L (cartanEnd (n := K) '' Set.range fun μ : Move n => μ.wt q) := by
  letI := hL.toField
  refine cartanEnd_mem_of hL c fun x y h => congrFun (eq_of_differences ?_ fun i j hij => ?_)
  · rw [sum_count, sum_count]
  · let μ : Move n := ⟨i, j, i, j, hij, Or.inl ⟨rfl, rfl⟩⟩
    have h1 := h _ ⟨μ, rfl⟩
    have hx := prod_move_wt q μ x
    have hy := prod_move_wt q μ y
    refine GenericParameter.pow_left_injective (K := L) q.ne_zero hq ?_
    change (q : L) ^ (count i x + count j y) = (q : L) ^ (count i y + count j x)
    rw [pow_add, pow_add]
    change _ = (q : L) ^ count i x at hx
    change _ = (q : L) ^ count i y at hy
    rw [← hx, ← hy]
    simp only at h1
    rw [h1]
    ring

end QOU.SkewHowe
