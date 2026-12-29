import MathlibExt.OrbitCount
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Tactic.FinCases

set_option autoImplicit false

/-!
# The strand excess of a braid word

For a braid word on `n` strands whose closure has `c` components the excess is `e = n - c`.
Only the strand permutation enters. `excess` is the number of points minus the number of orbits;
it is a class function, additive over disjoint union, zero exactly on the identity, the least
number of transpositions with the given product, and it rises by one under each stabilisation.
So it depends on the strand count and is not an invariant of the closed link.

The cycle-count step for a transposition is taken from `MathlibExt.OrbitCount`.
-/

namespace QOU.PreTranscription.T2BraidStrandExcess

open Equiv Equiv.Perm OrbitCount

section Perm

variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

/-- Number of points minus number of orbits (fixed points are orbits). -/
def excess (σ : Perm α) : ℕ := Fintype.card α - orbitCount σ

theorem excess_eq_defect (σ : Perm α) : excess σ = orbitDefect σ := by
  have h := orbitDefect_le_card σ
  unfold excess orbitCount; omega

/-- `c + e = n`. -/
theorem orbitCount_add_excess (σ : Perm α) : orbitCount σ + excess σ = Fintype.card α := by
  have h := orbitDefect_le_card σ
  rw [excess_eq_defect]; unfold orbitCount; omega

/-- The excess is a class function. -/
theorem excess_conj (τ σ : Perm α) : excess (τ * σ * τ⁻¹) = excess σ := by
  simp only [excess_eq_defect, orbitDefect, cycleType_conj, card_support_conj]

/-- For any group acting through a homomorphism to permutations (the braid group, for instance)
conjugate elements have the same excess. -/
theorem excess_hom_conj {G : Type*} [Group G] (π : G →* Perm α) (g x : G) :
    excess (π (g * x * g⁻¹)) = excess (π x) := by
  rw [map_mul, map_mul, map_inv, excess_conj]

/-- The excess is zero exactly on the identity: `e = 0` is purity. -/
theorem excess_eq_zero_iff (σ : Perm α) : excess σ = 0 ↔ σ = 1 := by
  constructor
  · intro h
    by_contra hne
    obtain ⟨x, hx⟩ : ∃ x, σ x ≠ x := by
      by_contra hall
      exact hne (Equiv.ext fun x => by
        by_contra hx
        exact hall ⟨x, hx⟩)
    have hs := orbitDefect_swap_mul_of_sameCycle (σ := σ) (a := x) (b := σ x) (Ne.symm hx)
      ⟨1, by simp⟩
    rw [excess_eq_defect] at h
    omega
  · rintro rfl
    rw [excess_eq_defect, orbitDefect_one]

/-- A transposition of a fixed point with another point raises the excess by one. -/
theorem excess_swap_mul_of_fixed {σ : Perm α} {x a : α} (hx : σ x = x) (hax : x ≠ a) :
    excess (swap x a * σ) = excess σ + 1 := by
  rw [excess_eq_defect, excess_eq_defect]
  refine orbitDefect_swap_mul_of_not_sameCycle hax fun h => hax ?_
  obtain ⟨i, hi⟩ := h
  rw [← hi, zpow_apply_eq_self_of_apply_eq_self hx]

/-- The same with the transposition on the right. -/
theorem excess_mul_swap_of_fixed {σ : Perm α} {x a : α} (hx : σ x = x) (hax : x ≠ a) :
    excess (σ * swap x a) = excess σ + 1 := by
  rw [← excess_conj (swap x a) (σ * swap x a), swap_inv,
    ← excess_swap_mul_of_fixed hx hax]
  congr 1
  rw [mul_assoc, mul_assoc, swap_mul_self, mul_one]

/-- One transposition changes the excess by at most one. -/
theorem excess_swap_mul_le (σ : Perm α) (a b : α) :
    excess (swap a b * σ) ≤ excess σ + 1 := by
  rw [excess_eq_defect, excess_eq_defect]
  by_cases hab : a = b
  · subst hab
    rw [swap_self]
    exact Nat.le_succ_of_le (le_of_eq (by congr 1))
  by_cases h : σ.SameCycle a b
  · have := orbitDefect_swap_mul_of_sameCycle hab h; omega
  · exact le_of_eq (orbitDefect_swap_mul_of_not_sameCycle hab h)

