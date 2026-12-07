import Mathlib.Analysis.InnerProductSpace.Projection.Basic

/-!
# QOU.BraidKnot.TowerRatioSign
  — why the derived Σ f(R_k) binding cannot change sign by a chiral choice of word

Front F1 of epic `qou-mtwr` (PR #10489). Owner, 2026-11-30: "signs follow from chiral choice
somewhere".

The ruled slot sum is `Σ_k f(R_k)` with the telescoping ratios
`R_k = ‖E_k x‖² / ‖E_{k−1} x‖²`, where `E_k` is the Markov conditional expectation onto `H_k`
and `‖y‖² = τ(y⁺ y)` (front F3). Whenever `τ` is a positive trace and `E_k` commutes with the
dagger, `E_k` is the orthogonal projection onto the closed subspace `H_k` of the Hilbert space
`L²(τ)`, and the `H_k` increase with `k`. This file proves, in that abstract setting:

1. `norm_starProjection_mono` — for nested closed subspaces `U ≤ V`, `‖P_U x‖ ≤ ‖P_V x‖`;
   along a monotone tower the norms `‖E_k x‖` increase (`tower_norm_mono`).
2. `one_le_ratio` — hence every telescoping ratio is `≥ 1`.
3. `binding_nonpos` — if the free word's ratios agree with the atom's except at the bond slots,
   where the free word has `R = 1` (an empty generator), then for every monotone slot function
   `g` the derived binding `Σ g(R_free) − Σ g(R_atom)` is `≤ 0`.

So under a positive trace no choice of word (mirror, Hecke involution, strand flip, left/right
norm) can make the derived binding positive with an increasing `f`; the sign has to come from a
choice that breaks positivity (e.g. the dagger itself) or from the orientation of `f` or of the
ratio. The bridge "E_k is the τ-orthogonal projection" is a hypothesis here, verified numerically
in `computations/probes/mtower/f3_presentation_invariance_probe.py` (`[E,+] = 0`) and
`f1_chiral_sign_probe.py`; it is not formalised for the Hecke algebra in this file.

No `sorry`, no axiom.
-/

namespace QOU.BraidKnot.TowerRatioSign

variable {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]

/-- Projecting onto a smaller closed subspace cannot increase the norm of the projection. -/
theorem norm_starProjection_mono {U V : Submodule 𝕜 E} [U.HasOrthogonalProjection]
    [V.HasOrthogonalProjection] (h : U ≤ V) (x : E) :
    ‖U.starProjection x‖ ≤ ‖V.starProjection x‖ := by
  have hx : U.starProjection x = U.starProjection (V.starProjection x) := by
    have e := Submodule.orthogonalProjection_starProjection_of_le h x
    simp only [Submodule.starProjection_apply] at e ⊢
    rw [e]
  rw [hx]
  exact U.norm_starProjection_apply_le _

/-- Along a monotone tower of closed subspaces the projected norms increase. -/
theorem tower_norm_mono {U : ℕ → Submodule 𝕜 E} [∀ k, (U k).HasOrthogonalProjection]
    (hU : Monotone U) (x : E) {j k : ℕ} (hjk : j ≤ k) :
    ‖(U j).starProjection x‖ ≤ ‖(U k).starProjection x‖ :=
  norm_starProjection_mono (hU hjk) x

/-- Every telescoping ratio `‖E_{k+1} x‖² / ‖E_k x‖²` is at least `1` (when defined). -/
theorem one_le_ratio {U : ℕ → Submodule 𝕜 E} [∀ k, (U k).HasOrthogonalProjection]
    (hU : Monotone U) (x : E) (k : ℕ) (hk : (U k).starProjection x ≠ 0) :
    1 ≤ ‖(U (k + 1)).starProjection x‖ ^ 2 / ‖(U k).starProjection x‖ ^ 2 := by
  have hpos : 0 < ‖(U k).starProjection x‖ ^ 2 := by positivity
  rw [one_le_div hpos]
  have := tower_norm_mono hU x (Nat.le_succ k)
  gcongr

/-- **The derived binding is non-positive.** `Rf` (free word) agrees with `Ra` (atom word) except
at bond slots, where `Rf = 1 ≤ Ra`; for any monotone `g`, `Σ g(Rf) − Σ g(Ra) ≤ 0`. -/
theorem binding_nonpos {n : ℕ} (g : ℝ → ℝ) (hg : Monotone g) (Rf Ra : Fin n → ℝ)
    (h : ∀ i, Rf i = Ra i ∨ (Rf i = 1 ∧ 1 ≤ Ra i)) :
    (∑ i, g (Rf i)) - ∑ i, g (Ra i) ≤ 0 := by
  have hle : ∀ i ∈ Finset.univ, g (Rf i) ≤ g (Ra i) := by
    intro i _
    rcases h i with h1 | ⟨h1, h2⟩
    · rw [h1]
    · exact hg (h1 ▸ h2)
  linarith [Finset.sum_le_sum hle]

end QOU.BraidKnot.TowerRatioSign
