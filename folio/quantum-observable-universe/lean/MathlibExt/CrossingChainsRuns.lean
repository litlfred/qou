import MathlibExt.CrossingChainsTwist

/-!
# The volume chain of a word in which each generator occurs in one run

A word is a product of runs `σᵢ^{±k}`. If no two runs have the same place `i`, then a positive multiple
of the volume chain of the closed word is a boundary up to the relations (`smul_vol_runs_mem`). The
coefficients are in any commutative ring, and the multiple is the product of the lengths of the runs.

**Why.** Take the run at the last place `N`. No other run meets the strand `N + 1`, so the colour of
that strand is the same before and after the run. A run keeps the product of its two colours, so the
colour of the strand `N` is the same too. The run therefore closes by itself: its chain is that of a
closed two-strand twist, which is torsion (`smul_vol_twist_mem`), and the word without it is closed by
the same colours.
-/

set_option autoImplicit false

namespace MathlibExt.CrossingChains

open MathlibExt.OrbitChains Colours

variable {R : Type} [CommRing R] {G : Type} [Group G] {X : Type} [MulAction G X] [Colours G X]

/-- The word of a list of runs; the run `(i, b, k)` is `k` crossings of sign `b` at the place `i`. -/
def runWord (L : List (ℕ × Bool × ℕ)) : Word := L.flatMap fun r => List.replicate r.2.2 (r.1, r.2.1)

theorem valid_runWord {N : ℕ} {L : List (ℕ × Bool × ℕ)} (h : ∀ r ∈ L, r.1 < N) :
    Valid N (runWord L) := by
  intro l hl
  obtain ⟨r, hr, hl⟩ := List.mem_flatMap.1 hl
  rw [List.eq_of_mem_replicate hl]
  exact h r hr

/-- A closed run contributes torsion, for each base point. -/
theorem smul_vol_run_mem {N k : ℕ} (b : Bool) {c : ℕ → X}
    (hc : actW G (List.replicate k (N, b)) c = c) (p r : X) :
    k • vol R G p r c (List.replicate k (N, b)) ∈ bd R G X 4 := by
  have hs : List.replicate k (N, b) = shift N (List.replicate k (0, b)) := by
    simp [shift]
  have hv : Valid 1 (List.replicate k ((0 : ℕ), b)) := fun l hl => by
    rw [List.eq_of_mem_replicate hl]; exact Nat.one_pos
  have hc' : ∀ j ≤ 1, actW G (List.replicate k (0, b)) (fun j => c (N + j)) j = c (N + j) := by
    intro j _
    rw [← actW_shift, ← hs, hc]
  have hf : (fun g => front (G := G) p r (P G c N * g)) = front p ((P G c N)⁻¹ • r) := by
    funext g; simp [front, mul_smul]
  have h1 := Z_base (R := R) hv hc' p ((P G c N)⁻¹ • r) p (c (N + 0))
  have h2 : k • vol R G p (c (N + 0)) (fun j => c (N + j)) (List.replicate k (0, b)) ∈ bd R G X 4 := by
    cases b
    · exact smul_vol_twist_inv_mem hc' p
    · exact smul_vol_twist_mem hc' p
  have h3 := Submodule.add_mem _ (Submodule.smul_of_tower_mem _ k h1) h2
  rw [vol, hs, Z_shift, hf]
  rwa [smul_sub, sub_add_cancel] at h3

