/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Pages
import BraidKnotOctonion.Topology.PL.Braiding.AngularRotate

set_option autoImplicit false

/-!
# Which half-plane comes first

The half-planes of an angular closed braid can be counted from any of them: the rotated data
(`rotV`) give the same directed edges (`AngData.rot`). So we may ask that the end `b` of the innermost
edge lies on the first half-plane, and its start `a` on the last one (`Paged.exists_last`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Bridge

variable {m M j : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (m + 1) → ℕ → ℝ × ℝ}
  {L' : PolygonalLink ℝ (Fin 3 → ℝ)} {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b u v : Fin 3 → ℝ} {κ : ℝ}

lemma sh_next (hj : j < M) {k : ℕ} (hk : k < M) :
    angDirNext M (fun k => d (AngRead.sh M j k)) k = angDirNext M d (AngRead.sh M j k) := by
  unfold angDirNext AngRead.sh
  by_cases h1 : k + j < M <;> by_cases h2 : k + 1 < M <;> simp only [h1, h2, if_true, if_false]
  · by_cases h3 : k + 1 + j < M
    · rw [if_pos h3, if_pos (by omega)]; congr 1; omega
    · rw [if_neg h3, if_neg (by omega)]; congr 1; omega
  · have : j = 0 := by omega
    subst this; rw [if_pos (by omega), if_neg (by omega)]
  · rw [if_neg (by omega), if_pos (by omega)]; congr 1; omega
  · rw [if_pos (by omega), if_pos (by omega)]; congr 1; omega

lemma sh_inj {k k' : ℕ} (hk : k < M) (hk' : k' < M) (h : AngRead.sh M j k = AngRead.sh M j k') : k = k' := by
  unfold AngRead.sh at h; split_ifs at h <;> omega

lemma sh_surj (hj : j < M) {k : ℕ} (hk : k < M) : ∃ k' < M, AngRead.sh M j k' = k := by
  by_cases h : j ≤ k
  · exact ⟨k - j, by omega, by unfold AngRead.sh; rw [if_pos (by omega)]; omega⟩
  · exact ⟨k + M - j, by omega, by unfold AngRead.sh; rw [if_neg (by omega)]; omega⟩

/-- **Counting the half-planes from another one.** -/
theorem AngData.rot (h : AngData M σ d D) (hj : j < M) :
    AngData M σ (fun k => d (AngRead.sh M j k)) (rotV M j σ D) where
  three := h.three
  pos p k hk := by rw [AngRead.rot_data]; exact h.pos _ _ (AngRead.sh_lt hj hk)
  det k hk := by rw [sh_next hj hk]; exact h.det _ (AngRead.sh_lt hj hk)
  sec k k' hk hk' α β α' β' h1 h2 h3 h4 e := by
    rw [sh_next hj hk, sh_next hj hk'] at e
    exact sh_inj hk hk' (h.sec _ _ (AngRead.sh_lt hj hk) (AngRead.sh_lt hj hk') α β α' β' h1 h2 h3 h4 e)
  slab k hk t ht p p' e := by
    rw [AngRead.rot_data, AngRead.rot_data, AngRead.rot_next hj p hk, AngRead.rot_next hj p' hk] at e
    exact (AngRead.tw M j σ k).injective (h.slab _ (AngRead.sh_lt hj hk) t ht _ _ e)

lemma rot_vert (p : Fin (m + 1)) (k : ℕ) : angVert (fun k => d (AngRead.sh M j k)) (rotV M j σ D) p k =
    angVert d D (AngRead.tw M j σ k p) (AngRead.sh M j k) := by
  unfold angVert; rw [AngRead.rot_data]

lemma rot_passNext (hj : j < M) (p : Fin (m + 1)) {k : ℕ} (hk : k < M) :
    passNext M σ (angVert (fun k => d (AngRead.sh M j k)) (rotV M j σ D)) p k =
      passNext M σ (angVert d D) (AngRead.tw M j σ k p) (AngRead.sh M j k) := by
  rw [angVert_passNext, angVert_passNext, AngRead.rot_next hj p hk, sh_next hj hk]

lemma rot_edges (hj : j < M) :
    angEdges M σ (fun k => d (AngRead.sh M j k)) (rotV M j σ D) = angEdges M σ d D := by
  ext e
  constructor
  · rintro ⟨p, k, hk, rfl⟩
    exact ⟨_, _, AngRead.sh_lt hj hk, by rw [rot_vert, rot_passNext hj p hk]⟩
  · rintro ⟨p, k, hk, rfl⟩
    obtain ⟨k', hk', rfl⟩ := sh_surj hj hk
    refine ⟨(AngRead.tw M j σ k').symm p, k', hk', ?_⟩
    rw [rot_vert, rot_passNext hj _ hk', Equiv.apply_symm_apply]

/-- **The innermost edge crosses from the last half-plane to the first one.** -/
theorem Paged.exists_last (h : Paged M σ d D L' S a b u v κ) :
    ∃ (d' : ℕ → ℝ × ℝ) (D' : Fin (m + 1) → ℕ → ℝ × ℝ) (h' : Paged M σ d' D' L' S a b u v κ)
      (s : Fin (m + 1)), h'.ang.link.dedges = h.ang.link.dedges ∧ a = angVert d' D' s (M - 1) ∧
        b = angVert d' D' (σ s) 0 := by
  have hM := h.ang.three
  have hab : (a, b) ∈ h.ang.link.dedges := by rw [h.tp.eq]; exact mem_insert _ _
  rw [h.ang.link_dedges] at hab
  obtain ⟨r, i, hi, e⟩ := hab
  obtain ⟨j, hj, hji⟩ : ∃ j < M, AngRead.sh M j (M - 1) = i := by
    by_cases h1 : i + 1 < M
    · exact ⟨i + 1, h1, by unfold AngRead.sh; rw [if_neg (by omega)]; omega⟩
    · exact ⟨0, by omega, by unfold AngRead.sh; rw [if_pos (by omega)]; omega⟩
  have hr := h.ang.rot hj
  have he : hr.link.dedges = h.ang.link.dedges := by
    rw [hr.link_dedges, h.ang.link_dedges, rot_edges hj]
  have page : ∀ {x : ℝ × ℝ}, (∃ k < M, ∃ l : ℝ, 0 < l ∧ d k = l • x) →
      ∃ k < M, ∃ l : ℝ, 0 < l ∧ d (AngRead.sh M j k) = l • x := by
    rintro x ⟨k, hk, l, hl, e⟩
    obtain ⟨k', hk', rfl⟩ := sh_surj hj hk
    exact ⟨k', hk', l, hl, e⟩
  refine ⟨_, _, ⟨hr, { h.tp with hL := hr.braided, eq := he.trans h.tp.eq }, h.pos, h.lt, h.ap, h.bp, h.qa,
    h.qb, page h.pageP, page h.pageQ⟩, (AngRead.tw M j σ (M - 1)).symm r, he, ?_, ?_⟩
  · rw [rot_vert, Equiv.apply_symm_apply, hji]; exact congrArg Prod.fst e
  · have h1 := rot_passNext (d := d) (D := D) (σ := σ) hj ((AngRead.tw M j σ (M - 1)).symm r)
      (show M - 1 < M by omega)
    rw [Equiv.apply_symm_apply, hji] at h1
    rw [show b = passNext M σ (angVert d D) r i from congrArg Prod.snd e, ← h1, passNext,
      if_neg (by omega)]

end QOU.MathlibExt.PL
