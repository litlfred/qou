/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.OrientationIndex

set_option autoImplicit false

/-!
# Triangles at different heights around one axis

* `angData₃` : `m + 1` triangles of different sizes at different heights are a closed braid on `m + 1` strands,
* `reads₃` : it reads the empty word,
* `isSplit₃` : for two or more triangles this link is split.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open PolygonalLink

/-- Three directions around the axis. -/
def dir₃ (k : ℕ) : ℝ × ℝ := if k = 0 then (1, 0) else if k = 1 then (-1, 1) else (0, -1)

/-- Circles of different sizes at different heights. -/
noncomputable def dat₃ {m : ℕ} (p : Fin (m + 1)) (_ : ℕ) : ℝ × ℝ := ((p.1 : ℝ) + 1, p.1)

lemma angData₃ (m : ℕ) : AngData 3 (1 : Equiv.Perm (Fin (m + 1))) dir₃ dat₃ := by
  have next : ∀ (p : Fin (m + 1)) k, angDataNext 3 (1 : Equiv.Perm (Fin (m + 1))) dat₃ p k = dat₃ p k := fun p k => by
    unfold angDataNext; split_ifs <;> rfl
  refine ⟨le_rfl, fun p k _ => by unfold dat₃; positivity, fun k hk => ?_, ?_, ?_⟩
  · interval_cases k <;> simp [dir₃, angDirNext, det2]
  · intro k k' hk hk' α β α' β' h1 h2 h3 h4 e
    interval_cases k <;> interval_cases k' <;> simp [dir₃, angDirNext, Prod.ext_iff] at e ⊢ <;> linarith [e.1, e.2]
  · intro k _ t _ p p' e
    rw [next, next, ← add_smul, ← add_smul, sub_add_cancel, one_smul, one_smul] at e
    have := (Prod.ext_iff.1 e).2
    exact Fin.ext (Nat.cast_injective this)

lemma next₃ {m : ℕ} (p : Fin (m + 1)) (k : ℕ) : angDataNext 3 (1 : Equiv.Perm (Fin (m + 1))) dat₃ p k = dat₃ p k := by
  unfold angDataNext; split_ifs <;> rfl

lemma reads₃ (m : ℕ) : Reads (angData₃ m).link ([] : List (Fin m × Bool)) := by
  have ns : ∀ k p q, ¬ AngRead.Swaps 3 (1 : Equiv.Perm (Fin (m + 1))) dat₃ k p q := fun k p q h => by
    obtain ⟨h1, h2⟩ := h
    rw [next₃, next₃] at h2; exact lt_asymm h1 h2
  have A := angData₃ m
  refine ⟨3, le_rfl, 1, dir₃, dat₃, A.inj, A.pos, A.det, A.sec, ⟨fun k _ p q h => ?_, fun k _ p q p' q' h => (ns _ _ _ h).elim⟩, rfl, ?_⟩
  · have h : (p.1 : ℝ) + 1 = q.1 + 1 := h
    exact Fin.ext (Nat.cast_injective (add_right_cancel h))
  · unfold AngRead.word
    rw [List.filterMap_eq_nil_iff]
    intro k _
    unfold AngRead.letter
    rw [dif_neg]
    rintro ⟨p, q, h⟩; exact ns _ _ _ h

lemma height₃ {m : ℕ} (p : Fin (m + 1)) (k : ℕ) : angVert dir₃ dat₃ p k 2 = ((p.1 : ℝ) + 1)⁻¹ * p.1 := rfl

lemma low₃ {m : ℕ} (k : ℕ) : angVert dir₃ dat₃ (0 : Fin (m + 1)) k 2 < 1 / 4 := by
  rw [height₃]; simp

lemma high₃ {m : ℕ} {p : Fin (m + 1)} (k : ℕ) (hp : p ≠ 0) : 1 / 4 < angVert dir₃ dat₃ p k 2 := by
  have h1 : (1 : ℝ) ≤ p.1 := by exact_mod_cast Nat.one_le_iff_ne_zero.2 fun h => hp (Fin.ext h)
  rw [height₃, inv_mul_eq_div, lt_div_iff₀ (by linarith)]
  linarith

lemma IsSplit.of_deltaEquiv {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : IsSplit L') (e : DeltaEquiv L L') : IsSplit L := by
  obtain ⟨N, φ, c, h1, h2⟩ := h
  exact ⟨N, φ, c, .trans _ _ _ e h1, h2⟩

/-- **Two or more triangles at different heights are a split link.** -/
theorem isSplit₃ (m : ℕ) : IsSplit (angData₃ (m + 1)).link := by
  have mem := (angData₃ (m + 1)).link_dedges
  have start : ∀ p : Fin (m + 2), (angVert dir₃ dat₃ p 0, passNext 3 1 (angVert dir₃ dat₃) p 0) ∈ (angData₃ (m + 1)).link.dedges := fun p => by
    rw [mem]; exact ⟨p, 0, by omega, rfl⟩
  have h0 : (1 : Fin (m + 2)) ≠ 0 := one_ne_zero
  refine ⟨(angData₃ (m + 1)).link, LinearMap.proj 2, 1 / 4, .refl _, ?_, ⟨_, start 0, low₃ 0⟩, ⟨_, start 1, high₃ 0 h0⟩⟩
  rw [mem]
  rintro _ ⟨p, k, -, rfl⟩
  obtain ⟨k', h⟩ : ∃ k', passNext 3 (1 : Equiv.Perm (Fin (m + 2))) (angVert dir₃ dat₃) p k = angVert dir₃ dat₃ p k' := by
    unfold passNext; split_ifs
    exacts [⟨_, rfl⟩, ⟨0, rfl⟩]
  rw [h]
  by_cases hp : p = 0
  · subst hp; exact .inl ⟨low₃ _, low₃ _⟩
  · exact .inr ⟨high₃ _ hp, high₃ _ hp⟩

end QOU.MathlibExt.PL
