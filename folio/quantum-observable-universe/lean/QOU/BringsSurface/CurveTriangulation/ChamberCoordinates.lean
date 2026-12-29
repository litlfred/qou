import QOU.BringsSurface.CurveTriangulation.ChamberTable
import Mathlib.Tactic

/-!
# Coordinates in a chamber
-/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open CentralExtension.Cech.Bring

variable {K : Type*} [CommRing K]

/-- The point of the chamber `i` with weight `a` at the first corner, `2 b` at the second and `2 c` at
the third, in the barycentric coordinates of the triangulation. -/
def psi (i : Fin 240) (a b c : K) : Fin 24 → K := fun x =>
  a * (if x = v5 i then 1 else 0) + b * ((if x = r1 i then 1 else 0) + if x = r2 i then 1 else 0) +
    c * ((if x = r1 i then 1 else 0) + if x = u1 i then 1 else 0)

theorem r1_ne_u1 (i : Fin 240) : r1 i ≠ u1 i := fun h => by
  have := ram1 i; have := unram i; rw [h] at *; omega

theorem r2_ne_u1 (i : Fin 240) : r2 i ≠ u1 i := fun h => by
  have := ram2 i; have := unram i; rw [h] at *; omega

theorem mid4_set : ∀ i, ({r1 (n5 i), r2 (n5 i)} : Finset (Fin 24)) = {r1 i, r2 i} ∧
    ({r1 (n2 i), r2 (n2 i)} : Finset (Fin 24)) = {r1 i, r2 i} := by decide +kernel
theorem mid2_pair : ∀ i, (r1 (n5 i) = r1 i ∧ u1 (n5 i) = u1 i) ∧ (r1 (n4 i) = r1 i ∧ u1 (n4 i) = u1 i) := by
  decide +kernel

theorem ind_pair (i : Fin 240) (x : Fin 24) :
    ((if x = r1 i then (1 : K) else 0) + if x = r2 i then 1 else 0) =
      if x ∈ ({r1 i, r2 i} : Finset (Fin 24)) then 1 else 0 := by
  have h := r1_ne_r2 i
  by_cases h1 : x = r1 i
  · subst h1; simp [h]
  · by_cases h2 : x = r2 i
    · subst h2; simp [h.symm]
    · simp [h1, h2]

/-- **Points with the same corners.** The point depends only on the corners with nonzero weight. -/
theorem psi_congr {i j : Fin 240} {a b c : K} (h5 : a ≠ 0 → w5 i = w5 j) (h4 : b ≠ 0 → w4 i = w4 j)
    (h2 : c ≠ 0 → w2 i = w2 j) : psi i a b c = psi j a b c := by
  funext x
  have e5 : a * (if x = v5 i then 1 else 0) = a * (if x = v5 j then 1 else 0) := by
    by_cases ha : a = 0
    · rw [ha, zero_mul, zero_mul]
    have := h5 ha
    rw [w5_eq, w5_eq] at this
    rw [Fin.ext this]
  have e4 : b * ((if x = r1 i then 1 else 0) + if x = r2 i then 1 else 0) =
      b * ((if x = r1 j then 1 else 0) + if x = r2 j then 1 else 0) := by
    by_cases hb : b = 0
    · rw [hb, zero_mul, zero_mul]
    rw [ind_pair, ind_pair, eq_of_w4 (fun i => ({r1 i, r2 i} : Finset (Fin 24))) (fun i => (mid4_set i).1)
      (fun i => (mid4_set i).2) (h4 hb)]
  have e2 : c * ((if x = r1 i then 1 else 0) + if x = u1 i then 1 else 0) =
      c * ((if x = r1 j then 1 else 0) + if x = u1 j then 1 else 0) := by
    by_cases hc : c = 0
    · rw [hc, zero_mul, zero_mul]
    have := eq_of_w2 (fun i => (r1 i, u1 i)) (fun i => Prod.ext (mid2_pair i).1.1 (mid2_pair i).1.2)
      (fun i => Prod.ext (mid2_pair i).2.1 (mid2_pair i).2.2) (h2 hc)
    have t1 : r1 i = r1 j := (Prod.ext_iff.1 this).1
    have t2 : u1 i = u1 j := (Prod.ext_iff.1 this).2
    rw [t1, t2]
  simp only [psi, e5, e4, e2]

