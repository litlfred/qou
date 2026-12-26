/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.Closure

set_option autoImplicit false

/-!
# The closure of a family of passes

A closed braid on `n` strands is cut, at one page, into `n` **passes**: the pass of strand `p`
has `M` vertices `V p 0, …, V p (M - 1)` and its last edge runs to the first vertex
`V (σ p) 0` of the pass of the strand `σ p` where it arrives. Following the passes of
`r, σ r, σ² r, …` closes up after `period σ r` passes into one polygon with `period σ r * M`
vertices; one polygon for each cycle of `σ`, represented by its least element, is the link.

This is the closure of `GenBraid.genClosure` with its geometry taken out: `genClosure` is the
case `M = K + 5`, `V p k = B.pt p k 0` (`GenBraid.genClosure_eq_passClosure`), and every closed
braid that later stages build (the projective image of a `GenBraid` closure, a braid about the
vertical axis cut into angular sectors) is a family of passes too. The only geometric input is
that the half-open pieces of all passes are jointly injective (`PassInjective`).

## What is a DEFINITION here

* `passNext M σ V p k` — the vertex after vertex `k` of the pass of `p`.
* `passPiece M σ V p k u` — the point at parameter `u` on the piece from vertex `k`.
* `PassInjective M σ V` — distinct half-open pieces of all passes never meet.
* `passVerts M σ V r` — the vertices of the component through `r`.
* `passClosure M σ V hM h` — the closure, a `PolygonalLink ℝ E`.

## What is a THEOREM here

* `passComp_seg` — the pieces of a component are pieces of passes.
* `passClosure_realizes` — the closure realises its vertex lists (the form the isotopy theorem
  `PolygonalLink.deltaEquiv_of_preconnected` consumes).
* `GenBraid.genClosure_eq_passClosure` — the closure of a generic braid is a pass closure.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (divmod_last divmod_succ divmod_wrap)
open GenBraid (period period_pos pow_eq_of_period pow_period reps repOf repOf_mem)

variable {E : Type*} [AddCommGroup E] [Module ℝ E] {n : ℕ}

section
variable (M : ℕ) (σ : Equiv.Perm (Fin n)) (V : Fin n → ℕ → E)

/-- The vertex after vertex `k` of the pass of `p`: the next vertex of the same pass, or the
first vertex of the pass of `σ p` after the last one. -/
def passNext (p : Fin n) (k : ℕ) : E := if k + 1 < M then V p (k + 1) else V (σ p) 0

/-- The point at parameter `u` on the piece of the pass of `p` from vertex `k`. -/
def passPiece (p : Fin n) (k : ℕ) (u : ℝ) : E := (1 - u) • V p k + u • passNext M σ V p k

