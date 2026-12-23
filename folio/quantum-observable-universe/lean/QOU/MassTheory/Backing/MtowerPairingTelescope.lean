import QOU.MassTheory.MTower.Links12

/-!
# Pairing telescope (`prop:mtower-pairing-telescope`) — partial backing

Items (1), (2), (4) as stated, and item (3) under the additional hypothesis that the trace form is
nondegenerate on every `S_k` (which `Links12.ratio_mul` / `Z_mul` need to get the tower property
`E_k ∘ E_m = E_k` and `E_k b = τ(b)·1` below the cut). Item (4): a positive definite trace form
makes every `S_k` nondegenerate and forces `R_k(x) ≥ 1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/mtower-pairing-telescope.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.MtowerPairingTelescope

open QOU.MTowerF3e

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A] {n : ℕ}
  (T : MarkovTower A n)

/-- A positive definite trace form is nondegenerate on every `S_k`. -/
theorem nondeg_of_posdef (hdef : ∀ y, T.N y = 0 → y = 0) (k : ℕ) : T.Nondeg k := by
  intro d hd h
  exact hdef d (h (star d) (T.star_mem k hd))

/-- **Item (4).** If the trace form is positive definite, `R_k(x) ≥ 1` (where defined). -/
theorem ratio_ge_one (hpos : ∀ y, 0 ≤ T.N y) (hdef : ∀ y, T.N y = 0 → y = 0) (k : ℕ) (x : A)
    (hne : T.N (T.E k x) ≠ 0) : 1 ≤ T.ratio k x := by
  have hp := T.pythagoras (nondeg_of_posdef T hdef k) (Nat.le_succ k) x
  have h0 : 0 < T.N (T.E k x) := lt_of_le_of_ne (hpos _) (Ne.symm hne)
  unfold MarkovTower.ratio
  rw [le_div_iff₀ h0, one_mul, hp]
  linarith [hpos (T.E (k + 1) x - T.E k x)]

/-- **Items (1), (2), (4)** of `prop:mtower-pairing-telescope`. -/
theorem mtower_pairing_telescope_partial :
    (∀ x : A, (∀ k ≤ n, T.N (T.E k x) ≠ 0) →
      ∏ k ∈ Finset.range n, (T.ratio k x)⁻¹ = T.τ x ^ 2 / T.N x) ∧
    (∀ (k : ℕ) (x : A), T.Nondeg k → T.N (T.E k x) ≠ 0 → T.N (T.E (k + 1) x) ≠ 0 →
      (T.ratio k x)⁻¹
        = T.P (T.E k x) (T.E (k + 1) x) ^ 2 / (T.N (T.E k x) * T.N (T.E (k + 1) x))) ∧
    ((∀ y, 0 ≤ T.N y) → (∀ y, T.N y = 0 → y = 0) →
      ∀ (k : ℕ) (x : A), T.N (T.E k x) ≠ 0 → 1 ≤ T.ratio k x) :=
  ⟨fun x hne => T.Z_eq x hne, fun k x hnd hj hk => T.inv_ratio_cos_sq k hnd x hj hk,
    fun hpos hdef k x hne => ratio_ge_one T hpos hdef k x hne⟩

/-- **Item (3)**, piece locality, with the nondegeneracy of the trace form on every `S_k` stated:
for `a ∈ S_m` and `b` in a `*`-closed subalgebra `B` on which `τ` factorises against `S_m` and
which every `E_k` (`k ≥ m`) maps into itself, with `τ b ≠ 0 ≠ N a`, each ratio splits and
`Z(a b) = Z(a) Z(b)`. -/
theorem mtower_pairing_telescope_locality (hnd : ∀ k, T.Nondeg k) (B : Subalgebra ℝ A) {m : ℕ}
    (hBfac : ∀ c ∈ T.S m, ∀ y ∈ B, T.τ (c * y) = T.τ c * T.τ y)
    (hBE : ∀ k, m ≤ k → ∀ y ∈ B, T.E k y ∈ B)
    (hBstar : ∀ y ∈ B, star y ∈ B) {a b : A} (ha : a ∈ T.S m) (hb : b ∈ B)
    (htb : T.τ b ≠ 0) (hNa : T.N a ≠ 0) :
    (∀ k, T.ratio k (a * b) = T.ratio k a * T.ratio k b) ∧
    ∏ k ∈ Finset.range n, (T.ratio k (a * b))⁻¹
      = (∏ k ∈ Finset.range n, (T.ratio k a)⁻¹) * ∏ k ∈ Finset.range n, (T.ratio k b)⁻¹ :=
  ⟨fun k => T.ratio_mul hnd B hBfac hBE hBstar k ha hb htb hNa,
    T.Z_mul hnd B hBfac hBE hBstar ha hb htb hNa⟩

/-- **`prop:mtower-pairing-telescope`, items (1)–(4)**, item (3) under the nondegeneracy of the
trace form on every `S_k`, as the statement now says. -/
theorem mtower_pairing_telescope :
    (∀ x : A, (∀ k ≤ n, T.N (T.E k x) ≠ 0) →
      ∏ k ∈ Finset.range n, (T.ratio k x)⁻¹ = T.τ x ^ 2 / T.N x) ∧
    (∀ (k : ℕ) (x : A), T.Nondeg k → T.N (T.E k x) ≠ 0 → T.N (T.E (k + 1) x) ≠ 0 →
      (T.ratio k x)⁻¹
        = T.P (T.E k x) (T.E (k + 1) x) ^ 2 / (T.N (T.E k x) * T.N (T.E (k + 1) x))) ∧
    ((∀ k, T.Nondeg k) → ∀ (B : Subalgebra ℝ A) (m : ℕ),
      (∀ c ∈ T.S m, ∀ y ∈ B, T.τ (c * y) = T.τ c * T.τ y) →
      (∀ k, m ≤ k → ∀ y ∈ B, T.E k y ∈ B) → (∀ y ∈ B, star y ∈ B) →
      ∀ a b : A, a ∈ T.S m → b ∈ B → T.τ b ≠ 0 → T.N a ≠ 0 →
        (∀ k, T.ratio k (a * b) = T.ratio k a * T.ratio k b) ∧
        ∏ k ∈ Finset.range n, (T.ratio k (a * b))⁻¹
          = (∏ k ∈ Finset.range n, (T.ratio k a)⁻¹) * ∏ k ∈ Finset.range n, (T.ratio k b)⁻¹) ∧
    ((∀ y, 0 ≤ T.N y) → (∀ y, T.N y = 0 → y = 0) →
      ∀ (k : ℕ) (x : A), T.N (T.E k x) ≠ 0 → 1 ≤ T.ratio k x) :=
  ⟨(mtower_pairing_telescope_partial T).1, (mtower_pairing_telescope_partial T).2.1,
    fun hnd B _ hBfac hBE hBstar _ _ ha hb htb hNa =>
      mtower_pairing_telescope_locality T hnd B hBfac hBE hBstar ha hb htb hNa,
    (mtower_pairing_telescope_partial T).2.2⟩

end QOU.MassTheory.Backing.MtowerPairingTelescope
