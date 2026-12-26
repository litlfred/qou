/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.GenBraid.Isotopy

set_option autoImplicit false

/-!
# Straight-line braid isotopies

Two generic braids `B₀`, `B₁` with the same number of pieces and the same end permutation can be
joined by the straight line `(1 - s) B₀ + s B₁`: breakpoints and strand positions interpolated
linearly. The breakpoints stay increasing and the strands stay at `y ≤ -1` along the way; the
only thing to check is that the strands never meet, and that is a condition on the positions
alone (`DistinctPos`). When it holds for every `s ∈ [0, 1]` the closures of `B₀` and `B₁` are
Δ-equivalent (`deltaEquiv_of_linear`), by the braid isotopy theorem.

Two special cases are used all the time.

* **The breakpoints do not matter** (`deltaEquiv_of_pos_eq`): braids with the same strand
  positions and permutation have Δ-equivalent closures, whatever their breakpoints. So a braid
  can be given by its positions alone, with the standard breakpoints `x j = j` (`mkStd`).
* `Distinct` is `DistinctPos` of the positions (`distinct_iff`).

## What is a DEFINITION here

* `GenBraid.DistinctPos P` — strands with breakpoint positions `P` never meet.
* `GenBraid.lerp B₀ B₁ s` — the braid `(1 - s) B₀ + s B₁`.
* `GenBraid.mkStd P σ` — the braid with positions `P`, permutation `σ`, breakpoints `x j = j`.

## What is a THEOREM here

* `GenBraid.ext`, `GenBraid.genClosure_congr` — equal data, equal closures.
* `GenBraid.deltaEquiv_of_linear` — **a straight-line isotopy whose strands never meet gives
  Δ-equivalent closures.**
* `GenBraid.deltaEquiv_of_pos_eq` — **the breakpoints do not matter.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl)

namespace GenBraid

variable {n K : ℕ}

/-- **Strands with breakpoint positions `P` never meet**: on every piece, at every parameter,
distinct strands are at distinct `(y, z)`. -/
def DistinctPos (P : Fin n → Fin (K + 1) → ℝ × ℝ) : Prop :=
  ∀ (j : Fin K) (u : ℝ), u ∈ Icc (0 : ℝ) 1 → ∀ p p' : Fin n,
    (1 - u) • P p j.castSucc + u • P p j.succ = (1 - u) • P p' j.castSucc + u • P p' j.succ →
      p = p'

lemma lerpYZ_eq (B : GenBraid n K) (p : Fin n) (j : Fin K) (u : ℝ) :
    B.lerpYZ p j u = (1 - u) • B.pos p j.castSucc + u • B.pos p j.succ := by
  ext <;> simp [lerpYZ]

lemma distinct_iff (B : GenBraid n K) : B.Distinct ↔ DistinctPos B.pos := by
  simp only [Distinct, DistinctPos, lerpYZ_eq]

theorem ext {B B' : GenBraid n K} (hx : B.x = B'.x) (hpos : B.pos = B'.pos)
    (hperm : B.perm = B'.perm) : B = B' := by
  cases B; cases B'; cases hx; cases hpos; cases hperm; rfl

lemma genClosure_congr {B B' : GenBraid n K} (h : B = B') (hB : B.Distinct) (hB' : B'.Distinct) :
    B.genClosure hB = B'.genClosure hB' := by
  subst h; rfl

/-- **The braid `(1 - s) B₀ + s B₁`.** -/
noncomputable def lerp (B₀ B₁ : GenBraid n K) (hperm : B₁.perm = B₀.perm) (s : ℝ)
    (hs : s ∈ Icc (0 : ℝ) 1) : GenBraid n K where
  x j := (1 - s) * B₀.x j + s * B₁.x j
  x_strictMono := by
    intro a b hab
    have h0 := B₀.x_strictMono hab
    have h1 := B₁.x_strictMono hab
    obtain ⟨hs0, hs1⟩ := hs
    rcases le_or_gt s (1 / 2) with h | h <;> nlinarith
  x_zero := by simp [B₀.x_zero, B₁.x_zero]
  pos p j := (1 - s) • B₀.pos p j + s • B₁.pos p j
  perm := B₀.perm
  pos_zero p := by
    rw [B₀.pos_zero, B₁.pos_zero]; ext <;> simp; ring
  pos_last p := by
    rw [B₀.pos_last, B₁.pos_last, hperm]; ext <;> simp; ring
  pos_fst_le p j := by
    have h0 := B₀.pos_fst_le p j
    have h1 := B₁.pos_fst_le p j
    obtain ⟨hs0, hs1⟩ := hs
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    nlinarith

/-- **A straight-line isotopy whose strands never meet gives Δ-equivalent closures.** -/
theorem deltaEquiv_of_linear (B₀ B₁ : GenBraid n K) (hperm : B₁.perm = B₀.perm)
    (hD : ∀ s ∈ Icc (0 : ℝ) 1, DistinctPos fun p j => (1 - s) • B₀.pos p j + s • B₁.pos p j)
    (h₀ : B₀.Distinct) (h₁ : B₁.Distinct) :
    DeltaEquiv (B₀.genClosure h₀) (B₁.genClosure h₁) := by
  let F : unitInterval → GenBraid n K := fun t => lerp B₀ B₁ hperm t.1 t.2
  have hF : ∀ t, (F t).Distinct := fun t => (distinct_iff _).2 (hD t.1 t.2)
  have e0 : F 0 = B₀ := ext (by funext j; simp [F, lerp]) (by funext p j; simp [F, lerp]) rfl
  have e1 : F 1 = B₁ := ext (by funext j; simp [F, lerp]) (by funext p j; simp [F, lerp])
    hperm.symm
  have h := deltaEquiv_of_isotopy F
    (fun j => by simp only [F, lerp]; fun_prop)
    (fun p j => by simp only [F, lerp]; fun_prop)
    (fun t => rfl) hF
  rwa [genClosure_congr e0 _ h₀, genClosure_congr e1 _ h₁] at h

/-- **The breakpoints do not matter**: braids with the same positions and permutation have
Δ-equivalent closures. -/
theorem deltaEquiv_of_pos_eq (B₀ B₁ : GenBraid n K) (hpos : B₀.pos = B₁.pos)
    (hperm : B₁.perm = B₀.perm) (h₀ : B₀.Distinct) (h₁ : B₁.Distinct) :
    DeltaEquiv (B₀.genClosure h₀) (B₁.genClosure h₁) := by
  refine deltaEquiv_of_linear B₀ B₁ hperm (fun s _ => ?_) h₀ h₁
  have e : (fun p j => (1 - s) • B₀.pos p j + s • B₁.pos p j) = B₀.pos := by
    funext p j; rw [← hpos, ← add_smul]; simp
  rw [e]; exact (distinct_iff _).1 h₀

/-- **The braid with positions `P`**, permutation `σ` and the standard breakpoints `x j = j`. -/
noncomputable def mkStd (P : Fin n → Fin (K + 1) → ℝ × ℝ) (σ : Equiv.Perm (Fin n))
    (h0 : ∀ p, P p 0 = (-lvl p, 0)) (hl : ∀ p, P p (Fin.last K) = (-lvl (σ p), 0))
    (hf : ∀ p j, (P p j).1 ≤ -1) : GenBraid n K where
  x j := j.val
  x_strictMono := fun a b h => by simp only [Nat.cast_lt]; exact h
  x_zero := by simp
  pos := P
  perm := σ
  pos_zero := h0
  pos_last := hl
  pos_fst_le := hf

end GenBraid

end QOU.MathlibExt.PL