theorem psi_off (i : Fin 240) (a b c : K) {x : Fin 24} (h1 : x ≠ r1 i) (h2 : x ≠ r2 i) (h3 : x ≠ u1 i) :
    psi i a b c x = 0 := by
  have h5 : x ≠ v5 i := by rcases v5_cases i with h | h <;> rw [h] <;> assumption
  simp [psi, h1, h2, h3, h5]

theorem psi_r2 (i : Fin 240) (a b c : K) : psi i a b c (r2 i) = b := by
  have h1 := (r1_ne_r2 i).symm
  have h3 := r2_ne_u1 i
  have h5 : r2 i ≠ v5 i := by rcases v5_cases i with h | h <;> rw [h] <;> assumption
  simp [psi, h1, h3, h5]

theorem psi_r1 (i : Fin 240) (a b c : K) :
    psi i a b c (r1 i) = (if v5 i = r1 i then a else 0) + b + c := by
  have h1 := r1_ne_r2 i
  have h3 := r1_ne_u1 i
  simp [psi, h1, h3, eq_comm]

theorem psi_u1 (i : Fin 240) (a b c : K) :
    psi i a b c (u1 i) = (if v5 i = u1 i then a else 0) + c := by
  have h1 := (r1_ne_u1 i).symm
  have h3 := (r2_ne_u1 i).symm
  simp [psi, h1, h3, eq_comm]

theorem sum_psi (i : Fin 240) (a b c : K) (f : Fin 24 → K → K) (hf : ∀ x, f x 0 = 0) :
    ∑ x, f x (psi i a b c x) = f (r1 i) (psi i a b c (r1 i)) + f (r2 i) (psi i a b c (r2 i)) +
      f (u1 i) (psi i a b c (u1 i)) := by
  have h : ∑ x ∈ ({r1 i, r2 i, u1 i} : Finset (Fin 24)), f x (psi i a b c x) = ∑ x, f x (psi i a b c x) := by
    refine Finset.sum_subset (Finset.subset_univ _) fun x _ hx => ?_
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hx
    rw [psi_off i a b c hx.1 hx.2.1 hx.2.2, hf]
  rw [← h, Finset.sum_insert (by simp [r1_ne_r2 i, r1_ne_u1 i]), Finset.sum_insert (by simp [r2_ne_u1 i]),
    Finset.sum_singleton, add_assoc]

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem u1_ne_r1 (i : Fin 240) : u1 i ≠ r1 i := (r1_ne_u1 i).symm

