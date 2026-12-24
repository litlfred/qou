/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.EdgeCrossRatio
import QOU.Core.GluingPermSign

/-!
# QOU.Core.EdgeCycleDevelop — developing the tetrahedra around an edge

Going round an edge of a glued family of ideal tetrahedra, the `s`-th tetrahedron has its
edge at the vertices `σ_s 0, σ_s 1`; it is entered through the face opposite `σ_s 3` and left
through the face opposite `σ_s 2`. Crossing into the next tetrahedron relabels by the odd
face-pairing permutation `P_s` and swaps the roles of the two faces, so
`σ_{s+1} = P_s σ_s (2 3)`, which is again even. If the developed vertex vectors `X s m` of
consecutive tetrahedra agree up to nonzero scalars on the face crossed (`X (s+1) (P_s m) ∝
X s m` for `m ≠ σ_s 2`), and the first tetrahedron has its edge at `∞, 0`, then every
tetrahedron in the cycle has its edge at `∞, 0`, and the third vertex `σ_s 3` of the face
crossed is the vertex `σ_{s+1} 2` of the next tetrahedron (`develop_cycle`).

Also: `SL(2, ℂ)` acting on `ℂ²` is a group action (`linSL_mul`), commutes with scalars, moves
side functions by its inverse, and any two independent vectors are sent to `∞`, `0` by some
element of `SL(2, ℂ)` (`exists_normalize`). Ring-first, over `ℂ`.

-- Ref: [ratcliffe] §11.2 (developing around an edge cycle); [thurston1978] Ch. 4
-/

namespace QOU.Core.EdgeCycleDevelop

open QOU.Core.IdealFaceForm QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare
open QOU.Core.MobiusDivisionRing QOU.Core.EdgeCrossRatio

theorem linSL_mul (g h : SL2C) (y : ℂ × ℂ) : linSL (g * h) y = linSL g (linSL h y) := by
  obtain ⟨h00, h01, h10, h11⟩ := sl_mul_entries g h
  obtain ⟨y1, y2⟩ := y
  simp only [linSL, lin, h00, h01, h10, h11, Prod.mk.injEq]
  constructor <;> ring

