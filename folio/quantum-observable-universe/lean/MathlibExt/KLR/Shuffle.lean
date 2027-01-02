/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Independence
import HeckeTemperleyLieb.LengthAdditive
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Shuffles: the minimal coset representatives of `S_m × S_n` in `S_{m+n}`

A permutation `d` of `m + n` places is a *shuffle* if it is increasing on the first `m` places and
on the last `n`. Every permutation is `d * (w₁ × w₂)` in exactly one way, with `d` a shuffle
(`shuffleEquiv`), and the numbers of inversions add up (`invCount_shuffle_mul`). So a reduced word
of `d`, one of `w₁` and one of `w₂`, moved to the last strands, give a reduced word of the product
(`isRed_shuffle`).
-/

namespace MathlibExt.KLR

open Equiv QOU.Hecke.Inversions

variable {m n : ℕ}

/-- The permutation that acts by `w₁` on the first `m` places and by `w₂` on the last `n`. -/
def blockPerm (w₁ : Perm (Fin m)) (w₂ : Perm (Fin n)) : Perm (Fin (m + n)) :=
  finSumFinEquiv.permCongr (Equiv.sumCongr w₁ w₂)

@[simp] theorem blockPerm_castAdd (w₁ : Perm (Fin m)) (w₂ : Perm (Fin n)) (i : Fin m) :
    blockPerm w₁ w₂ (Fin.castAdd n i) = Fin.castAdd n (w₁ i) := by
  simp [blockPerm, Equiv.permCongr_apply]

@[simp] theorem blockPerm_natAdd (w₁ : Perm (Fin m)) (w₂ : Perm (Fin n)) (i : Fin n) :
    blockPerm w₁ w₂ (Fin.natAdd m i) = Fin.natAdd m (w₂ i) := by
  simp [blockPerm, Equiv.permCongr_apply]

theorem perm_ext_blocks {σ τ : Perm (Fin (m + n))}
    (h1 : ∀ i, σ (Fin.castAdd n i) = τ (Fin.castAdd n i))
    (h2 : ∀ i, σ (Fin.natAdd m i) = τ (Fin.natAdd m i)) : σ = τ :=
  Equiv.ext fun i => Fin.addCases h1 h2 i

theorem blockPerm_mul (w₁ v₁ : Perm (Fin m)) (w₂ v₂ : Perm (Fin n)) :
    blockPerm w₁ w₂ * blockPerm v₁ v₂ = blockPerm (w₁ * v₁) (w₂ * v₂) :=
  perm_ext_blocks (fun i => by simp) fun i => by simp

theorem blockPerm_one : blockPerm (1 : Perm (Fin m)) (1 : Perm (Fin n)) = 1 :=
  perm_ext_blocks (fun i => by simp) fun i => by simp

theorem sw_left {r : ℕ} (hr : r + 1 < m) : sw (m + n) r = blockPerm (sw m r) 1 := by
  rw [sw_of_lt (by omega), sw_of_lt hr]
  refine perm_ext_blocks (fun i => ?_) fun i => ?_
  · rw [blockPerm_castAdd, Fin.ext_iff]
    simp only [swap_apply_def, Fin.ext_iff, Fin.coe_castAdd]
    split_ifs <;> simp_all
  · rw [blockPerm_natAdd, swap_apply_of_ne_of_ne] <;> simp [Fin.ext_iff] <;> omega

theorem sw_right {r : ℕ} (hr : r + 1 < n) : sw (m + n) (m + r) = blockPerm 1 (sw n r) := by
  rw [sw_of_lt (by omega), sw_of_lt hr]
  refine perm_ext_blocks (fun i => ?_) fun i => ?_
  · rw [blockPerm_castAdd, swap_apply_of_ne_of_ne] <;> simp [Fin.ext_iff] <;> omega
  · rw [blockPerm_natAdd, Fin.ext_iff]
    simp only [swap_apply_def, Fin.ext_iff, Fin.coe_natAdd]
    split_ifs <;> simp_all <;> omega