/-- The chambers cover each face of the triangulation. -/
theorem exists_psi {x : Fin 24 → K} (h0 : ∀ a, 0 ≤ x a) (hs : ∑ a, x a = 1) {f : Fin 60}
    (hf : ∀ a, a ∉ bring.face f → x a = 0) :
    ∃ i a b c, 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ a + 2 * b + 2 * c = 1 ∧ psi i a b c = x := by
  obtain ⟨i, j, k, l, hF, ⟨vi, vj, vk, vl⟩, ⟨j1, j2, j3⟩, ⟨k1, k2, k3⟩, l1, l2, l3⟩ := face_chambers f
  have hz : ∀ a, a ≠ r1 i → a ≠ r2 i → a ≠ u1 i → x a = 0 := fun a h1 h2 h3 =>
    hf a (by rw [hF]; simp [h1, h2, h3])
  have hsum : x (r1 i) + x (r2 i) + x (u1 i) = 1 := by
    rw [← hs, ← Finset.sum_subset (Finset.subset_univ (bring.face f)) (fun a _ ha => hf a ha), hF,
      Finset.sum_insert (by simp [r1_ne_r2 i, r1_ne_u1 i]), Finset.sum_insert (by simp [r2_ne_u1 i]),
      Finset.sum_singleton, add_assoc]
  -- a point of a chamber of the face is determined by its three coordinates
  have key : ∀ (m : Fin 240) (a b c : K), (r1 m = r1 i ∧ r2 m = r2 i ∨ r1 m = r2 i ∧ r2 m = r1 i) →
      u1 m = u1 i → psi m a b c (r1 m) = x (r1 m) → psi m a b c (r2 m) = x (r2 m) →
      psi m a b c (u1 m) = x (u1 m) → psi m a b c = x := by
    intro m a b c h12 h3 e1 e2 e3
    funext y
    by_cases y1 : y = r1 m
    · rw [y1, e1]
    by_cases y2 : y = r2 m
    · rw [y2, e2]
    by_cases y3 : y = u1 m
    · rw [y3, e3]
    rw [psi_off m a b c y1 y2 y3]
    rcases h12 with ⟨p, q⟩ | ⟨p, q⟩
    · exact (hz y (p ▸ y1) (q ▸ y2) (h3 ▸ y3)).symm
    · exact (hz y (q ▸ y2) (p ▸ y1) (h3 ▸ y3)).symm
  have hA := h0 (r1 i)
  have hB := h0 (r2 i)
  have hC := h0 (u1 i)
  have n1 := r1_ne_u1 i
  have n2 := r2_ne_u1 i
  rcases le_total (x (r2 i)) (x (r1 i)) with h | h
  · rcases le_total (x (u1 i)) (x (r1 i) - x (r2 i)) with h' | h'
    · refine ⟨i, x (r1 i) - x (r2 i) - x (u1 i), x (r2 i), x (u1 i), by linarith, hB, hC, by linarith,
        key i _ _ _ (.inl ⟨rfl, rfl⟩) rfl ?_ (psi_r2 _ _ _ _) ?_⟩
      · rw [psi_r1, if_pos vi]; ring
      · rw [psi_u1, if_neg (by rw [vi]; exact n1)]; ring
    · refine ⟨j, x (u1 i) - (x (r1 i) - x (r2 i)), x (r2 i), x (r1 i) - x (r2 i), by linarith, hB,
        by linarith, by linarith, key j _ _ _ (.inl ⟨j1, j2⟩) j3 ?_ ?_ ?_⟩
      · rw [psi_r1, j1, if_neg (by rw [vj]; exact n1.symm)]; ring
      · rw [psi_r2, j2]
      · rw [psi_u1, j3, if_pos vj]; ring
  · rcases le_total (x (u1 i)) (x (r2 i) - x (r1 i)) with h' | h'
    · refine ⟨k, x (r2 i) - x (r1 i) - x (u1 i), x (r1 i), x (u1 i), by linarith, hA, hC, by linarith,
        key k _ _ _ (.inr ⟨k1, k2⟩) k3 ?_ ?_ ?_⟩
      · rw [psi_r1, k1, if_pos vk]; ring
      · rw [psi_r2, k2]
      · rw [psi_u1, k3, if_neg (by rw [vk]; exact n2)]; ring
    · refine ⟨l, x (u1 i) - (x (r2 i) - x (r1 i)), x (r1 i), x (r2 i) - x (r1 i), by linarith, hA,
        by linarith, by linarith, key l _ _ _ (.inr ⟨l1, l2⟩) l3 ?_ ?_ ?_⟩
      · rw [psi_r1, l1, if_neg (by rw [vl]; exact n2.symm)]; ring
      · rw [psi_r2, l2]
      · rw [psi_u1, l3, if_pos vl]; ring