theorem linSL_smul (g : SL2C) (c : ℂ) (y : ℂ × ℂ) : linSL g (c • y) = c • linSL g y := by
  obtain ⟨y1, y2⟩ := y
  simp only [linSL, lin, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  constructor <;> ring

theorem linSL_one (y : ℂ × ℂ) : linSL 1 y = y := by
  obtain ⟨y1, y2⟩ := y
  simp [linSL, lin]

/-- Moving all four vertices by `g` moves the side function by `g⁻¹`. -/
theorem side_linSL (g : SL2C) (W : Fin 4 → ℂ × ℂ) (k : Fin 4) (x : ℂ × ℂ) :
    side (fun m => linSL g (W m)) k x = side W k (linSL g⁻¹ x) := by
  have h := side_placed g W (fun _ => 1) k x
  simp only [one_smul, map_one, Finset.prod_const_one] at h
  rw [h]
  simp

/-- `pos` scales by `|c|²`. -/
theorem pos_smul (c : ℂ) (u : ℂ × ℂ) : pos (c • u) = ((Complex.normSq c : ℝ) : ℂ) * pos u := by
  simp only [pos, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, star_mul']
  rw [← mul_star_eq]
  ring

/-- **Normalising an edge**: two independent vectors go to `∞` and `0`. -/
theorem exists_normalize (u v : ℂ × ℂ) (h : br u v ≠ 0) :
    ∃ g : SL2C, linSL g u = (1 : ℂ) • ((1 : ℂ), (0 : ℂ)) ∧
      linSL g v = br u v • ((0 : ℂ), (1 : ℂ)) := by
  obtain ⟨u1, u2⟩ := u
  obtain ⟨v1, v2⟩ := v
  set d := br (u1, u2) (v1, v2) with hd
  have hd' : d = u1 * v2 - u2 * v1 := rfl
  have hdet : v2 * d⁻¹ * u1 - -v1 * d⁻¹ * -u2 = 1 := by
    have : v2 * d⁻¹ * u1 - -v1 * d⁻¹ * -u2 = d * d⁻¹ := by rw [hd']; ring
    rw [this, mul_inv_cancel₀ h]
  obtain ⟨e00, e01, e10, e11⟩ := slMk_entries _ _ _ _ hdet
  refine ⟨slMk _ _ _ _ hdet, ?_, ?_⟩
  · simp only [linSL, lin, e00, e01, e10, e11, Prod.smul_mk, smul_eq_mul, one_mul, mul_one,
      Prod.mk.injEq]
    constructor
    · have : v2 * d⁻¹ * u1 + -v1 * d⁻¹ * u2 = d * d⁻¹ := by rw [hd']; ring
      rw [this, mul_inv_cancel₀ h]
    · ring
  · simp only [linSL, lin, e00, e01, e10, e11, Prod.smul_mk, smul_eq_mul, mul_one, mul_zero,
      Prod.mk.injEq]
    constructor
    · ring
    · rw [hd']; ring

/-- **Developing around an edge.** Relabellings `σ s` with
`σ (s+1) = P_s σ_s (2 3)` (`P_s` odd), developed vertices `X s` agreeing up to nonzero
scalars across each crossed face, and a first tetrahedron with its edge `σ_0 0, σ_0 1` at
`∞, 0`: then every `σ s` is even, every tetrahedron of the cycle has its edge at `∞, 0`, and
the vertex `σ_{s+1} 2` of tetrahedron `s+1` is a multiple of the vertex `σ_s 3` of
tetrahedron `s` (the third vertex of the face crossed). -/
theorem develop_cycle (X : ℕ → Fin 4 → ℂ × ℂ) (σ : ℕ → Equiv.Perm (Fin 4))
    (hstep : ∀ s, ∃ P : Equiv.Perm (Fin 4), Equiv.Perm.sign P = -1 ∧
      σ (s + 1) = P * σ s * Equiv.swap 2 3 ∧
      ∀ m, m ≠ σ s 2 → ∃ c : ℂ, c ≠ 0 ∧ X (s + 1) (P m) = c • X s m)
    (hσ0 : Equiv.Perm.sign (σ 0) = 1) {μ ν : ℂ} (hμ : μ ≠ 0) (hν : ν ≠ 0)
    (ha : X 0 (σ 0 0) = μ • ((1 : ℂ), (0 : ℂ))) (hb : X 0 (σ 0 1) = ν • ((0 : ℂ), (1 : ℂ))) :
    ∀ s, Equiv.Perm.sign (σ s) = 1 ∧
      (∃ μ' ν' : ℂ, μ' ≠ 0 ∧ ν' ≠ 0 ∧ X s (σ s 0) = μ' • ((1 : ℂ), (0 : ℂ)) ∧
        X s (σ s 1) = ν' • ((0 : ℂ), (1 : ℂ))) ∧
      ∃ c : ℂ, c ≠ 0 ∧ X (s + 1) (σ (s + 1) 2) = c • X s (σ s 3) := by
  have hsw : Equiv.Perm.sign (Equiv.swap (2 : Fin 4) 3) = -1 :=
    Equiv.Perm.sign_swap (by decide)
  -- the step, read on the relabelled vertices
  have hmove : ∀ s, (Equiv.Perm.sign (σ s) = 1 → Equiv.Perm.sign (σ (s + 1)) = 1) ∧
      (∀ j : Fin 4, j ≠ 2 → ∃ c : ℂ, c ≠ 0 ∧
        X (s + 1) (σ (s + 1) (Equiv.swap 2 3 j)) = c • X s (σ s j)) := by
    intro s
    obtain ⟨P, hP, hσs, hX⟩ := hstep s
    refine ⟨fun h => ?_, fun j hj => ?_⟩
    · rw [hσs, map_mul, map_mul, hP, h, hsw]; decide
    · have hne : σ s j ≠ σ s 2 := fun h' => hj (σ s |>.injective h')
      obtain ⟨c, hc, he⟩ := hX (σ s j) hne
      refine ⟨c, hc, ?_⟩
      rw [hσs]
      simp only [Equiv.Perm.coe_mul, Function.comp_apply, Equiv.swap_apply_self]
      exact he
  intro s
  induction s with
  | zero =>
    refine ⟨hσ0, ⟨μ, ν, hμ, hν, ha, hb⟩, ?_⟩
    obtain ⟨c, hc, he⟩ := (hmove 0).2 3 (by decide)
    exact ⟨c, hc, by simpa using he⟩
  | succ s ih =>
    obtain ⟨hsg, ⟨μ', ν', hμ', hν', ha', hb'⟩, -⟩ := ih
    obtain ⟨c0, hc0, he0⟩ := (hmove s).2 0 (by decide)
    obtain ⟨c1, hc1, he1⟩ := (hmove s).2 1 (by decide)
    obtain ⟨c3, hc3, he3⟩ := (hmove (s + 1)).2 3 (by decide)
    have e0 : Equiv.swap (2 : Fin 4) 3 0 = 0 := by decide
    have e1 : Equiv.swap (2 : Fin 4) 3 1 = 1 := by decide
    have e3 : Equiv.swap (2 : Fin 4) 3 3 = 2 := by decide
    rw [e0] at he0
    rw [e1] at he1
    rw [e3] at he3
    refine ⟨(hmove s).1 hsg, ⟨c0 * μ', c1 * ν', mul_ne_zero hc0 hμ', mul_ne_zero hc1 hν', ?_, ?_⟩,
      ⟨c3, hc3, he3⟩⟩
    · rw [he0, ha', smul_smul]
    · rw [he1, hb', smul_smul]

end QOU.Core.EdgeCycleDevelop
