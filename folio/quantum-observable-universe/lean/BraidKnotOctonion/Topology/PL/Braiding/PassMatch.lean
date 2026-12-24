-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.PassDedges
import BraidKnotOctonion.Topology.PL.Braiding.BridgeRotate

set_option autoImplicit false

/-!
# Two families of passes with the same closure

Let two families of `M` and `M'` passes on the same strands have pass closures with the same
directed edges. Suppose their vertices are grouped into *sectors* compatibly: two vertices of
the second family in one sector are vertices of the first family in one sector, and two vertices
of the second family that are vertices of the first family in one sector lie in one sector.
Then `M' = M`, and the second family is the first family started at some sector `j < M` with
its strands relabelled by some `τ`, and its permutation is `τ⁻¹ σ τ`.

Only the directed edges are used: every vertex has exactly one outgoing edge, so the matching
of sector `0` determines the matching of every later sector.

## What is a THEOREM here

* `passNext_rotV` — the next vertex of the re-started passes.
* `vert_inj` — the vertices of injective passes are distinct.
* `passMatch` — the matching of two families with the same directed edges.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Bridge (rotV passPiece_rotV)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma passPiece_zero' (M : ℕ) (σ : Equiv.Perm (Fin n)) (V : Fin n → ℕ → E) (p : Fin n)
    (k : ℕ) : passPiece M σ V p k 0 = V p k := by simp [passPiece]

lemma passPiece_one' (M : ℕ) (σ : Equiv.Perm (Fin n)) (V : Fin n → ℕ → E) (p : Fin n)
    (k : ℕ) : passPiece M σ V p k 1 = passNext M σ V p k := by simp [passPiece]

/-- **The vertices of injective passes are distinct.** -/
lemma vert_inj {M : ℕ} {σ : Equiv.Perm (Fin n)} {V : Fin n → ℕ → E} (h : PassInjective M σ V)
    {p p' : Fin n} {k k' : ℕ} (hk : k < M) (hk' : k' < M) (e : V p k = V p' k') :
    p = p' ∧ k = k' := by
  rw [← passPiece_zero' M σ V p k, ← passPiece_zero' M σ V p' k'] at e
  obtain ⟨h1, h2, -⟩ := h p p' k k' 0 0 hk hk' ⟨le_rfl, one_pos⟩ ⟨le_rfl, one_pos⟩ e
  exact ⟨h1, h2⟩

variable {M j : ℕ} {σ : Equiv.Perm (Fin n)} {V : Fin n → ℕ → E}

