import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Core.LawvereCut

/-!
# The lowest grounded Laplacian mode `lam0` as a variational located cut

Owner rulings 2026-11-30 ("push coev": constructive two-sided variational cut with explicit
finite-resolution certificate) and 2026-12-04 (per-theorem strangler: one archimedean statement
per module).

For nonnegative bond weights `w : V → V → ℝ` and a nonempty site set `S : Finset V`, the
variational Rayleigh cut `rayleighCut S w` accepts:
* a lower probe `a` when `a · norm2 x ≤ energy w x` for every amplitude `x` grounded off `S`;
* an upper probe `b` when some nonzero amplitude `x` grounded off `S` satisfies
  `energy w x ≤ b · norm2 x`.

Lawvere interval soundness (`ev`) holds purely order-algebraically (`0 < norm2 x` for `x ≠ 0`),
using neither `sInf` nor `lam0`. Evaluating at `a = 0` and the indicator amplitude `x = ind S`
yields the constructive finite-resolution bound `WithinResolution (boundary w S / |S|)`; over `ℝ`,
the cut is located and uniquely contains `lam0 w S = sInf (rayleighSet w S)`.

Archimedean step: T3 lam0_rayleighCut_located

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.PressureRadiusLocatedCut

open QOU.Core.LawvereCut QOU.Nuclear.PressureRadiusGrowth

/-- Variational Rayleigh cut for the lowest grounded Dirichlet mode on `S`. Neither `lower`,
`upper`, nor `ev` mentions `sInf` or `lam0`. -/
def rayleighCut {V : Type*} [Fintype V] [DecidableEq V]
    (w : V → V → ℝ) (S : Finset V) : Cut ℝ where
  lower a := ∀ x : V → ℝ, (∀ i, i ∉ S → x i = 0) → a * norm2 x ≤ energy w x
  upper b := ∃ x : V → ℝ, (∀ i, i ∉ S → x i = 0) ∧ x ≠ 0 ∧ energy w x ≤ b * norm2 x
  lower_down a a' h ha x hx :=
    (mul_le_mul_of_nonneg_right h (norm2_nonneg x)).trans (ha x hx)
  upper_up b b' h := fun ⟨x, hx, hne, hle⟩ =>
    ⟨x, hx, hne, hle.trans (mul_le_mul_of_nonneg_right h (norm2_nonneg x))⟩
  ev a b ha := fun ⟨x, hx, hne, hbx⟩ => by
    have hpos : 0 < norm2 x := by
      refine lt_of_le_of_ne (norm2_nonneg x) fun h0 => hne ?_
      funext i
      have hi : x i ^ 2 = 0 :=
        (Finset.sum_eq_zero_iff_of_nonneg fun j _ => sq_nonneg (x j)).mp h0.symm i
          (Finset.mem_univ i)
      exact sq_eq_zero_iff.mp hi
    exact le_of_mul_le_mul_right ((ha x hx).trans hbx) hpos

/-- **The lowest grounded mode `lam0 w S` is the point of the located variational Rayleigh cut**,
with constructive indicator-vector resolution `boundary w S / |S|`. -/
theorem lam0_rayleighCut_located {V : Type*} [Fintype V] [DecidableEq V]
    (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) {S : Finset V} (hS : S.Nonempty) :
    (rayleighCut w S).WithinResolution (boundary w S / S.card) ∧
    (rayleighCut w S).Located ∧
    (rayleighCut w S).Contains (lam0 w S) ∧
    lam0 w S = sInf (rayleighSet w S) := by
  have hnorm_pos : ∀ {x : V → ℝ}, x ≠ 0 → 0 < norm2 x := fun {x} hne => by
    refine lt_of_le_of_ne (norm2_nonneg x) fun h0 => hne ?_
    funext i
    have hi : x i ^ 2 = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg fun j _ => sq_nonneg (x j)).mp h0.symm i
        (Finset.mem_univ i)
    exact sq_eq_zero_iff.mp hi
  have hlow_lam0 : (rayleighCut w S).lower (lam0 w S) := by
    intro x hx
    by_cases hne : x = 0
    · subst hne
      simp [norm2, energy]
    · have hpos := hnorm_pos hne
      have hmem : energy w x / norm2 x ∈ rayleighSet w S := ⟨x, hx, hne, rfl⟩
      have hle : lam0 w S ≤ energy w x / norm2 x :=
        csInf_le (bddBelow_rayleighSet w hw S) hmem
      exact (le_div_iff₀ hpos).mp hle
  refine ⟨?_, ?_, ?_, rfl⟩
  · refine ⟨0, boundary w S / S.card, ?_, ?_, by ring_nf; exact le_rfl⟩
    · intro x _
      simpa using energy_nonneg w hw x
    · refine ⟨ind S, fun i hi => by simp [ind, hi], ind_ne_zero hS, ?_⟩
      have hcard : (S.card : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hS.card_pos.ne'
      rw [energy_ind, norm2_ind, div_mul_cancel₀ _ hcard]
  · intro ε hε
    have hlt : sInf (rayleighSet w S) < lam0 w S + ε := by
      unfold lam0; linarith
    obtain ⟨r, ⟨x, hx, hne, rfl⟩, hr⟩ :=
      exists_lt_of_csInf_lt ⟨_, mem_rayleighSet_ind w hS⟩ hlt
    have hpos := hnorm_pos hne
    refine ⟨lam0 w S, lam0 w S + ε, hlow_lam0,
      ⟨x, hx, hne, ((div_lt_iff₀ hpos).mp hr).le⟩, by linarith⟩
  · refine ⟨fun a ha => ?_, fun b ⟨x, hx, hne, hbx⟩ => ?_⟩
    · refine le_csInf ⟨_, mem_rayleighSet_ind w hS⟩ ?_
      rintro r ⟨x, hx, hne, rfl⟩
      exact (le_div_iff₀ (hnorm_pos hne)).mpr (ha x hx)
    · have hmem : energy w x / norm2 x ∈ rayleighSet w S := ⟨x, hx, hne, rfl⟩
      exact (csInf_le (bddBelow_rayleighSet w hw S) hmem).trans
        ((div_le_iff₀ (hnorm_pos hne)).mpr hbx)

end QOU.Transcendental.PressureRadiusLocatedCut
