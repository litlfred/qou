import QOU.StandardModel.VacuumRingDescent

set_option autoImplicit false

/-!
# The diquark channel has the antiquark's quantum dimension only at `N = 3`

Bean `qou-5fmu` (eightfold gap E1), prediction P-E1b of
`docs/audits/2026-12-13-eightfold-e1-e2-e6-census.md`. For the type-A fundamental `V` of rank
`N`, `dim_q Λ²V = [N][N−1]/[2]` and `dim_q V* = [N]`. With `[n]_q = u_n(δ)`, the vacuum-ring
sequence `QOU.StandardModel.VacuumRingDescent.chebU` at the loop value `δ = q + q⁻¹`, the equality
in fraction-free form is

    u_N(δ) · u_{N−1}(δ) = u_2(δ) · u_N(δ).

Over any ordered commutative ring with `δ ≥ 2` (this covers every real `q > 0`, and `q = 1`,
where `u_n = n`) the sequence `u_n` is strictly increasing, so the equality holds for `N ≥ 1`
exactly when `N = 3`.

Scope: this proves that an isomorphism `Λ²V ≅ V*` (the antisymmetric two-quark channel is the
antiquark) can only exist at `N = 3`, since isomorphic objects have equal quantum dimension. It
does not derive that isomorphism on the braid side, so it restates gap E1 and does not close it.
The classical `q = 1` case is `N(N−1)/2 = N ↔ N = 3`; compare `choose_two_eq_three_iff`.

No division, no field, no numerical `q` (§7c).

-- Ref: [kassel1995] C. Kassel, Quantum Groups, GTM 155 (1995), §VI.1 (q-integers)
-/

namespace QOU.EightfoldWay.DiquarkAntiquarkQDimForcesThree

open QOU.StandardModel.VacuumRingDescent

variable {k : Type*} [CommRing k] [LinearOrder k] [IsStrictOrderedRing k]

/-- For `δ ≥ 2`, `u_n(δ) ≥ 0` and each step `u_{n+1}(δ) − u_n(δ)` is at least `1`. -/
theorem chebU_nonneg_and_step (δ : k) (hδ : 2 ≤ δ) :
    ∀ n : ℕ, 0 ≤ chebU δ n ∧ 1 ≤ chebU δ (n + 1) - chebU δ n
  | 0 => by simp [chebU]
  | n + 1 => by
    obtain ⟨h0, h1⟩ := chebU_nonneg_and_step δ hδ n
    have hn1 : 0 ≤ chebU δ (n + 1) := by linarith
    refine ⟨hn1, ?_⟩
    show 1 ≤ δ * chebU δ (n + 1) - chebU δ n - chebU δ (n + 1)
    nlinarith

/-- For `δ ≥ 2`, `n ↦ u_n(δ)` is strictly increasing. -/
theorem chebU_strictMono (δ : k) (hδ : 2 ≤ δ) : StrictMono (chebU δ) :=
  strictMono_nat_of_lt_succ fun n => by
    have := (chebU_nonneg_and_step δ hδ n).2
    linarith

/-- **P-E1b.** For `δ ≥ 2` and `N ≥ 1`, `[N][N−1] = [2][N]` (that is,
`dim_q Λ²V = dim_q V*` for the rank-`N` fundamental) holds if and only if `N = 3`.
Written with `N + 1` in place of `N`. -/
theorem diquark_qdim_eq_antiquark_iff (δ : k) (hδ : 2 ≤ δ) (N : ℕ) :
    chebU δ (N + 1) * chebU δ N = chebU δ 2 * chebU δ (N + 1) ↔ N = 2 := by
  have hmono := chebU_strictMono δ hδ
  have hpos : 0 < chebU δ (N + 1) := by
    have h := hmono (Nat.succ_pos N)
    simpa [chebU] using h
  constructor
  · intro h
    have h' : chebU δ N = chebU δ 2 := by
      have : chebU δ (N + 1) * (chebU δ N - chebU δ 2) = 0 := by linear_combination h
      rcases mul_eq_zero.1 this with h0 | h0
      · exact absurd h0 hpos.ne'
      · linear_combination h0
    exact hmono.injective h'
  · rintro rfl
    ring

/-- The classical case `δ = 2` (`q = 1`, `u_n = n`): `N(N−1)/2 = N ↔ N = 3`, in the form
`(N+1)·N = 2·(N+1) ↔ N = 2`. -/
theorem diquark_dim_eq_antiquark_iff_classical (N : ℕ) :
    chebU (2 : k) (N + 1) * chebU 2 N = chebU 2 2 * chebU 2 (N + 1) ↔ N = 2 :=
  diquark_qdim_eq_antiquark_iff 2 le_rfl N

end QOU.EightfoldWay.DiquarkAntiquarkQDimForcesThree