/-- **A point of the surface determines its weights and the corners with positive weight.** -/
theorem psi_eq {i j : Fin 240} {a b c a' b' c' : K} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hs : a + 2 * b + 2 * c = 1) (ha' : 0 ≤ a') (hb' : 0 ≤ b') (hc' : 0 ≤ c')
    (hs' : a' + 2 * b' + 2 * c' = 1) (h : psi i a b c = psi j a' b' c') :
    (a = a' ∧ b = b' ∧ c = c') ∧ (0 < a → w5 i = w5 j) ∧ (0 < b → w4 i = w4 j) ∧
      (0 < c → w2 i = w2 j) := by
  -- the three coordinates `α ≥ β` and `γ` of a chamber point
  have U : ∀ (i : Fin 240) (a b c : K), ∑ x, (if 12 ≤ x.val then psi i a b c x else 0) = psi i a b c (u1 i) := by
    intro i a b c
    rw [sum_psi i a b c (fun x y => if 12 ≤ x.val then y else 0) (fun x => by simp)]
    simp [Nat.not_le.2 (ram1 i), Nat.not_le.2 (ram2 i), unram i]
  have S : ∀ (i : Fin 240) (a b c : K), ∑ x, (if 12 ≤ x.val then 0 else psi i a b c x ^ 2) =
      psi i a b c (r1 i) ^ 2 + psi i a b c (r2 i) ^ 2 := by
    intro i a b c
    rw [sum_psi i a b c (fun x y => if 12 ≤ x.val then 0 else y ^ 2) (fun x => by simp)]
    simp [Nat.not_le.2 (ram1 i), Nat.not_le.2 (ram2 i), unram i]
  have T : ∀ (i : Fin 240) (a b c : K), 0 ≤ a → 0 ≤ b → 0 ≤ c → a + 2 * b + 2 * c = 1 →
      ∃ α γ : K, psi i a b c (r1 i) = α ∧ psi i a b c (r2 i) = b ∧ psi i a b c (u1 i) = γ ∧
        α + b + γ = 1 ∧ c ≤ α - b ∧ c ≤ γ ∧
        ((v5 i = r1 i ∧ α - b = a + c ∧ γ = c) ∨ (v5 i = u1 i ∧ α - b = c ∧ γ = a + c)) := by
    intro i a b c ha hb hc hs
    refine ⟨_, _, rfl, psi_r2 _ _ _ _, rfl, ?_⟩
    rw [psi_r1, psi_u1]
    rcases v5_cases i with hv | hv
    · have n : v5 i ≠ u1 i := by rw [hv]; exact r1_ne_u1 i
      rw [if_pos hv, if_neg n]
      exact ⟨by linarith, by linarith, by linarith, .inl ⟨hv, by ring, by ring⟩⟩
    · have n : v5 i ≠ r1 i := by rw [hv]; exact u1_ne_r1 i
      rw [if_pos hv, if_neg n]
      exact ⟨by linarith, by linarith, by linarith, .inr ⟨hv, by ring, by ring⟩⟩
  obtain ⟨α, γ, e1, e2, e3, e4, e5, e6, e7⟩ := T i a b c ha hb hc hs
  obtain ⟨α', γ', f1, f2, f3, f4, f5, f6, f7⟩ := T j a' b' c' ha' hb' hc' hs'
  have hγ : γ = γ' := by rw [← e3, ← f3, ← U, ← U, h]
  have hS : α ^ 2 + b ^ 2 = α' ^ 2 + b' ^ 2 := by
    have k := S i a b c
    rw [e1, e2] at k
    rw [← k, h, S j a' b' c', f1, f2]
  have hd : α - b = α' - b' := by
    have k : (α - b) ^ 2 = (α' - b') ^ 2 := by
      have k1 : α + b = α' + b' := by linear_combination e4 - f4 - hγ
      linear_combination 2 * hS - (α + b + α' + b') * k1
    exact (sq_eq_sq₀ (by linarith) (by linarith)).1 k
  have hbb : b = b' := by
    have : 2 * b = 2 * b' := by linear_combination e4 - f4 - hγ - hd
    linarith
  have hαα : α = α' := by linear_combination hd + hbb
  have hty : a = a' ∧ c = c' ∧ (0 < a → (v5 i = r1 i ↔ v5 j = r1 j)) := by
    rcases e7 with ⟨p, q, r⟩ | ⟨p, q, r⟩ <;> rcases f7 with ⟨p', q', r'⟩ | ⟨p', q', r'⟩
    · exact ⟨by linarith, by linarith, fun _ => ⟨fun _ => p', fun _ => p⟩⟩
    · exact ⟨by linarith, by linarith, fun h0 => by linarith⟩
    · exact ⟨by linarith, by linarith, fun h0 => by linarith⟩
    · exact ⟨by linarith, by linarith, fun _ => by
        rw [p, p']; exact ⟨fun h => absurd h (u1_ne_r1 i), fun h => absurd h (u1_ne_r1 j)⟩⟩
  obtain ⟨haa, hcc, hiff⟩ := hty
  -- where a vertex of the first chamber lies in the second
  have L : ∀ x, 0 < psi i a b c x → x = r1 j ∨ x = r2 j ∨ x = u1 j := by
    intro x hx
    by_contra hn
    push_neg at hn
    rw [h, psi_off j a' b' c' hn.1 hn.2.1 hn.2.2] at hx
    exact lt_irrefl _ hx
  have hu : 0 < γ → u1 i = u1 j := fun h0 => by
    rcases L (u1 i) (by rw [e3]; exact h0) with k | k | k
    · have := ram1 j; have := unram i; rw [k] at *; omega
    · have := ram2 j; have := unram i; rw [k] at *; omega
    · exact k
  have hr : 0 < α - b → r1 i = r1 j := fun h0 => by
    rcases L (r1 i) (by rw [e1]; linarith) with k | k | k
    · exact k
    · have k1 : psi i a b c (r1 i) = psi j a' b' c' (r2 j) := by rw [h, k]
      rw [e1, f2] at k1; linarith
    · have := ram1 i; have := unram j; rw [k] at *; omega
  refine ⟨⟨haa, hbb, hcc⟩, fun h0 => ?_, fun h0 => ?_, fun h0 => ?_⟩
  · rw [w5_eq, w5_eq]
    rcases e7 with ⟨p, q, r⟩ | ⟨p, q, r⟩
    · rw [p, (hiff h0).1 p, hr (by linarith)]
    · have p' : v5 j = u1 j := (v5_cases j).resolve_left fun k => absurd ((hiff h0).2 k) (by rw [p]; exact u1_ne_r1 i)
      rw [p, p', hu (by linarith)]
  · have m1 : r1 i = r1 j ∨ r1 i = r2 j := by
      rcases L (r1 i) (by rw [e1]; linarith) with k | k | k
      · exact .inl k
      · exact .inr k
      · have := ram1 i; have := unram j; rw [k] at *; omega
    have m2 : r2 i = r1 j ∨ r2 i = r2 j := by
      rcases L (r2 i) (by rw [e2]; exact h0) with k | k | k
      · exact .inl k
      · exact .inr k
      · have := ram2 i; have := unram j; rw [k] at *; omega
    rw [w4_eq, w4_eq]
    rcases m1 with m1 | m1 <;> rcases m2 with m2 | m2
    · exact absurd (m1.trans m2.symm) (r1_ne_r2 i)
    · rw [m1, m2]
    · rw [m1, m2, min_comm, max_comm]
    · exact absurd (m1.trans m2.symm) (r1_ne_r2 i)
  · rw [w2_eq, w2_eq, hr (by linarith), hu (by linarith)]

end QOU.Brings.ChamberTable
