import QOU.Core.GluingEdgePotential
import QOU.Core.VectorAction

/-!
# The cross ratios around an edge multiply to `1`

Ideal tetrahedra have vertices `U i a` in the projective line over a domain `K`, and their faces are glued by elements of a group `Γ ≤ SL₂(K)`. Suppose
that only `1` in `Γ` fixes two different vertices of a tetrahedron. Then the elements of `Γ` around an edge multiply to `1`, and so do the cross
ratios (`prod_edge_eq_one`).

**Proof.** Develop the tetrahedra around the edge with the ends `p`, `q`. The cross ratio of each tetrahedron is the quotient of the values of
`w ↦ br q w / br p w` at its other two vertices, so the product telescopes. After one turn the development is an element of `Γ` that fixes `p` and `q`.
-/

set_option autoImplicit false

namespace QOU.Core.GluingFlags

open QOU.Core.IdealGluingCombinatorics QOU.Core.VectorAction QOU.Core.MobiusDivisionRing Equiv Function

/-- An even permutation with two given values. -/
private theorem exists_even : ∀ k l : Fin 4, k ≠ l → ∃ σ : Perm (Fin 4), Perm.sign σ = 1 ∧ σ 2 = k ∧ σ 3 = l := by decide

/-- **The cross ratios around an edge multiply to `1`.** -/
theorem prod_edge_eq_one {n : ℕ} {G : Gluing n} (h : G.WellFormed) {K : Type*} [CommRing K] [IsDomain K] {Γ : Subgroup (SL2 K)}
    {U : Fin n → Fin 4 → Fin 2 → K} (h0 : ∀ i a b, a ≠ b → br (U i a) (U i b) ≠ 0) {γ : Fin n → Fin 4 → Γ}
    (hγ : ∀ i k a, a ≠ k → ∃ c : K, act (γ i k : SL2 K) (U i a) = c • U (G.partner i k).1 (G.perm i k a))
    (hfix : ∀ (δ : Γ) i a b, a ≠ b → (∃ c : K, act (δ : SL2 K) (U i a) = c • U i a) → (∃ c : K, act (δ : SL2 K) (U i b) = c • U i b) → δ = 1)
    {Z : Fin n × Fin 3 → K} (hz : ∀ i, ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → Z (edgeKey (edgeFlag (i, σ))) *
      (br (U i (σ 1)) (U i (σ 2)) * br (U i (σ 0)) (U i (σ 3))) = br (U i (σ 1)) (U i (σ 3)) * br (U i (σ 0)) (U i (σ 2)))
    (φ : Flag n) (hφ : φ.2.1 ≠ φ.2.2) : ∏ j ∈ Finset.range (minimalPeriod G.next φ), Z (edgeKey (G.next^[j] φ)) = 1 := by
  obtain ⟨σ, hσ, e2, e3⟩ := exists_even _ _ hφ
  let x : TetFlag n := (φ.1, σ)
  have hx : edgeFlag x = φ := Prod.ext rfl (Prod.ext e2 e3)
  have hs : sgn x = 1 := by simp only [sgn, x, hσ, Units.val_one]
  -- the vertices of a flag
  let u : TetFlag n → Fin 4 → Fin 2 → K := fun y a => U y.1 (y.2 a)
  have hu : ∀ y {a b : Fin 4}, a ≠ b → br (u y a) (u y b) ≠ 0 := fun y a b hab => h0 _ _ _ (y.2.injective.ne hab)
  -- one step around the edge
  have hstep : ∀ y a, a ≠ 2 → ∃ c : K, act (γ y.1 (y.2 2) : SL2 K) (u y a) = c • u (turn h y) (swap 2 3 a) := fun y a ha => by
    obtain ⟨c, hc⟩ := hγ y.1 (y.2 2) (y.2 a) (y.2.injective.ne ha)
    refine ⟨c, hc.trans ?_⟩
    have e1 : (step h 2 y).2 3 = y.2 2 := by simp [step]
    show _ = c • U (G.partner y.1 ((step h 2 y).2 3)).1 (G.perm y.1 ((step h 2 y).2 3) ((step h 2 y).2 (swap 2 3 a)))
    rw [e1]
    simp [step]
  have hinv : ∀ (δ : Γ) (v : Fin 2 → K), act (δ : SL2 K) (act ((δ⁻¹ : Γ) : SL2 K) v) = v := fun δ v => by
    rw [← act_mul, ← Subgroup.coe_mul, mul_inv_cancel, Subgroup.coe_one, act_one]
  set p := u x 0
  set q := u x 1
  set s := u x 2
  have key : ∀ j : ℕ, ∃ (δ : Γ) (a b c : K) (t : Fin 2 → K), act (δ : SL2 K) p = a • u ((turn h)^[j] x) 0 ∧ act (δ : SL2 K) q = b • u ((turn h)^[j] x) 1 ∧
      act (δ : SL2 K) t = c • u ((turn h)^[j] x) 2 ∧ br q t ≠ 0 ∧ br p t ≠ 0 ∧
      (∏ m ∈ Finset.range j, Z (edgeKey (G.next^[m] φ))) * (br q s * br p t) = br q t * br p s := fun j => by
    induction j with
    | zero =>
      refine ⟨1, 1, 1, 1, s, ?_, ?_, ?_, hu x (by decide), hu x (by decide), ?_⟩
      · rw [Subgroup.coe_one, act_one, one_smul]; rfl
      · rw [Subgroup.coe_one, act_one, one_smul]; rfl
      · rw [Subgroup.coe_one, act_one, one_smul]; rfl
      · rw [Finset.range_zero, Finset.prod_empty, one_mul]
    | succ j ih =>
      obtain ⟨δ, a, b, c, t, h1, h2, h3, n1, n2, h4⟩ := ih
      set y := (turn h)^[j] x with hy
      have hy' : (turn h)^[j + 1] x = turn h y := iterate_succ_apply' _ _ _
      obtain ⟨ca, ha⟩ := hstep y 0 (by decide)
      obtain ⟨cb, hb⟩ := hstep y 1 (by decide)
      obtain ⟨cc, hc⟩ := hstep y 3 (by decide)
      set g := γ y.1 (y.2 2)
      let t' := act ((δ⁻¹ : Γ) : SL2 K) (u y 3)
      have h5 : act (δ : SL2 K) t' = u y 3 := hinv δ _
      -- the brackets, developed back
      have b1 : br q t = b * c * br (u y 1) (u y 2) := by rw [← br_act δ, h2, h3, br_smul_left, br_smul_right]; ring
      have b2 : br p t = a * c * br (u y 0) (u y 2) := by rw [← br_act δ, h1, h3, br_smul_left, br_smul_right]; ring
      have b3 : br q t' = b * br (u y 1) (u y 3) := by rw [← br_act δ, h2, h5, br_smul_left]
      have b4 : br p t' = a * br (u y 0) (u y 3) := by rw [← br_act δ, h1, h5, br_smul_left]
      have nb : b ≠ 0 := fun e => n1 (by rw [b1, e]; ring)
      have na : a ≠ 0 := fun e => n2 (by rw [b2, e]; ring)
      have hkey : Z (edgeKey (G.next^[j] φ)) * (br (u y 1) (u y 2) * br (u y 0) (u y 3)) = br (u y 1) (u y 3) * br (u y 0) (u y 2) := by
        obtain ⟨e4, e5⟩ := iterate_turn h x j
        rw [← hx, ← e4]
        refine hz y.1 y.2 (Units.ext ?_)
        rw [hs] at e5
        exact e5
      refine ⟨g * δ, a * ca, b * cb, cc, t', ?_, ?_, ?_, ?_, ?_, ?_⟩
      · rw [Subgroup.coe_mul, act_mul, h1, act_smul, ha, smul_smul, hy']; rfl
      · rw [Subgroup.coe_mul, act_mul, h2, act_smul, hb, smul_smul, hy']; rfl
      · rw [Subgroup.coe_mul, act_mul, h5, hc, hy']; rfl
      · rw [b3]; exact mul_ne_zero nb (hu y (by decide))
      · rw [b4]; exact mul_ne_zero na (hu y (by decide))
      · rw [Finset.prod_range_succ]
        have e6 : Z (edgeKey (G.next^[j] φ)) * (br q t * br p t') = br q t' * br p t := by
          rw [b1, b2, b3, b4]
          linear_combination (a * b * c) * hkey
        refine mul_left_cancel₀ (mul_ne_zero n1 n2) ?_
        linear_combination (Z (edgeKey (G.next^[j] φ)) * br q t * br p t') * h4 + (br q t * br p s) * e6
  obtain ⟨δ, a, b, c, t, h1, h2, h3, n1, n2, h4⟩ := key (minimalPeriod G.next φ)
  have hN : (turn h)^[minimalPeriod G.next φ] x = x := by
    rw [← hx, ← minimalPeriod_turn]
    exact iterate_minimalPeriod
  rw [hN] at h1 h2 h3
  have hδ : δ = 1 := hfix δ x.1 (x.2 0) (x.2 1) (x.2.injective.ne (by decide)) ⟨a, h1⟩ ⟨b, h2⟩
  rw [hδ, Subgroup.coe_one, act_one] at h3
  refine mul_right_cancel₀ (mul_ne_zero n1 n2) ?_
  have e7 : t = c • s := h3
  have nc : c ≠ 0 := fun e => n1 (by rw [e7, br_smul_right, e, zero_mul])
  have h5 : c * ((∏ m ∈ Finset.range (minimalPeriod G.next φ), Z (edgeKey (G.next^[m] φ))) * (br q s * br p s)) = c * (br q s * br p s) := by
    rw [e7, br_smul_right, br_smul_right] at h4
    linear_combination h4
  have h6 := mul_left_cancel₀ nc h5
  rw [e7, br_smul_right, br_smul_right]
  linear_combination (c * c) * h6

end QOU.Core.GluingFlags