/-- **A word in which each place occurs in one run has a torsion volume chain.** -/
theorem smul_vol_runs_mem (hμ : Function.Injective (μ : X → G)) (N : ℕ)
    {L : List (ℕ × Bool × ℕ)} (hL : ∀ r ∈ L, r.1 < N) (hn : (L.map Prod.fst).Nodup) {c : ℕ → X}
    (hc : actW G (runWord L) c = c) (p r : X) :
    (L.map fun r => max r.2.2 1).prod • vol R G p r c (runWord L) ∈ bd R G X 4 := by
  induction N generalizing L with
  | zero =>
    obtain rfl : L = [] := List.eq_nil_iff_forall_not_mem.2 fun r hr => absurd (hL r hr) (by omega)
    simp [runWord, vol, Z]
  | succ N ih =>
    by_cases hN : ∃ r ∈ L, r.1 = N
    swap
    · exact ih (fun r hr => lt_of_le_of_ne (Nat.lt_succ_iff.1 (hL r hr)) fun h => hN ⟨r, hr, h⟩) hn hc
    obtain ⟨⟨i, b, k⟩, hr, hi⟩ := hN
    obtain rfl : N = i := hi.symm
    obtain ⟨L₁, L₂, rfl⟩ := List.append_of_mem hr
    have hn' : ((L₁ ++ L₂).map Prod.fst).Nodup ∧ ∀ r ∈ L₁ ++ L₂, r.1 ≠ N := by
      rw [List.map_append, List.map_cons, List.nodup_middle, List.nodup_cons, ← List.map_append] at hn
      exact ⟨hn.2, fun r hr h => hn.1 (List.mem_map.2 ⟨r, hr, h⟩)⟩
    have hlt : ∀ r ∈ L₁ ++ L₂, r.1 < N := fun r hr => by
      have h1 := hn'.2 r hr
      have h2 := hL r (by simp only [List.mem_append, List.mem_cons] at hr ⊢; tauto)
      omega
    have hw₁ : Valid N (runWord L₁) := valid_runWord fun r hr => hlt r (by simp [hr])
    have hw₂ : Valid N (runWord L₂) := valid_runWord fun r hr => hlt r (by simp [hr])
    have hword : runWord (L₁ ++ (N, b, k) :: L₂) =
        runWord L₁ ++ (List.replicate k (N, b) ++ runWord L₂) := by simp [runWord]
    have hword' : runWord (L₁ ++ L₂) = runWord L₁ ++ runWord L₂ := by simp [runWord]
    rw [hword, actW_append, actW_append] at hc
    set c₁ := actW G (runWord L₁) c with hc₁
    -- the run closes
    have hrun : actW G (List.replicate k (N, b)) c₁ = c₁ := by
      set c₂ := actW G (List.replicate k (N, b)) c₁ with hc₂
      have ht : ∀ l ∈ List.replicate k (N, b), l.1 = N := fun l hl => by
        rw [List.eq_of_mem_replicate hl]
      have hlow : ∀ j < N, c₂ j = c₁ j := fun j hj => by
        have hs : List.replicate k (N, b) = shift N (List.replicate k (0, b)) := by simp [shift]
        rw [hc₂, hs, actW_shift_lt _ _ _ hj]
      have hv : Valid (N + 1) (List.replicate k (N, b)) := fun l hl => by rw [ht l hl]; omega
      have hhigh : c₂ (N + 1) = c₁ (N + 1) := by
        rw [hc₁, actW_of_lt hw₁ c (Nat.lt_succ_self N)]
        conv_rhs => rw [← hc]
        rw [actW_of_lt hw₂ c₂ (Nat.lt_succ_self N)]
      have hP := P_actW (G := G) hv c₁
      rw [← hc₂, P, P, P, P, P_congr hlow, hhigh, mul_assoc, mul_assoc, mul_right_inj,
        mul_left_inj] at hP
      funext j
      rcases Nat.lt_trichotomy j N with h | rfl | h
      · exact hlow j h
      · exact hμ hP
      · rcases Nat.lt_or_ge (N + 1) j with h' | h'
        · exact actW_of_lt hv c₁ h'
        · obtain rfl : j = N + 1 := by omega
          exact hhigh
    rw [hrun] at hc
    have h1 := ih hlt hn'.1 (by rw [hword', actW_append]; exact hc)
    have h2 : max k 1 • vol R G p r c₁ (List.replicate k (N, b)) ∈ bd R G X 4 := by
      rcases Nat.eq_zero_or_pos k with rfl | hk
      · simp [vol, Z]
      · rw [max_eq_left hk]; exact smul_vol_run_mem b hrun p r
    have e : vol R G p r c (runWord (L₁ ++ (N, b, k) :: L₂)) =
        vol R G p r c (runWord (L₁ ++ L₂)) + vol R G p r c₁ (List.replicate k (N, b)) := by
      rw [hword, hword', vol, vol, vol, Z_append, Z_append, Z_append, ← hc₁, hrun]; abel
    have en : ((L₁ ++ (N, b, k) :: L₂).map fun r => max r.2.2 1).prod =
        max k 1 * ((L₁ ++ L₂).map fun r => max r.2.2 1).prod := by
      simp [mul_left_comm]
    rw [e, en, smul_add]
    refine Submodule.add_mem _ ?_ ?_
    · rw [mul_smul]; exact Submodule.smul_of_tower_mem _ _ h1
    · rw [mul_comm, mul_smul]; exact Submodule.smul_of_tower_mem _ _ h2

end MathlibExt.CrossingChains