/-- **The next vertex of the re-started passes.** -/
lemma passNext_rotV (hj : j < M) (p : Fin n) {k : ℕ} (hk : k < M) :
    passNext M σ (rotV M j σ V) p k =
      if k + j < M then passNext M σ V p (k + j) else passNext M σ V (σ p) (k + j - M) := by
  have e := passPiece_rotV (σ := σ) (V := V) hj p hk 1
  simp only [passPiece_one'] at e
  exact e

/-- A vertex of the re-started passes that is a vertex `V a k` has the same next vertex. -/
lemma passNext_rotV_of_eq (hj : j < M) (h : PassInjective M σ V) {p a : Fin n} {k' k : ℕ}
    (hk' : k' < M) (hk : k < M) (e : rotV M j σ V p k' = V a k) :
    passNext M σ V a k = passNext M σ (rotV M j σ V) p k' := by
  rw [passNext_rotV hj p hk']
  unfold rotV at e
  split_ifs at e ⊢ with h1
  · obtain ⟨rfl, rfl⟩ := vert_inj h h1 hk e; rfl
  · obtain ⟨rfl, rfl⟩ := vert_inj h (by omega) hk e; rfl

lemma rotV_zero (hj : j < M) (p : Fin n) : rotV M j σ V p 0 = V p j := by
  unfold rotV; rw [if_pos (by omega), Nat.zero_add]

/-- **The matching of two families of passes with the same directed edges.** -/
theorem passMatch {M' : ℕ} {σ' : Equiv.Perm (Fin n)} {V' : Fin n → ℕ → E} (hn : 0 < n)
    (hM : 3 ≤ M) (hM' : 3 ≤ M') (h : PassInjective M σ V) (h' : PassInjective M' σ' V')
    (hE : (passClosure M σ V hM h).dedges = (passClosure M' σ' V' hM' h').dedges)
    (S1 : ∀ (p q a b : Fin n) (k l k' : ℕ), k < M → l < M → k' < M' →
      V' p k' = V a k → V' q k' = V b l → k = l)
    (S2 : ∀ (p q a b : Fin n) (k k' l' : ℕ), k < M → k' < M' → l' < M' →
      V' p k' = V a k → V' q l' = V b k → k' = l') :
    M' = M ∧ ∃ j, j < M ∧ ∃ τ : Equiv.Perm (Fin n), σ' = τ.symm * σ * τ ∧
      ∀ p k, k < M → V' p k = rotV M j σ V (τ p) k := by
  -- every directed edge of the second family is one of the first
  have hmem : ∀ p' k', k' < M' → ∃ a k, k < M ∧ V' p' k' = V a k ∧
      passNext M' σ' V' p' k' = passNext M σ V a k := by
    intro p' k' hk'
    have : (V' p' k', passNext M' σ' V' p' k') ∈ (passClosure M σ V hM h).dedges := by
      rw [hE, passClosure_dedges]; exact ⟨p', k', hk', rfl⟩
    rw [passClosure_dedges] at this
    obtain ⟨a, k, hk, e⟩ := this
    exact ⟨a, k, hk, (Prod.ext_iff.1 e).1, (Prod.ext_iff.1 e).2⟩
  have hM'0 : 0 < M' := by omega
  obtain ⟨a0, j, hj, e0, -⟩ := hmem ⟨0, hn⟩ 0 hM'0
  -- sector `0` of the second family is sector `j` of the first
  have hsec0 : ∀ p', ∃ a, V' p' 0 = V a j := by
    intro p'
    obtain ⟨a, k, hk, e, -⟩ := hmem p' 0 hM'0
    exact ⟨a, (S1 p' ⟨0, hn⟩ a a0 k j 0 hk hj hM'0 e e0) ▸ e⟩
  choose τ0 hτ0 using hsec0
  have hτinj : Function.Injective τ0 := fun p q e => by
    have := (hτ0 p).trans ((congrArg (V · j) e).trans (hτ0 q).symm)
    exact (vert_inj h' hM'0 hM'0 this).1
  let τ : Equiv.Perm (Fin n) := Equiv.ofBijective τ0 (Finite.injective_iff_bijective.1 hτinj)
  have hτ : ∀ p', V' p' 0 = V (τ p') j := hτ0
  -- the claim on the common sectors
  have hstep : ∀ p' k', k' < M → k' < M' → V' p' k' = rotV M j σ V (τ p') k' →
      passNext M' σ' V' p' k' = passNext M σ (rotV M j σ V) (τ p') k' := by
    intro p' k' hk hk' e
    obtain ⟨a, k, hka, ea, na⟩ := hmem p' k' hk'
    rw [na]; exact passNext_rotV_of_eq hj h hk hka (e.symm.trans ea)
  have hclaim : ∀ k', k' < M → k' < M' → ∀ p', V' p' k' = rotV M j σ V (τ p') k' := by
    intro k'
    induction k' with
    | zero => intro _ _ p'; rw [rotV_zero hj]; exact hτ p'
    | succ k ih =>
      intro hk hk' p'
      have e := hstep p' k (by omega) (by omega) (ih (by omega) (by omega) p')
      unfold passNext at e
      rwa [if_pos hk', if_pos hk] at e
  -- the number of sectors agrees
  have hMM : M' = M := by
    rcases lt_trichotomy M M' with hlt | heq | hgt
    · exfalso
      have e := hstep ⟨0, hn⟩ (M - 1) (by omega) (by omega) (hclaim _ (by omega) (by omega) _)
      unfold passNext at e
      rw [if_pos (by omega : M - 1 + 1 < M'), if_neg (by omega), rotV_zero hj,
        show M - 1 + 1 = M by omega] at e
      have := S2 ⟨0, hn⟩ ⟨0, hn⟩ (σ (τ ⟨0, hn⟩)) (τ ⟨0, hn⟩) j M 0 hj hlt hM'0 e (hτ _)
      omega
    · exact heq.symm
    · exfalso
      have e := hstep ⟨0, hn⟩ (M' - 1) (by omega) (by omega) (hclaim _ (by omega) (by omega) _)
      unfold passNext at e
      rw [if_neg (by omega : ¬ M' - 1 + 1 < M'), if_pos (by omega : M' - 1 + 1 < M),
        show M' - 1 + 1 = M' by omega, hτ] at e
      unfold rotV at e
      split_ifs at e with h1
      · have := (vert_inj h hj h1 e).2; omega
      · have := (vert_inj h hj (by omega) e).2; omega
  subst hMM
  refine ⟨rfl, j, hj, τ, ?_, fun p k hk => hclaim k hk hk p⟩
  -- the permutation
  ext p
  have e := hstep p (M' - 1) (by omega) (by omega) (hclaim _ (by omega) (by omega) _)
  unfold passNext at e
  rw [if_neg (by omega), if_neg (by omega), rotV_zero hj, hτ] at e
  have := (vert_inj h hj hj e).1
  simp [Equiv.Perm.mul_apply, ← this]

end QOU.MathlibExt.PL