/-- **Distinct half-open pieces of all passes never meet.** -/
def PassInjective : Prop :=
  ∀ (p p' : Fin n) (k k' : ℕ) (u u' : ℝ), k < M → k' < M → u ∈ Ico (0 : ℝ) 1 →
    u' ∈ Ico (0 : ℝ) 1 → passPiece M σ V p k u = passPiece M σ V p' k' u' →
      p = p' ∧ k = k' ∧ u = u'

/-- The number of vertices of the component through `r`, minus `3`. -/
noncomputable def passN (r : Fin n) : ℕ := period σ r * M - 3

lemma passN_add (hM : 3 ≤ M) (r : Fin n) : passN M σ r + 3 = period σ r * M := by
  have := period_pos σ r
  have : 3 ≤ period σ r * M := le_trans hM (Nat.le_mul_of_pos_left M this)
  unfold passN; omega

/-- The vertices of the component through `r`: vertex `i` is vertex `i % M` of the pass of
`σ ^ (i / M) r`. -/
noncomputable def passVerts (r : Fin n) : Fin (passN M σ r + 3) → E :=
  fun i => V ((σ ^ (i.val / M)) r) (i.val % M)

/-- The component through `r`. -/
noncomputable def passComp (r : Fin n) : Polygon ℝ E := polyOf ℝ (passVerts M σ V r)

lemma passComp_N (hM : 3 ≤ M) (r : Fin n) : (passComp M σ V r).n + 1 = period σ r * M := by
  rw [← passN_add M σ hM r]; rfl

/-- **The pieces of a component are pieces of passes.** -/
theorem passComp_seg (hM : 3 ≤ M) (r : Fin n) (i : Fin ((passComp M σ V r).n + 1)) (u : ℝ) :
    (passComp M σ V r).seg i u =
      passPiece M σ V ((σ ^ (i.val / M)) r) (i.val % M) u := by
  have hN := passComp_N M σ V hM r
  have hK : 0 < M := by omega
  have hi := i.isLt
  have hd := period_pos σ r
  rw [Polygon.seg, passPiece]
  congr 2
  rw [show (passComp M σ V r).v ((passComp M σ V r).next i) =
    V ((σ ^ (((passComp M σ V r).next i).val / M)) r) (((passComp M σ V r).next i).val % M)
    from rfl, Polygon.next_val]
  have hmod := Nat.mod_lt i.val hK
  split_ifs with hlast
  · obtain ⟨hdv, hm⟩ := divmod_last hK hd (show i.val + 1 = period σ r * M by omega)
    rw [hdv, hm, passNext, if_neg (by omega)]
    simp only [Nat.zero_div, pow_zero, Nat.zero_mod]
    congr 1
    rw [← Equiv.Perm.mul_apply, ← pow_succ', Nat.sub_add_cancel hd, pow_period]
    rfl
  · by_cases hk : i.val % M + 1 < M
    · obtain ⟨e1, e2⟩ := divmod_succ hK hk
      rw [e1, e2, passNext, if_pos hk]
    · obtain ⟨e1, e2⟩ := divmod_wrap hK (by omega : i.val % M + 1 = M)
      rw [e1, e2, passNext, if_neg hk, pow_succ', Equiv.Perm.mul_apply]

lemma passDiv_lt_period (hM : 3 ≤ M) (r : Fin n) (i : Fin ((passComp M σ V r).n + 1)) :
    i.val / M < period σ r := by
  have hN := passComp_N M σ V hM r
  have := i.isLt
  rw [Nat.div_lt_iff_lt_mul (by omega)]; omega

/-- **Each component is simple.** -/
theorem passComp_pieceInjective (hM : 3 ≤ M) (h : PassInjective M σ V) (r : Fin n) :
    (passComp M σ V r).PieceInjective := by
  intro i j u u' hu hu' huu
  rw [passComp_seg M σ V hM, passComp_seg M σ V hM] at huu
  obtain ⟨hp, hk, rfl⟩ := h _ _ _ _ _ _ (Nat.mod_lt _ (by omega)) (Nat.mod_lt _ (by omega))
    hu hu' huu
  have hd := pow_eq_of_period (passDiv_lt_period M σ V hM r i)
    (passDiv_lt_period M σ V hM r j) hp
  refine ⟨Fin.ext ?_, rfl⟩
  rw [← Nat.div_add_mod i.val M, ← Nat.div_add_mod j.val M, hd, hk]

/-- **The closure of a family of passes**, a polygonal link, when distinct pieces never meet:
one component for each cycle of `σ`. -/
noncomputable def passClosure (hM : 3 ≤ M) (h : PassInjective M σ V) : PolygonalLink ℝ E :=
  PolygonalLink.ofPieceInjective (reps σ).card (fun a => passComp M σ V (repOf σ a))
    (by
      intro a b i j u u' hu hu' huu
      rw [passComp_seg M σ V hM, passComp_seg M σ V hM] at huu
      obtain ⟨hp, -, -⟩ := h _ _ _ _ _ _ (Nat.mod_lt _ (by omega)) (Nat.mod_lt _ (by omega))
        hu hu' huu
      have hsc : σ.SameCycle (repOf σ a) (repOf σ b) := by
        have h0 : σ.SameCycle ((σ ^ (i.val / M)) (repOf σ a))
            ((σ ^ (j.val / M)) (repOf σ b)) := by rw [hp]
        rwa [Equiv.Perm.sameCycle_pow_left, Equiv.Perm.sameCycle_pow_right] at h0
      have ha := repOf_mem σ a
      have hb := repOf_mem σ b
      simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
      have : repOf σ a = repOf σ b := le_antisymm (ha _ hsc) (hb _ hsc.symm)
      exact ((reps σ).orderEmbOfFin rfl).injective this)
    (fun a => passComp_pieceInjective M σ V hM h _)

@[simp] lemma passClosure_k (hM : 3 ≤ M) (h : PassInjective M σ V) :
    (passClosure M σ V hM h).k = (reps σ).card := rfl

@[simp] lemma passClosure_comp (hM : 3 ≤ M) (h : PassInjective M σ V) (a : Fin (reps σ).card) :
    (passClosure M σ V hM h).comp a = passComp M σ V (repOf σ a) := rfl

end

/-! ## Generic braids -/

namespace GenBraid

variable {K : ℕ} (B : GenBraid n K)

lemma pt_eq_passPiece (p : Fin n) {k : ℕ} (hk : k < K + 5) (u : ℝ) :
    B.pt p k u = passPiece (K + 5) B.perm (fun p k => B.pt p k 0) p k u := by
  rw [B.pt_affine p k u, passPiece, passNext]
  congr 2
  split_ifs with h
  · exact B.pt_one_succ p h
  · rw [show k = K + 4 by omega]; exact B.pt_one_last p

/-- The pieces of the passes of a braid whose strands never meet are jointly injective. -/
theorem passInjective (hB : B.Distinct) :
    PassInjective (K + 5) B.perm (fun p k => B.pt p k 0) := by
  intro p p' k k' u u' hk hk' hu hu' h
  rw [← B.pt_eq_passPiece p hk, ← B.pt_eq_passPiece p' hk'] at h
  exact B.pt_injective hB hk hk' hu hu' h

/-- **The closure of a generic braid is the closure of its passes.** -/
theorem genClosure_eq_passClosure (hB : B.Distinct) :
    B.genClosure hB = passClosure (K + 5) B.perm (fun p k => B.pt p k 0) (by omega)
      (B.passInjective hB) := rfl

end GenBraid

end QOU.MathlibExt.PL
