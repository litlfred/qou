/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollCones
import BraidKnotOctonion.Topology.PL.Braided

set_option autoImplicit false

/-!
# Simple polygons have injective pieces; angular braids are slab-distinct

Two converses used to read a closed braid off a polygonal link.

* A simple polygon has jointly injective half-open pieces (`Polygon.pieceInjective_of_isSimple`),
  the converse of `Polygon.isSimple_of_pieceInjective`.
* An angular closed braid whose pieces are jointly injective is slab-distinct
  (`slabDistinct_of_passInjective`), the converse of `angVert_passInjective`: if the straight
  `(Y, Z)` segments of two strands met at parameter `t`, the two pieces would meet at the
  point of weights `(1 - t, t) / Ȳ`, `Ȳ` the common `Y`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace Polygon

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- A segment with distinct ends is injectively parametrised. -/
lemma param_injective {a b : E} (hab : a ≠ b) {u u' : ℝ}
    (h : (1 - u) • a + u • b = (1 - u') • a + u' • b) : u = u' := by
  have : (u - u') • (b - a) = 0 := by
    have h' : (1 - u) • a + u • b - ((1 - u') • a + u' • b) = 0 := sub_eq_zero.2 h
    rw [← h']
    module
  rcases smul_eq_zero.1 this with h1 | h1
  · linarith
  · exact absurd (sub_eq_zero.1 h1).symm hab

/-- **A simple polygon has jointly injective half-open pieces.** -/
theorem pieceInjective_of_isSimple (P : Polygon ℝ E) (h : P.IsSimple) : P.PieceInjective := by
  have hne : ∀ i, P.v i ≠ P.v (P.next i) := fun i e => P.next_ne i (h.1 e).symm
  have hone : ∀ i {u : ℝ}, u ∈ Ico (0 : ℝ) 1 → P.seg i u ≠ P.v (P.next i) := by
    intro i u hu e
    have : P.seg i u = P.seg i 1 := by rw [e, seg_one]
    have := param_injective (hne i) this
    exact hu.2.ne this
  intro i j u u' hu hu' heq
  by_cases hij : i = j
  · subst hij
    exact ⟨rfl, param_injective (hne i) heq⟩
  · have hmem : P.seg i u ∈ P.edge i ∩ P.edge j :=
      ⟨(P.mem_edge_iff_seg).2 ⟨u, Ico_subset_Icc_self hu, rfl⟩,
        (P.mem_edge_iff_seg).2 ⟨u', Ico_subset_Icc_self hu', heq.symm⟩⟩
    rw [h.2 i j hij] at hmem
    split_ifs at hmem with h1 h2
    · exact absurd (h1 ▸ (mem_singleton_iff.1 hmem)) (hone i hu)
    · rw [heq] at hmem
      exact absurd (h2 ▸ (mem_singleton_iff.1 hmem)) (hone j hu')
    · exact absurd hmem (notMem_empty _)

end Polygon

section
variable {n : ℕ} (M : ℕ) (σ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ) (D : Fin n → ℕ → ℝ × ℝ)

lemma angVert_passPiece (p : Fin n) (k : ℕ) (u : ℝ) :
    passPiece M σ (angVert d D) p k u =
      ![(1 - u) * (D p k).1⁻¹ * (d k).1 +
          u * (angDataNext M σ D p k).1⁻¹ * (angDirNext M d k).1,
        (1 - u) * (D p k).1⁻¹ * (d k).2 +
          u * (angDataNext M σ D p k).1⁻¹ * (angDirNext M d k).2,
        (1 - u) * (D p k).1⁻¹ * (D p k).2 +
          u * (angDataNext M σ D p k).1⁻¹ * (angDataNext M σ D p k).2] := by
  rw [passPiece, angVert_passNext]
  ext i; fin_cases i <;> simp [angVert] <;> ring

/-- **Jointly injective angular braids are slab-distinct.** -/
theorem slabDistinct_of_passInjective (hY : ∀ p k, k < M → 0 < (D p k).1)
    (h : PassInjective M σ (angVert d D)) : SlabDistinct M σ D := by
  have hYn : ∀ p k, k < M → 0 < (angDataNext M σ D p k).1 := by
    intro p k hk
    unfold angDataNext
    split_ifs with h'
    · exact hY p (k + 1) h'
    · exact hY (σ p) 0 (by omega)
  intro k hk t ht p p' heq
  obtain ⟨ht0, ht1⟩ := ht
  rcases ht1.lt_or_eq with ht1 | rfl
  · -- the common `Y` of the two interpolations
    set Yb := ((1 - t) • D p k + t • angDataNext M σ D p k).1 with hYb
    have hYb' : Yb = ((1 - t) • D p' k + t • angDataNext M σ D p' k).1 := by rw [hYb, heq]
    have hZb : ((1 - t) • D p k + t • angDataNext M σ D p k).2 =
        ((1 - t) • D p' k + t • angDataNext M σ D p' k).2 := by rw [heq]
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul] at hYb hYb'
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul] at hZb
    -- for each strand, the parameter of the point of weights `(1 - t, t) / Yb`
    have key : ∀ q : Fin n, Yb = (1 - t) * (D q k).1 + t * (angDataNext M σ D q k).1 →
        ∃ u ∈ Ico (0 : ℝ) 1, passPiece M σ (angVert d D) q k u =
          ![(1 - t) * Yb⁻¹ * (d k).1 + t * Yb⁻¹ * (angDirNext M d k).1,
            (1 - t) * Yb⁻¹ * (d k).2 + t * Yb⁻¹ * (angDirNext M d k).2,
            Yb⁻¹ * ((1 - t) * (D q k).2 + t * (angDataNext M σ D q k).2)] := by
      intro q hq
      have h1 := hY q k hk
      have h2 := hYn q k hk
      have hpos : 0 < Yb := by rw [hq]; nlinarith
      refine ⟨t * (angDataNext M σ D q k).1 * Yb⁻¹, ⟨by positivity, ?_⟩, ?_⟩
      · rw [mul_inv_lt_iff₀ hpos, one_mul, hq]; nlinarith
      · rw [angVert_passPiece]
        have e1 : (1 - t * (angDataNext M σ D q k).1 * Yb⁻¹) * (D q k).1⁻¹ = (1 - t) * Yb⁻¹ := by
          have : 1 - t * (angDataNext M σ D q k).1 * Yb⁻¹ = (1 - t) * (D q k).1 * Yb⁻¹ := by
            rw [eq_comm, ← sub_eq_zero]
            have : Yb * Yb⁻¹ = 1 := mul_inv_cancel₀ hpos.ne'
            linear_combination (Yb⁻¹) * hq.symm + this
          rw [this]
          linear_combination ((1 - t) * Yb⁻¹) * mul_inv_cancel₀ h1.ne'
        have e2 : t * (angDataNext M σ D q k).1 * Yb⁻¹ * (angDataNext M σ D q k).1⁻¹ =
            t * Yb⁻¹ := by
          linear_combination (t * Yb⁻¹) * mul_inv_cancel₀ h2.ne'
        rw [e1, e2]
        ext i; fin_cases i <;> simp <;> ring
    obtain ⟨u, hu, hpu⟩ := key p hYb
    obtain ⟨u', hu', hpu'⟩ := key p' hYb'
    have : passPiece M σ (angVert d D) p k u = passPiece M σ (angVert d D) p' k u' := by
      rw [hpu, hpu', hZb]
    exact (h p p' k k u u' hk hk hu hu' this).1
  · -- `t = 1`: the next vertices coincide
    simp only [sub_self, zero_smul, one_smul, zero_add] at heq
    have hn : passNext M σ (angVert d D) p k = passNext M σ (angVert d D) p' k := by
      rw [angVert_passNext, angVert_passNext, heq]
    have h0 : ((0 : ℝ)) ∈ Ico (0 : ℝ) 1 := ⟨le_rfl, one_pos⟩
    unfold passNext at hn
    split_ifs at hn with hk1
    · have := h p p' (k + 1) (k + 1) 0 0 hk1 hk1 h0 h0 (by simp [passPiece, hn])
      exact this.1
    · have := h (σ p) (σ p') 0 0 0 0 (by omega) (by omega) h0 h0 (by simp [passPiece, hn])
      exact σ.injective this.1

end

end QOU.MathlibExt.PL