theorem wordPerm_left {L : List ℕ} (hL : ∀ r ∈ L, r + 1 < m) :
    wordPerm (m + n) L = blockPerm (wordPerm m L) 1 := by
  induction L with
  | nil => exact blockPerm_one.symm
  | cons r L ih =>
    rw [wordPerm_cons, wordPerm_cons, ih fun s hs => hL s (List.mem_cons_of_mem _ hs),
      sw_left (hL r (List.mem_cons_self ..)), blockPerm_mul, one_mul]

theorem wordPerm_right {L : List ℕ} (hL : ∀ r ∈ L, r + 1 < n) :
    wordPerm (m + n) (L.map (m + ·)) = blockPerm 1 (wordPerm n L) := by
  induction L with
  | nil => exact blockPerm_one.symm
  | cons r L ih =>
    rw [List.map_cons, wordPerm_cons, wordPerm_cons,
      ih fun s hs => hL s (List.mem_cons_of_mem _ hs),
      sw_right (hL r (List.mem_cons_self ..)), blockPerm_mul, one_mul]

/-! ## Inversions of a block permutation -/

theorem le_invCount_blockPerm (w₁ : Perm (Fin m)) (w₂ : Perm (Fin n)) :
    invCount w₁ + invCount w₂ ≤ invCount (blockPerm w₁ w₂) := by
  let f₁ : Fin m × Fin m ↪ Fin (m + n) × Fin (m + n) :=
    (Fin.castAddEmb n).prodMap (Fin.castAddEmb n)
  let f₂ : Fin n × Fin n ↪ Fin (m + n) × Fin (m + n) :=
    (Fin.natAddEmb m).prodMap (Fin.natAddEmb m)
  have hd : Disjoint ((invSet w₁).map f₁) ((invSet w₂).map f₂) := by
    rw [Finset.disjoint_left]
    intro p h1 h2
    obtain ⟨q, _, rfl⟩ := Finset.mem_map.1 h1
    obtain ⟨q', _, h⟩ := Finset.mem_map.1 h2
    have h3 := congrArg (fun p => (p.1 : ℕ)) h
    simp [f₁, f₂] at h3
    omega
  rw [invCount, invCount, ← Finset.card_map f₁, ← Finset.card_map f₂,
    ← Finset.card_union_of_disjoint hd]
  refine Finset.card_le_card fun p hp => ?_
  rcases Finset.mem_union.1 hp with hp | hp
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_map.1 hp
    rw [mem_invSet] at hq ⊢
    change Fin.castAdd n q.1 < Fin.castAdd n q.2 ∧
      blockPerm w₁ w₂ (Fin.castAdd n q.2) < blockPerm w₁ w₂ (Fin.castAdd n q.1)
    rw [blockPerm_castAdd, blockPerm_castAdd]
    exact hq
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_map.1 hp
    rw [mem_invSet] at hq ⊢
    change Fin.natAdd m q.1 < Fin.natAdd m q.2 ∧
      blockPerm w₁ w₂ (Fin.natAdd m q.2) < blockPerm w₁ w₂ (Fin.natAdd m q.1)
    rw [blockPerm_natAdd, blockPerm_natAdd]
    exact ⟨Nat.add_lt_add_left hq.1 m, Nat.add_lt_add_left hq.2 m⟩

/-! ## Shuffles -/

/-- A shuffle: a permutation that increases on the first `m` places and on the last `n`. -/
def IsShuffle (m n : ℕ) (d : Perm (Fin (m + n))) : Prop :=
  (∀ i j : Fin m, i < j → d (Fin.castAdd n i) < d (Fin.castAdd n j)) ∧
    ∀ i j : Fin n, i < j → d (Fin.natAdd m i) < d (Fin.natAdd m j)

instance (m n : ℕ) : DecidablePred (IsShuffle m n) := fun d =>
  inferInstanceAs (Decidable ((∀ i j : Fin m, i < j → d (Fin.castAdd n i) < d (Fin.castAdd n j)) ∧
    ∀ i j : Fin n, i < j → d (Fin.natAdd m i) < d (Fin.natAdd m j)))