/-- The product of a list of transpositions, given by pairs of points. -/
def swapProd (l : List (α × α)) : Perm α := (l.map fun p => swap p.1 p.2).prod

/-- The excess is at most the number of transpositions in any factorisation. -/
theorem excess_swapProd_le (l : List (α × α)) : excess (swapProd l) ≤ l.length := by
  induction l with
  | nil => exact le_of_eq ((excess_eq_zero_iff _).2 rfl)
  | cons p l ih =>
    have h := excess_swap_mul_le (swapProd l) p.1 p.2
    have he : swapProd (p :: l) = swap p.1 p.2 * swapProd l := by simp [swapProd]
    rw [he, List.length_cons]; omega

/-- The bound is attained, so the excess is the reflection length. -/
theorem exists_swapProd_eq (σ : Perm α) :
    ∃ l : List (α × α), swapProd l = σ ∧ l.length = excess σ := by
  induction hk : excess σ generalizing σ with
  | zero => exact ⟨[], by rw [(excess_eq_zero_iff σ).1 hk]; rfl, rfl⟩
  | succ k ih =>
    obtain ⟨x, hx⟩ : ∃ x, σ x ≠ x := by
      by_contra hall
      have h1 : σ = 1 := Equiv.ext fun x => by
        by_contra hx
        exact hall ⟨x, hx⟩
      rw [(excess_eq_zero_iff σ).2 h1] at hk
      exact absurd hk (by omega)
    have hs := orbitDefect_swap_mul_of_sameCycle (σ := σ) (a := x) (b := σ x) (Ne.symm hx)
      ⟨1, by simp⟩
    rw [← excess_eq_defect, ← excess_eq_defect] at hs
    obtain ⟨l, hl, hlen⟩ := ih (swap x (σ x) * σ) (by omega)
    refine ⟨(x, σ x) :: l, ?_, by rw [List.length_cons, hlen]⟩
    have he : swapProd ((x, σ x) :: l) = swap x (σ x) * swapProd l := by simp [swapProd]
    rw [he, hl, ← mul_assoc, swap_mul_self, one_mul]

/-- Adding untouched points does not change the excess. -/
theorem excess_viaFintypeEmbedding (σ : Perm α) (f : α ↪ β) :
    excess (σ.viaFintypeEmbedding f) = excess σ := by
  rw [excess_eq_defect, excess_eq_defect]
  unfold orbitDefect Equiv.Perm.viaFintypeEmbedding
  rw [card_support_extend_domain, cycleType_extendDomain]

/-- Additivity over disjoint union (side by side braids). -/
theorem excess_sumCongr (σ : Perm α) (τ : Perm β) :
    excess (Equiv.Perm.sumCongr σ τ) = excess σ + excess τ := by
  have h1 : Equiv.Perm.sumCongr σ (1 : Perm β) =
      σ.viaFintypeEmbedding (Function.Embedding.inl : α ↪ α ⊕ β) := by
    refine Equiv.ext fun x => ?_
    rcases x with a | b
    · exact (viaFintypeEmbedding_apply_image σ
        (Function.Embedding.inl : α ↪ α ⊕ β) a).symm
    · refine (viaFintypeEmbedding_apply_notMem_range σ
        (Function.Embedding.inl : α ↪ α ⊕ β) (b := Sum.inr b) ?_).symm
      rintro ⟨a, ha⟩; exact Sum.inl_ne_inr ha
  have h2 : Equiv.Perm.sumCongr (1 : Perm α) τ =
      τ.viaFintypeEmbedding (Function.Embedding.inr : β ↪ α ⊕ β) := by
    refine Equiv.ext fun x => ?_
    rcases x with a | b
    · refine (viaFintypeEmbedding_apply_notMem_range τ
        (Function.Embedding.inr : β ↪ α ⊕ β) (b := Sum.inl a) ?_).symm
      rintro ⟨b, hb⟩; exact Sum.inr_ne_inl hb
    · exact (viaFintypeEmbedding_apply_image τ
        (Function.Embedding.inr : β ↪ α ⊕ β) b).symm
  have hd : Perm.Disjoint (Equiv.Perm.sumCongr σ (1 : Perm β))
      (Equiv.Perm.sumCongr (1 : Perm α) τ) := by
    intro x
    rcases x with a | b
    · exact Or.inr rfl
    · exact Or.inl rfl
  have hm : Equiv.Perm.sumCongr σ τ = Equiv.Perm.sumCongr σ (1 : Perm β) * Equiv.Perm.sumCongr (1 : Perm α) τ := by
    ext x; rcases x with a | b <;> rfl
  rw [hm, excess_eq_defect, orbitDefect_mul_of_disjoint hd, ← excess_eq_defect,
    ← excess_eq_defect, h1, h2, excess_viaFintypeEmbedding, excess_viaFintypeEmbedding]

