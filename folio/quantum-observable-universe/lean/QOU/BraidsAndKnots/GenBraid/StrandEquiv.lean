/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Linear
import QOU.BraidsAndKnots.ConnectedSum.SideClosure
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeRefine

set_option autoImplicit false

/-!
# Closed braids whose closing arcs correspond

A Δ-equivalence of two closed braids does not say which strand goes to which. `StrandEquiv` does: the
closing arcs at each level `r` carry the same small arcs in both links (`HostEquiv`). The connected
sum along the strand at level `r` is then the same link type (`SplitAt.unique`).

## What is a DEFINITION here

* `GenBraid.closeS B r`, `GenBraid.closeT B r` : the ends of the outer vertical edge of the closing arc at
  level `r`.
* `GenBraid.StrandEquiv` : Δ-equivalent closures, whose closing arcs at each level correspond.

## What is a THEOREM here

* `GenBraid.strandEquiv_of_linear` : **a straight-line isotopy of braids keeps the closing arcs.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl one_le_lvl lvl_injective)

namespace GenBraid

variable {n K K' K'' : ℕ}

/-- The lower end of the outer vertical edge of the closing arc at level `r`. -/
def closeS (B : GenBraid n K) (r : Fin n) : Fin 3 → ℝ := rotV (B.x (Fin.last K)) 1 0 (lvl r) 1

/-- The upper end of this edge. -/
def closeT (B : GenBraid n K) (r : Fin n) : Fin 3 → ℝ := rotV (B.x (Fin.last K)) 1 0 (lvl r) 2

lemma arc_mem {B : GenBraid n K} (hB : B.Distinct) (r : Fin n) :
    (B.closeS r, B.closeT r) ∈ (B.genClosure hB).dedges := by
  rw [genClosure_dedges hB 1]; exact ⟨.inr (r, 1), rfl⟩

/-- **The closures are Δ-equivalent, and the closing arcs at each level correspond.** -/
def StrandEquiv {B : GenBraid n K} {B' : GenBraid n K'} (hB : B.Distinct) (hB' : B'.Distinct) :
    Prop :=
  DeltaEquiv (B.genClosure hB) (B'.genClosure hB') ∧ ∀ r,
    HostEquiv (B.genClosure hB) (B.closeS r) (B.closeT r) (B'.genClosure hB') (B'.closeS r) (B'.closeT r)

namespace StrandEquiv

variable {B : GenBraid n K} {B' : GenBraid n K'} {B'' : GenBraid n K''} {hB : B.Distinct}
  {hB' : B'.Distinct} {hB'' : B''.Distinct}

lemma refl (hB : B.Distinct) : StrandEquiv hB hB :=
  ⟨Relation.EqvGen.refl _, fun r => .refl (arc_mem hB r)⟩

lemma symm (h : StrandEquiv hB hB') : StrandEquiv hB' hB :=
  ⟨Relation.EqvGen.symm _ _ h.1, fun r => (h.2 r).symm⟩

lemma trans (h : StrandEquiv hB hB') (h' : StrandEquiv hB' hB'') : StrandEquiv hB hB'' :=
  ⟨Relation.EqvGen.trans _ _ _ h.1 h'.1, fun r => (h.2 r).trans (h'.2 r)⟩

end StrandEquiv

/-- The edges of the closure form a system. -/
lemma edgeSystem_close (hK : 0 < K) {B : GenBraid n K} (hB : B.Distinct) :
    EdgeSystem ℝ (Sum.elim B.stripS
        fun i : Fin n × Fin 5 => rotV (B.x (Fin.last K)) 1 0 (lvl i.1) i.2)
      (Sum.elim B.stripT
        fun i : Fin n × Fin 5 => rotV (B.x (Fin.last K)) 1 0 (lvl i.1) (i.2 + 1)) := by
  obtain ⟨H, hH⟩ := (finite_range fun x : Fin n × Fin (K + 1) => (B.pos x.1 x.2).2).bddAbove
  have h0 : ∀ m a j, rotV m (max H 0 + 1) 0 a j = rotV m 1 0 a j := fun m a j => by
    rcases j with _ | _ | _ | _ | _ | j <;> simp [rotV]
  have := edgeSystem_rot hK hB (H := max H 0 + 1) (by positivity)
    (fun p j => by linarith [hH (mem_range_self (p, j)), le_max_left H 0]) 0
  simpa only [h0] using this

lemma straight_vec {f g h : unitInterval → ℝ} {a b c a' b' c' : ℝ}
    (hf : ∀ θ, f θ = (1 - θ.1) * a + θ.1 * a') (hg : ∀ θ, g θ = (1 - θ.1) * b + θ.1 * b')
    (hh : ∀ θ, h θ = (1 - θ.1) * c + θ.1 * c') :
    Straight fun θ => (![f θ, g θ, h θ] : Fin 3 → ℝ) :=
  ⟨![a, b, c], ![a' - a, b' - b, c' - c], fun θ => by
    show (![f θ, g θ, h θ] : Fin 3 → ℝ) = _
    rw [hf, hg, hh]; ext i; fin_cases i <;> simp <;> ring⟩

/-- **A straight-line isotopy whose strands never meet keeps the closing arcs.** -/
theorem strandEquiv_of_linear (hK : 0 < K) (B₀ B₁ : GenBraid n K) (hperm : B₁.perm = B₀.perm)
    (hD : ∀ s ∈ Icc (0 : ℝ) 1, DistinctPos fun p j => (1 - s) • B₀.pos p j + s • B₁.pos p j)
    (h₀ : B₀.Distinct) (h₁ : B₁.Distinct) : StrandEquiv h₀ h₁ := by
  refine ⟨deltaEquiv_of_linear B₀ B₁ hperm hD h₀ h₁, fun r => ?_⟩
  let F : unitInterval → GenBraid n K := fun t => lerp B₀ B₁ hperm t.1 t.2
  have hF : ∀ t, (F t).Distinct := fun t => (distinct_iff _).2 (hD t.1 t.2)
  have e0 : F 0 = B₀ := ext (by funext j; simp [F, lerp]) (by funext p j; simp [F, lerp]) rfl
  have e1 : F 1 = B₁ := ext (by funext j; simp [F, lerp]) (by funext p j; simp [F, lerp])
    hperm.symm
  let s : unitInterval → (Fin n × Fin K) ⊕ (Fin n × Fin 5) → Fin 3 → ℝ := fun θ =>
    Sum.elim (F θ).stripS fun i => rotV ((F θ).x (Fin.last K)) 1 0 (lvl i.1) i.2
  let t : unitInterval → (Fin n × Fin K) ⊕ (Fin n × Fin 5) → Fin 3 → ℝ := fun θ =>
    Sum.elim (F θ).stripT fun i => rotV ((F θ).x (Fin.last K)) 1 0 (lvl i.1) (i.2 + 1)
  have hv : ∀ p i, Straight fun θ => (F θ).vtx p i := fun p i =>
    straight_vec (a := B₀.x i) (a' := B₁.x i) (b := (B₀.pos p i).1) (b' := (B₁.pos p i).1)
      (c := (B₀.pos p i).2) (c' := (B₁.pos p i).2) (fun θ => rfl) (fun θ => rfl) (fun θ => rfl)
  have hr : ∀ (a : ℝ) (j : ℕ), Straight fun θ => rotV ((F θ).x (Fin.last K)) 1 0 a j := by
    intro a j
    have hx : ∀ θ, (F θ).x (Fin.last K) =
        (1 - θ.1) * B₀.x (Fin.last K) + θ.1 * B₁.x (Fin.last K) := fun θ => rfl
    refine ⟨rotV (B₀.x (Fin.last K)) 1 0 a j,
      rotV (B₁.x (Fin.last K)) 1 0 a j - rotV (B₀.x (Fin.last K)) 1 0 a j, fun θ => ?_⟩
    show rotV ((F θ).x (Fin.last K)) 1 0 a j = _
    rw [hx]
    rcases j with _ | _ | _ | _ | _ | j <;> ext k <;> fin_cases k <;> simp [rotV] <;> ring
  have := EdgeSystem.hostEquiv_of_straight s t
    (by rintro (i | i); exacts [hv _ _, hr _ _]) (by rintro (i | i); exacts [hv _ _, hr _ _])
    (fun θ => edgeSystem_close hK (hF θ))
    (L := B₀.genClosure h₀) (L' := B₁.genClosure h₁)
    (by rw [genClosure_dedges h₀ 1]; simp only [s, t, e0])
    (by rw [genClosure_dedges h₁ 1]; simp only [s, t, e1]) (.inr (r, 1))
  have a0 : s 0 (.inr (r, 1)) = B₀.closeS r := by simp only [s, e0]; rfl
  have b0 : t 0 (.inr (r, 1)) = B₀.closeT r := by simp only [t, e0]; rfl
  have a1 : s 1 (.inr (r, 1)) = B₁.closeS r := by simp only [s, e1]; rfl
  have b1 : t 1 (.inr (r, 1)) = B₁.closeT r := by simp only [t, e1]; rfl
  rwa [a0, b0, a1, b1] at this

/-- **The breakpoints do not matter.** -/
theorem strandEquiv_of_pos_eq (hK : 0 < K) (B₀ B₁ : GenBraid n K) (hpos : B₀.pos = B₁.pos)
    (hperm : B₁.perm = B₀.perm) (h₀ : B₀.Distinct) (h₁ : B₁.Distinct) : StrandEquiv h₀ h₁ := by
  refine strandEquiv_of_linear hK B₀ B₁ hperm (fun s _ => ?_) h₀ h₁
  have e : (fun p j => (1 - s) • B₀.pos p j + s • B₁.pos p j) = B₀.pos := by
    funext p j; rw [← hpos, ← add_smul]; simp
  rw [e]; exact (distinct_iff _).1 h₀

end GenBraid

end QOU.MathlibExt.PL