/-- The shuffles. -/
abbrev Shuffles (m n : ℕ) : Type := {d : Perm (Fin (m + n)) // IsShuffle m n d}

/-- **Lengths add up.** -/
theorem invCount_shuffle_mul {d : Perm (Fin (m + n))} (hd : IsShuffle m n d) (w₁ : Perm (Fin m))
    (w₂ : Perm (Fin n)) : invCount (d * blockPerm w₁ w₂) =
      invCount d + invCount (blockPerm w₁ w₂) := by
  rcases Nat.eq_zero_or_pos (m + n) with h0 | h0
  · have : IsEmpty (Fin (m + n)) := by rw [h0]; infer_instance
    rw [Subsingleton.elim (d * blockPerm w₁ w₂) 1, Subsingleton.elim d 1,
      Subsingleton.elim (blockPerm w₁ w₂) 1, invCount_one]
  obtain ⟨N, hN⟩ : ∃ N, m + n = N + 1 := ⟨m + n - 1, by omega⟩
  have key : ∀ {M : ℕ} (_ : M = N + 1) (u v : Perm (Fin M)), invSet v ⊆ invSet (u * v) →
      invCount (u * v) = invCount u + invCount v := by
    rintro _ rfl u v h
    have h1 := (length_mul_eq_add_iff u v).2 h
    rwa [length_eq_invCount, length_eq_invCount, length_eq_invCount] at h1
  refine key hN _ _ fun p hp => ?_
  rw [mem_invSet] at hp ⊢
  refine ⟨hp.1, ?_⟩
  obtain ⟨a, b⟩ := p
  obtain ⟨h1, h2⟩ := hp
  change a < b at h1
  change blockPerm w₁ w₂ b < blockPerm w₁ w₂ a at h2
  change d (blockPerm w₁ w₂ b) < d (blockPerm w₁ w₂ a)
  induction a using Fin.addCases with
  | left i =>
    induction b using Fin.addCases with
    | left j =>
      rw [blockPerm_castAdd, blockPerm_castAdd] at h2 ⊢
      exact hd.1 _ _ h2
    | right j =>
      rw [blockPerm_castAdd, blockPerm_natAdd, Fin.lt_def, Fin.coe_castAdd, Fin.coe_natAdd] at h2
      omega
  | right i =>
    induction b using Fin.addCases with
    | left j =>
      rw [Fin.lt_def, Fin.coe_castAdd, Fin.coe_natAdd] at h1
      omega
    | right j =>
      rw [blockPerm_natAdd, blockPerm_natAdd] at h2 ⊢
      refine hd.2 _ _ ?_
      rw [Fin.lt_def, Fin.coe_natAdd, Fin.coe_natAdd] at h2
      rw [Fin.lt_def]; omega

theorem eq_of_strictMono_comp {M : ℕ} {f g : Fin m → Fin M} (hf : ∀ i j, i < j → f i < f j)
    (hg : ∀ i j, i < j → g i < g j) {w v : Perm (Fin m)} (h : ∀ i, f (w i) = g (v i)) : w = v := by
  have hf' : StrictMono f := fun i j => hf i j
  have h1 : StrictMono (w * v⁻¹) := fun i j hij => by
    have h2 := hg i j hij
    have h3 : ∀ i, g i = f ((w * v⁻¹) i) := fun i => by
      rw [Perm.mul_apply, h, Perm.inv_def, Equiv.apply_symm_apply]
    rw [h3, h3] at h2
    exact hf'.lt_iff_lt.1 h2
  exact mul_inv_eq_one.1 (eq_one_of_strictMono h1)

theorem shuffle_mul_injective : Function.Injective
    fun t : Shuffles m n × Perm (Fin m) × Perm (Fin n) => t.1.1 * blockPerm t.2.1 t.2.2 := by
  rintro ⟨⟨d, hd⟩, w₁, w₂⟩ ⟨⟨d', hd'⟩, v₁, v₂⟩ h
  change d * blockPerm w₁ w₂ = d' * blockPerm v₁ v₂ at h
  have h1 : w₁ = v₁ := eq_of_strictMono_comp hd.1 hd'.1 fun i => by
    simpa using Equiv.congr_fun h (Fin.castAdd n i)
  have h2 : w₂ = v₂ := eq_of_strictMono_comp hd.2 hd'.2 fun i => by
    simpa using Equiv.congr_fun h (Fin.natAdd m i)
  subst h1 h2
  have h3 : d = d' := mul_right_cancel h
  subst h3
  rfl

theorem shuffle_mul_surjective : Function.Surjective
    fun t : Shuffles m n × Perm (Fin m) × Perm (Fin n) => t.1.1 * blockPerm t.2.1 t.2.2 := by
  intro σ
  let f : Fin m → Fin (m + n) := fun i => σ (Fin.castAdd n i)
  let g : Fin n → Fin (m + n) := fun i => σ (Fin.natAdd m i)
  have hf : Function.Injective f := σ.injective.comp (Fin.castAdd_injective m n)
  have hg : Function.Injective g := σ.injective.comp (Fin.natAdd_injective n m)
  refine ⟨⟨⟨σ * blockPerm (Tuple.sort f) (Tuple.sort g), ?_, ?_⟩, (Tuple.sort f)⁻¹,
    (Tuple.sort g)⁻¹⟩, ?_⟩
  · intro i j hij
    rw [Perm.mul_apply, Perm.mul_apply, blockPerm_castAdd, blockPerm_castAdd]
    exact ((Tuple.monotone_sort f).strictMono_of_injective
      (hf.comp (Tuple.sort f).injective)) hij
  · intro i j hij
    rw [Perm.mul_apply, Perm.mul_apply, blockPerm_natAdd, blockPerm_natAdd]
    exact ((Tuple.monotone_sort g).strictMono_of_injective
      (hg.comp (Tuple.sort g).injective)) hij
  · change σ * _ * _ = σ
    rw [mul_assoc, blockPerm_mul, mul_inv_cancel, mul_inv_cancel, blockPerm_one, mul_one]

/-- **Every permutation is a shuffle times a block permutation, in one way.** -/
noncomputable def shuffleEquiv (m n : ℕ) :
    Shuffles m n × Perm (Fin m) × Perm (Fin n) ≃ Perm (Fin (m + n)) :=
  Equiv.ofBijective _ ⟨shuffle_mul_injective, shuffle_mul_surjective⟩

theorem shuffleEquiv_apply (d : Shuffles m n) (w₁ : Perm (Fin m)) (w₂ : Perm (Fin n)) :
    shuffleEquiv m n (d, w₁, w₂) = d.1 * blockPerm w₁ w₂ := rfl

/-- **Reduced words** of a shuffle and of two permutations give a reduced word of the product. -/
theorem isRed_shuffle {d : Shuffles m n} {L L₁ L₂ : List ℕ} (hL : IsRed (m + n) L)
    (hd : wordPerm (m + n) L = d.1) (h₁ : IsRed m L₁) (h₂ : IsRed n L₂) :
    IsRed (m + n) (L ++ (L₁ ++ L₂.map (m + ·))) ∧
      wordPerm (m + n) (L ++ (L₁ ++ L₂.map (m + ·))) =
        d.1 * blockPerm (wordPerm m L₁) (wordPerm n L₂) := by
  have hlet : ∀ r ∈ L₁ ++ L₂.map (m + ·), r + 1 < m + n := by
    intro r hr
    rcases List.mem_append.1 hr with hr | hr
    · have := h₁.1 r hr; omega
    · obtain ⟨s, hs, rfl⟩ := List.mem_map.1 hr
      have := h₂.1 s hs; omega
  have hw : wordPerm (m + n) (L₁ ++ L₂.map (m + ·)) =
      blockPerm (wordPerm m L₁) (wordPerm n L₂) := by
    rw [wordPerm_append, wordPerm_left h₁.1, wordPerm_right h₂.1, blockPerm_mul, mul_one, one_mul]
  have hw' : wordPerm (m + n) (L ++ (L₁ ++ L₂.map (m + ·))) =
      d.1 * blockPerm (wordPerm m L₁) (wordPerm n L₂) := by rw [wordPerm_append, hd, hw]
  refine ⟨⟨fun r hr => ?_, ?_⟩, hw'⟩
  · rcases List.mem_append.1 hr with hr | hr
    · exact hL.1 r hr
    · exact hlet r hr
  · have h3 := le_invCount_blockPerm (wordPerm m L₁) (wordPerm n L₂)
    have h4 := invCount_wordPerm_le hlet
    rw [hw] at h4
    rw [hw', invCount_shuffle_mul d.2, ← hd, hL.2]
    rw [h₁.2, h₂.2] at h3
    simp only [List.length_append, List.length_map] at h4 ⊢
    omega

end MathlibExt.KLR