end Perm

/-! ## Braid words -/

/-- A braid word on `n + 1` strands: letters `(i, s)` for `σᵢ` (`s = true`) or its inverse. -/
abbrev Word (n : ℕ) := List (Fin n × Bool)

/-- The strand permutation; the sign of a crossing does not enter. -/
def wordPerm {n : ℕ} : Word n → Perm (Fin (n + 1))
  | [] => 1
  | l :: w => swap l.1.castSucc l.1.succ * wordPerm w

/-- The excess of a word: strands minus components of the closure. -/
def wordExcess {n : ℕ} (w : Word n) : ℕ := excess (wordPerm w)

theorem wordPerm_append {n : ℕ} (v w : Word n) :
    wordPerm (v ++ w) = wordPerm v * wordPerm w := by
  induction v with
  | nil => simp [wordPerm]
  | cons l v ih => simp only [List.cons_append, wordPerm, ih, mul_assoc]

/-- The excess is unchanged by cyclic rotation of the word. -/
theorem wordExcess_rotate {n : ℕ} (v w : Word n) :
    wordExcess (v ++ w) = wordExcess (w ++ v) := by
  unfold wordExcess
  rw [wordPerm_append, wordPerm_append, ← excess_conj (wordPerm w)]
  congr 1
  simp [mul_assoc]

/-- The same letters with one more strand on the right. -/
def widen {n : ℕ} (w : Word n) : Word (n + 1) := w.map fun l => (l.1.castSucc, l.2)

theorem wordPerm_widen_castSucc {n : ℕ} (w : Word n) (x : Fin (n + 1)) :
    wordPerm (widen w) x.castSucc = (wordPerm w x).castSucc := by
  induction w generalizing x with
  | nil => rfl
  | cons l w ih =>
    have h1 : wordPerm (widen (l :: w))
        = swap l.1.castSucc.castSucc l.1.castSucc.succ * wordPerm (widen w) := rfl
    have h2 : wordPerm (l :: w) = swap l.1.castSucc l.1.succ * wordPerm w := rfl
    rw [h1, h2, Perm.mul_apply, Perm.mul_apply, ih, Fin.succ_castSucc]
    exact ((Fin.castSucc_injective _).swap_apply _ _ _)

theorem wordPerm_widen_last {n : ℕ} (w : Word n) :
    wordPerm (widen w) (Fin.last (n + 1)) = Fin.last (n + 1) := by
  induction w with
  | nil => rfl
  | cons l w ih =>
    have h1 : wordPerm (widen (l :: w))
        = swap l.1.castSucc.castSucc l.1.castSucc.succ * wordPerm (widen w) := rfl
    rw [h1, Perm.mul_apply, ih, Fin.succ_castSucc]
    exact swap_apply_of_ne_of_ne (Fin.castSucc_lt_last _).ne' (Fin.castSucc_lt_last _).ne'

