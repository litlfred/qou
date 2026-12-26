import MathlibExt.ModularBranching.AffineAction

/-!
# The filtration by the length of a word

Let `z` be a common eigenvector of the operators `x l` of an affine Hecke algebra, with eigenvalues
`c l`. For a word `ω = [j₁, …, j_r]` the vector `T j₁ ⋯ T j_r z` is a common eigenvector up to the
vectors of shorter words, and its eigenvalues are the `c l` permuted by the word (`x_wv`).
-/

set_option autoImplicit false

namespace ModularBranching

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The vector `T j₁ ⋯ T j_r z`. -/
def wv (T : ℕ → End R M) (z : M) : List ℕ → M
  | [] => z
  | j :: ω => T j (wv T z ω)

/-- The eigenvalues at `T j₁ ⋯ T j_r z`. -/
def wt {α : Type*} (c : ℕ → α) : List ℕ → ℕ → α
  | [] => c
  | j :: ω => wt c ω ∘ Equiv.swap j (j + 1)

/-- The span of the vectors of the words of length `< m`. -/
def short (n : ℕ) (T : ℕ → End R M) (z : M) (m : ℕ) : Submodule R M :=
  Submodule.span R {v | ∃ ω : List ℕ, ω.length < m ∧ (∀ j ∈ ω, j + 1 < n) ∧ wv T z ω = v}

variable {q : R} {n : ℕ} {T x : ℕ → End R M} {z : M}

theorem wv_mem_short {ω : List ℕ} {m : ℕ} (h : ω.length < m) (hn : ∀ j ∈ ω, j + 1 < n) :
    wv T z ω ∈ short n T z m := Submodule.subset_span ⟨ω, h, hn, rfl⟩

theorem short_mono {m m' : ℕ} (h : m ≤ m') : short n T z m ≤ short n T z m' :=
  Submodule.span_mono fun _ ⟨ω, h1, h2, h3⟩ => ⟨ω, h1.trans_le h, h2, h3⟩

theorem T_mem_short {j m : ℕ} (hj : j + 1 < n) {v : M} (hv : v ∈ short n T z m) :
    T j v ∈ short n T z (m + 1) := by
  have : short n T z m ≤ (short n T z (m + 1)).comap (T j) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨ω, h1, h2, rfl⟩
    exact wv_mem_short (ω := j :: ω) (by simpa using h1) (by simpa using ⟨hj, h2⟩)
  exact this hv

/-- **The operators are triangular on the vectors of words**, for the length of the word. -/
theorem IsAffine.x_wv (H : IsAffine q n T x) {c : ℕ → R} (hz : ∀ l < n, x l z = c l • z) :
    ∀ (ω : List ℕ), (∀ j ∈ ω, j + 1 < n) → ∀ l < n,
      x l (wv T z ω) - wt c ω l • wv T z ω ∈ short n T z ω.length
  | [], _, l, hl => by
    show x l z - c l • z ∈ _
    rw [hz l hl, sub_self]; exact Submodule.zero_mem _
  | j :: ω, hω, l, hl => by
    have hj : j + 1 < n := hω j (by simp)
    have hω' : ∀ i ∈ ω, i + 1 < n := fun i hi => hω i (by simp [hi])
    have ih := H.x_wv hz ω hω'
    set v := wv T z ω with hv
    have hv1 : v ∈ short n T z (ω.length + 1) := wv_mem_short ω.length.lt_succ_self hω'
    have hx1 : ∀ l < n, x l v ∈ short n T z (ω.length + 1) := fun l hl => by
      have := Submodule.add_mem _ (short_mono (Nat.le_succ _) (ih l hl))
        (Submodule.smul_mem _ (wt c ω l) hv1)
      simpa using this
    have hT1 : ∀ l < n, T j (x l v) - wt c ω l • T j v ∈ short n T z (ω.length + 1) :=
      fun l hl => by
        have := T_mem_short hj (ih l hl)
        rwa [map_sub, map_smul] at this
    show x l (T j v) - wt c ω (Equiv.swap j (j + 1) l) • T j v ∈ short n T z (ω.length + 1)
    by_cases h1 : l = j
    · subst h1
      rw [Equiv.swap_apply_left]
      have h2 := H.Tx' l hj v
      have h3 : x l (T l v) - wt c ω (l + 1) • T l v
          = (T l (x (l + 1) v) - wt c ω (l + 1) • T l v) - (v + (q - 1) • x (l + 1) v) := by
        rw [h2]; abel
      rw [h3]
      exact Submodule.sub_mem _ (hT1 _ hj)
        (Submodule.add_mem _ hv1 (Submodule.smul_mem _ _ (hx1 _ hj)))
    · by_cases h2 : l = j + 1
      · subst h2
        rw [Equiv.swap_apply_right]
        have h2 := H.Tx j hj v
        have h3 : x (j + 1) (T j v) - wt c ω j • T j v
            = (T j (x j v) - wt c ω j • T j v) + (v + (q - 1) • x (j + 1) v) := by
          rw [h2]; abel
        rw [h3]
        exact Submodule.add_mem _ (hT1 _ (by omega))
          (Submodule.add_mem _ hv1 (Submodule.smul_mem _ _ (hx1 _ hj)))
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2, ← H.Tx_far j l hj hl h1 h2]
        exact hT1 l hl

end ModularBranching
