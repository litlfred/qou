/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.IndepClass
import BraidKnotOctonion.Topology.PL.Braiding.AngularUnique
import BraidKnotOctonion.Topology.PL.Markov.Strand

set_option autoImplicit false

/-!
# Data with the same edges have the same class

Two angular closed braids with the same directed edges have the same number of strands
(`angEdges_strands`), and their data differ only by the scale on the half-planes, the first half-plane and the
labels of the strands (`passMatch`). So their classes are equal (`locClass_of_edges`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AngRead QOU.LinkCarrier Bridge

variable {m m' M M' : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d d' : ℕ → ℝ × ℝ}
  {D : Fin (m + 1) → ℕ → ℝ × ℝ} {β β' : BraidClosure}

/-- Relabelled data of a closed braid. -/
theorem AngData.relabel (h : AngData M σ d D) (τ : Equiv.Perm (Fin (m + 1))) :
    AngData M (τ.symm * σ * τ) d (fun p k => D (τ p) k) where
  three := h.three
  pos p k hk := h.pos _ k hk
  det := h.det
  sec := h.sec
  slab k hk t ht p p' e := by
    rw [next_relabel, next_relabel] at e
    exact τ.injective (h.slab k hk t ht _ _ e)

lemma inv_mul_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : 0 < a * b⁻¹ := mul_pos ha (inv_pos.2 hb)

/-- Two vertices on one half-plane of a second closed braid are on one half-plane of the first. -/
lemma AngData.page_eq {σ' : Equiv.Perm (Fin (m' + 1))} {D' : Fin (m' + 1) → ℕ → ℝ × ℝ}
    (h : AngData M σ d D) (h' : AngData M' σ' d' D') {a b : Fin (m + 1)} {p q : Fin (m' + 1)} {k l k' : ℕ}
    (hk : k < M) (hl : l < M) (hk' : k' < M') (e1 : angVert d' D' p k' = angVert d D a k)
    (e2 : angVert d' D' q k' = angVert d D b l) : k = l := by
  have r1 := (angVert_eq_smul e1 (h'.pos _ _ hk') (h.pos _ _ hk)).2
  have r2 := (angVert_eq_smul e2 (h'.pos _ _ hk') (h.pos _ _ hl)).2
  exact sectors_eq h.sec hk hl (inv_mul_pos (h'.pos _ _ hk') (h.pos _ _ hk))
    (inv_mul_pos (h'.pos _ _ hk') (h.pos _ _ hl)) (r1.symm.trans r2)

lemma strands_le {σ' : Equiv.Perm (Fin (m' + 1))} {D' : Fin (m' + 1) → ℕ → ℝ × ℝ}
    (h : AngData M σ d D) (h' : AngData M' σ' d' D') (e : angEdges M σ d D ⊆ angEdges M' σ' d' D') :
    m ≤ m' := by
  have hM : 0 < M := by have := h.three; omega
  have H : ∀ p : Fin (m + 1), ∃ q : Fin (m' + 1), ∃ k < M', angVert d D p 0 = angVert d' D' q k := fun p => by
    obtain ⟨q, k, hk, hq⟩ := e ⟨p, 0, hM, rfl⟩
    exact ⟨q, k, hk, congrArg Prod.fst hq⟩
  choose q k hk hq using H
  have inj : Function.Injective q := fun p p' hp => by
    have hkk : k p = k p' := h'.page_eq h (hk p) (hk p') hM (hq p) (hq p')
    exact (h.vert_inj hM hM ((hq p).trans ((by rw [hp, hkk] : _ = _).trans (hq p').symm))).1
  have := Fintype.card_le_of_injective q inj
  simpa using this

/-- **The number of strands is given by the edges.** -/
theorem angEdges_strands {σ' : Equiv.Perm (Fin (m' + 1))} {D' : Fin (m' + 1) → ℕ → ℝ × ℝ}
    (h : AngData M σ d D) (h' : AngData M' σ' d' D') (e : angEdges M σ d D = angEdges M' σ' d' D') :
    m = m' := le_antisymm (strands_le h h' e.subset) (strands_le h' h e.superset)

/-- **Data with the same edges have the same class.** -/
theorem locClass_of_edges (hMV : MoveVertexAll) {σ' : Equiv.Perm (Fin (m' + 1))}
    {D' : Fin (m' + 1) → ℕ → ℝ × ℝ} (h : AngData M σ d D) (h' : AngData M' σ' d' D')
    (e : angEdges M σ d D = angEdges M' σ' d' D') (h₀ : LocClass M σ D β) (h₁ : LocClass M' σ' D' β') :
    β = β' := by
  obtain rfl := angEdges_strands h h' e
  have hM := h.three
  obtain ⟨rfl, j, hj, τ, rfl, hV⟩ := passMatch (Nat.succ_pos m) h.three h'.three h.inj h'.inj
    (by rw [passClosure_dedges, passClosure_dedges]; exact e)
    (fun p q a b k l k' hk hl hk' e1 e2 => h.page_eq h' hk hl hk' e1 e2)
    (fun p q a b k k' l' hk hk' hl' e1 e2 => h'.page_eq h hk' hl' hk e1.symm e2.symm)
  have hr := h.rot hj
  -- the scale
  let f : Fin (m + 1) → ℕ → ℝ := fun p k => (D' p k).1 * (rotV M' j σ D (τ p) k).1⁻¹
  have hf : ∀ p k, k < M' → D' p k = f p k • rotV M' j σ D (τ p) k ∧
      d' k = f p k • d (AngRead.sh M' j k) := fun p k hk => by
    have e1 : angVert d' D' p k = angVert (fun k => d (AngRead.sh M' j k)) (rotV M' j σ D) (τ p) k := by
      rw [rot_vert, hV p k hk]
      unfold rotV AngRead.tw AngRead.sh; split_ifs <;> rfl
    exact angVert_eq_smul e1 (h'.pos _ _ hk) (hr.pos _ _ hk)
  have hc : ∀ k, k < M' → 0 < f 0 k := fun k hk => inv_mul_pos (h'.pos _ _ hk) (hr.pos _ _ hk)
  have hfc : ∀ p k, k < M' → f p k = f 0 k := fun p k hk =>
    smul_left_injective ℝ (ne_zero_of_det2_pos (hr.det k hk))
      ((hf p k hk).2.symm.trans (hf 0 k hk).2)
  have hD : ∀ p k, k < M' →
      scaleD (f 0) (fun p k => rotV M' j σ D (τ p) k) p k = D' p k := fun p k hk => by
    rw [(hf p k hk).1, hfc p k hk]; rfl
  obtain ⟨β₁, k1⟩ := box_class (hMV _ _ _ _) hr
  obtain ⟨β₂, k2⟩ := box_class (hMV _ _ _ _) (hr.relabel τ)
  rw [locClass_rotV hM hj h₀ k1, locClass_relabel hM τ k1 k2]
  exact locClass_scale hMV (hr.relabel τ) hc k2 (locClass_congr hD h₁)

end QOU.MathlibExt.PL