/-- A free extra strand does not change the excess. -/
theorem wordExcess_widen {n : ℕ} (w : Word n) : wordExcess (widen w) = wordExcess w := by
  have h : wordPerm (widen w) = (wordPerm w).viaFintypeEmbedding Fin.castSuccEmb := by
    ext x
    refine Fin.lastCases ?_ (fun i => ?_) x
    · rw [wordPerm_widen_last, viaFintypeEmbedding_apply_notMem_range]
      rintro ⟨i, hi⟩
      exact (Fin.castSucc_lt_last i).ne hi
    · rw [wordPerm_widen_castSucc]
      exact congrArg _ ((wordPerm w).viaFintypeEmbedding_apply_image
        Fin.castSuccEmb i).symm
  unfold wordExcess
  rw [h, excess_viaFintypeEmbedding]

/-- Markov stabilisation `β ↦ β σₙ^{±1}` on one more strand. -/
def stabilise {n : ℕ} (w : Word n) (s : Bool) : Word (n + 1) := widen w ++ [(Fin.last n, s)]

/-- **Stabilisation raises the excess by one**, for either sign. The closed link is the same,
so the excess is not a function of the closed link. -/
theorem wordExcess_stabilise {n : ℕ} (w : Word n) (s : Bool) :
    wordExcess (stabilise w s) = wordExcess w + 1 := by
  rw [← wordExcess_widen w]
  unfold wordExcess stabilise
  have h : wordPerm [((Fin.last n : Fin (n + 1)), s)]
      = swap (Fin.last (n + 1)) (Fin.last n).castSucc := by
    simp only [wordPerm, mul_one, Fin.succ_last]
    exact swap_comm _ _
  rw [wordPerm_append, h]
  exact excess_mul_swap_of_fixed (wordPerm_widen_last w) (Fin.castSucc_lt_last _).ne'

/-- The excess of a word is zero exactly when the word is pure. -/
theorem wordExcess_eq_zero_iff {n : ℕ} (w : Word n) : wordExcess w = 0 ↔ wordPerm w = 1 :=
  excess_eq_zero_iff _

/-- A quantity on words of all strand numbers that does not change under stabilisation is not
the excess. -/
theorem excess_not_markov_invariant (F : ∀ n : ℕ, Word n → ℕ)
    (hF : ∀ (n : ℕ) (w : Word n) (s : Bool), F (n + 1) (stabilise w s) = F n w) :
    ¬ ∀ (n : ℕ) (w : Word n), F n w = wordExcess w := by
  intro h
  have h1 := hF 0 [] true
  rw [h, h, wordExcess_stabilise] at h1
  omega

/-! ## The dictionary words -/

/-- `σ₀^m` on two strands. -/
def twist (m : ℕ) : Word 1 := List.replicate m (0, true)

/-- `σ₀^{2g}` is pure (mesons, `W`, `Z`, Higgs boson words). -/
theorem excess_twist_even (g : ℕ) : wordExcess (twist (2 * g)) = 0 := by
  rw [wordExcess_eq_zero_iff]
  induction g with
  | zero => rfl
  | succ g ih =>
    have h : twist (2 * (g + 1)) = [(0, true), (0, true)] ++ twist (2 * g) := rfl
    rw [h, wordPerm_append, ih, mul_one]
    decide

/-- `σ₀^{2g+1}` has excess one (the neutrino at `g = 0`; also `T(2,3)`, `T(2,5)`, `T(2,7)`,
`T(2,9)`). -/
theorem excess_twist_odd (g : ℕ) : wordExcess (twist (2 * g + 1)) = 1 := by
  have h0 : wordPerm (twist (2 * g)) = 1 := (wordExcess_eq_zero_iff _).1 (excess_twist_even g)
  have h : twist (2 * g + 1) = [(0, true)] ++ twist (2 * g) := rfl
  have h1 : wordPerm (twist (2 * g + 1)) = swap (0 : Fin 2) 1 * 1 := by
    rw [h, wordPerm_append, h0]; rfl
  unfold wordExcess
  rw [h1, excess_swap_mul_of_fixed rfl (by decide), (excess_eq_zero_iff _).2 rfl]

/-- The single-stabilised ladder `σ₀^{2g} σ₁^{±1}` has excess one, for every `g` and both signs
(electron class at `(1, +)`, muon at `(2, -)`, tau at `(3, -)`). -/
theorem excess_ladder (g : ℕ) (s : Bool) : wordExcess (stabilise (twist (2 * g)) s) = 1 := by
  rw [wordExcess_stabilise, excess_twist_even]

/-- The neutrino word `σ₀^{±1}` is the stabilisation of the one-strand identity. -/
theorem neutrino_eq_stabilise (s : Bool) :
    stabilise ([] : Word 0) s = [((0 : Fin 1), s)] := rfl

/-- The electron word `σ₀σ₁σ₀` is a cyclic rotation of the positive stabilisation of `σ₀²`,
so its excess is one. -/
theorem excess_electron :
    wordExcess ([(0, true), (1, true), (0, true)] : Word 2) = 1 := by
  have h := wordExcess_rotate ([(0, true)] : Word 2) [(0, true), (1, true)]
  exact h.symm.trans (excess_ladder 1 true)

/-- The older tau word `σ₀²σ₁⁻¹σ₀σ₁⁻¹`. -/
theorem excess_tau_old :
    wordExcess ([(0, true), (0, true), (1, false), (0, true), (1, false)] : Word 2) = 1 := by
  have h : wordPerm ([(0, true), (0, true), (1, false), (0, true), (1, false)] : Word 2)
      = wordPerm ([(0, true), (1, true), (0, true)] : Word 2) := by decide
  unfold wordExcess
  rw [h]
  exact excess_electron

/-- The step `σ₀σ₁^{±1}` (photon vertex and Coxeter step) has excess two. -/
theorem excess_vertex (s : Bool) :
    wordExcess ([(0, true), (1, s)] : Word 2) = 2 :=
  (wordExcess_stabilise ([(0, true)] : Word 1) s).trans
    (congrArg (· + 1) (excess_twist_odd 0))

/-- `(σ₀σ₁^{±1})^m` for `m = 2, 4, 5` (Higgs field, `T(3,4)`, `T(3,5)`): excess two. -/
theorem excess_vertex_powers (s : Bool) (m : ℕ) (hm : m = 2 ∨ m = 4 ∨ m = 5) :
    wordExcess (List.replicate m ([(0, true), (1, s)] : Word 2)).flatten = 2 := by
  have h2 : wordPerm (List.replicate 2 ([(0, true), (1, s)] : Word 2)).flatten
      = wordPerm ([(1, s), (0, true)] : Word 2) := by revert s; decide
  have h4 : wordPerm (List.replicate 4 ([(0, true), (1, s)] : Word 2)).flatten
      = wordPerm ([(0, true), (1, s)] : Word 2) := by revert s; decide
  have h5 : wordPerm (List.replicate 5 ([(0, true), (1, s)] : Word 2)).flatten
      = wordPerm ([(1, s), (0, true)] : Word 2) := by revert s; decide
  have hr : wordExcess ([(1, s), (0, true)] : Word 2) = 2 :=
    (wordExcess_rotate ([(1, s)] : Word 2) [(0, true)]).trans (excess_vertex s)
  rcases hm with rfl | rfl | rfl
  · unfold wordExcess; rw [h2]; exact hr
  · unfold wordExcess; rw [h4]; exact excess_vertex s
  · unfold wordExcess; rw [h5]; exact hr

/-- The Borromean word `(σ₀σ₁⁻¹)³` is pure. -/
theorem excess_borromean :
    wordExcess (List.replicate 3 ([(0, true), (1, false)] : Word 2)).flatten = 0 := by
  rw [wordExcess_eq_zero_iff]; decide

/-- **The conflict with a minimal strand count.** For every `g` the two-strand word `σ₀^{2g}`
and its stabilisation of either sign differ in excess (`0` against `1`), although a
stabilisation has the same closure. -/
theorem same_closure_two_excesses (g : ℕ) (s : Bool) :
    wordExcess (twist (2 * g)) = 0 ∧ wordExcess (stabilise (twist (2 * g)) s) = 1 :=
  ⟨excess_twist_even g, excess_ladder g s⟩

end QOU.PreTranscription.T2BraidStrandExcess

section AxiomCheck
open QOU.PreTranscription.T2BraidStrandExcess
end AxiomCheck
