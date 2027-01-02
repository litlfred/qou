/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

/-!
# Complete Proof Bundle for `prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb`

Extends [`QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice`](KashiwaraCrystalAndA3D3RootLattice.lean)
with the explicit `ℚ`-dual weight-lattice isomorphism `P(A₃) ≃ D₃*` and the exact characterization
of `D₃*` as the body-centered cubic (`BCC`) half-integer lattice
`ℤ³ ∪ (ℤ³ + (1/2, 1/2, 1/2)) = {½ a | a ∈ ℤ³, a₀ ≡ a₁ ≡ a₂ (mod 2)}`, then bundles all three
items of `prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb`
into `kashiwara_crystal_a3_d3_and_watson_fcc_coulomb_complete` (`0 ℝ`, `0 sorry`).

-- Ref: [leitner2026] prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb — content block
-/

set_option autoImplicit false

namespace QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

open scoped BigOperators

/-- `ℚ`-linear extension of `Φ : (v₀, v₁, v₂, v₃) ↦ (v₀ + v₁, v₀ + v₂, v₀ + v₃)`. -/
def a3ToD3VecQ (μ : Fin 4 → ℚ) : Fin 3 → ℚ :=
  ![μ 0 + μ 1, μ 0 + μ 2, μ 0 + μ 3]

/-- `ℚ`-linear inverse of `Φ` onto `{μ ∈ ℚ⁴ | μ₀ + μ₁ + μ₂ + μ₃ = 0}`. -/
def d3ToA3VecQ (w : Fin 3 → ℚ) : Fin 4 → ℚ :=
  let s := (w 0 + w 1 + w 2) / 2
  ![s, w 0 - s, w 1 - s, w 2 - s]

/-- `a3ToD3VecQ` agrees with `a3ToD3Vec` on integer vectors `v : Fin 4 → ℤ`. -/
theorem a3ToD3VecQ_intCast (v : Fin 4 → ℤ) (j : Fin 3) :
    a3ToD3VecQ (fun i => (v i : ℚ)) j = (a3ToD3Vec v j : ℚ) := by
  fin_cases j <;> simp [a3ToD3VecQ, a3ToD3Vec]

/-- Isometric inner-product preservation over `ℚ` on the zero-sum hyperplane. -/
theorem a3ToD3VecQ_preserves_inner {μ ν : Fin 4 → ℚ}
    (hμ : μ 0 + μ 1 + μ 2 + μ 3 = 0) (hν : ν 0 + ν 1 + ν 2 + ν 3 = 0) :
    (∑ j : Fin 3, a3ToD3VecQ μ j * a3ToD3VecQ ν j) = ∑ i : Fin 4, μ i * ν i := by
  have hμ3 : μ 3 = -(μ 0 + μ 1 + μ 2) := by linarith
  have hν3 : ν 3 = -(ν 0 + ν 1 + ν 2) := by linarith
  rw [Fin.sum_univ_three, Fin.sum_univ_four]
  dsimp only [a3ToD3VecQ]
  change (μ 0 + μ 1) * (ν 0 + ν 1) + (μ 0 + μ 2) * (ν 0 + ν 2) + (μ 0 + μ 3) * (ν 0 + ν 3) =
    μ 0 * ν 0 + μ 1 * ν 1 + μ 2 * ν 2 + μ 3 * ν 3
  rw [hμ3, hν3]
  ring

/-- Left and right inverse laws for `a3ToD3VecQ` and `d3ToA3VecQ`. -/
theorem d3ToA3VecQ_zero_sum (w : Fin 3 → ℚ) :
    d3ToA3VecQ w 0 + d3ToA3VecQ w 1 + d3ToA3VecQ w 2 + d3ToA3VecQ w 3 = 0 := by
  let s := (w 0 + w 1 + w 2) / 2
  change s + (w 0 - s) + (w 1 - s) + (w 2 - s) = 0
  ring

theorem a3ToD3VecQ_d3ToA3VecQ (w : Fin 3 → ℚ) :
    a3ToD3VecQ (d3ToA3VecQ w) = w := by
  ext j
  fin_cases j <;> simp [a3ToD3VecQ, d3ToA3VecQ]

theorem d3ToA3VecQ_a3ToD3VecQ {μ : Fin 4 → ℚ} (hμ : μ 0 + μ 1 + μ 2 + μ 3 = 0) :
    d3ToA3VecQ (a3ToD3VecQ μ) = μ := by
  ext i
  fin_cases i <;>
    simp [a3ToD3VecQ, d3ToA3VecQ] <;> linarith

/-- The `𝔰𝔩₄` weight lattice `P(A₃) = Q(A₃)*` inside `{μ ∈ ℚ⁴ | ∑ μ_i = 0}` (since the simply-laced
roots satisfy `⟨α, α⟩ = 2`, `α^∨ = α`, so `Q^∨(A₃) = Q(A₃)`). -/
def A3WeightLatticeQ : Set (Fin 4 → ℚ) :=
  {μ | μ 0 + μ 1 + μ 2 + μ 3 = 0 ∧
    ∀ α ∈ A3RootLattice, ∃ k : ℤ, (∑ i : Fin 4, μ i * (α i : ℚ)) = (k : ℚ)}

/-- The dual lattice `D₃* ⊂ ℚ³` of the FCC root lattice `D₃`. -/
def D3DualLatticeQ : Set (Fin 3 → ℚ) :=
  {w | ∀ x ∈ D3FccLattice, ∃ k : ℤ, (∑ j : Fin 3, w j * (x j : ℚ)) = (k : ℚ)}

/-- The body-centered cubic (`BCC`) lattice `ℤ³ ∪ (ℤ³ + (½, ½, ½))` in `ℚ³`, equivalently
`{½ a | a ∈ ℤ³, a₀ % 2 = a₁ % 2 ∧ a₁ % 2 = a₂ % 2}`. -/
def BccHalfLatticeQ : Set (Fin 3 → ℚ) :=
  {w | ∃ a : Fin 3 → ℤ,
    (∀ j : Fin 3, w j = (a j : ℚ) / 2) ∧ a 0 % 2 = a 1 % 2 ∧ a 1 % 2 = a 2 % 2}

/-- **Dual Lattice Characterization (`D₃* = BCC`):**
`w ∈ D₃*` if and only if `w ∈ BccHalfLatticeQ` (`ℤ³ ∪ (ℤ³ + (½, ½, ½))`). -/
theorem d3DualLatticeQ_eq_bccHalfLatticeQ :
    D3DualLatticeQ = BccHalfLatticeQ := by
  ext w
  constructor
  · intro hw
    have h200 : (![2, 0, 0] : Fin 3 → ℤ) ∈ D3FccLattice := ⟨1, by decide⟩
    have h020 : (![0, 2, 0] : Fin 3 → ℤ) ∈ D3FccLattice := ⟨1, by decide⟩
    have h002 : (![0, 0, 2] : Fin 3 → ℤ) ∈ D3FccLattice := ⟨1, by decide⟩
    have h110 : (![1, 1, 0] : Fin 3 → ℤ) ∈ D3FccLattice := ⟨1, by decide⟩
    have h011 : (![0, 1, 1] : Fin 3 → ℤ) ∈ D3FccLattice := ⟨1, by decide⟩
    rcases hw _ h200 with ⟨a0, ha0⟩
    rcases hw _ h020 with ⟨a1, ha1⟩
    rcases hw _ h002 with ⟨a2, ha2⟩
    rcases hw _ h110 with ⟨k01, hk01⟩
    rcases hw _ h011 with ⟨k12, hk12⟩
    rw [Fin.sum_univ_three] at ha0 ha1 ha2 hk01 hk12
    change w 0 * ((2 : ℤ) : ℚ) + w 1 * ((0 : ℤ) : ℚ) + w 2 * ((0 : ℤ) : ℚ) = (a0 : ℚ) at ha0
    change w 0 * ((0 : ℤ) : ℚ) + w 1 * ((2 : ℤ) : ℚ) + w 2 * ((0 : ℤ) : ℚ) = (a1 : ℚ) at ha1
    change w 0 * ((0 : ℤ) : ℚ) + w 1 * ((0 : ℤ) : ℚ) + w 2 * ((2 : ℤ) : ℚ) = (a2 : ℚ) at ha2
    change w 0 * ((1 : ℤ) : ℚ) + w 1 * ((1 : ℤ) : ℚ) + w 2 * ((0 : ℤ) : ℚ) = (k01 : ℚ) at hk01
    change w 0 * ((0 : ℤ) : ℚ) + w 1 * ((1 : ℤ) : ℚ) + w 2 * ((1 : ℤ) : ℚ) = (k12 : ℚ) at hk12
    have hw0 : w 0 = (a0 : ℚ) / 2 := by push_cast at ha0; linarith
    have hw1 : w 1 = (a1 : ℚ) / 2 := by push_cast at ha1; linarith
    have hw2 : w 2 = (a2 : ℚ) / 2 := by push_cast at ha2; linarith
    have hsum01Q : ((a0 + a1 : ℤ) : ℚ) = ((2 * k01 : ℤ) : ℚ) := by
      push_cast at hk01 ⊢
      linarith
    have hsum12Q : ((a1 + a2 : ℤ) : ℚ) = ((2 * k12 : ℤ) : ℚ) := by
      push_cast at hk12 ⊢
      linarith
    have hsum01 : a0 + a1 = 2 * k01 := Int.cast_inj.mp hsum01Q
    have hsum12 : a1 + a2 = 2 * k12 := Int.cast_inj.mp hsum12Q
    refine ⟨![a0, a1, a2], ?_, ?_, ?_⟩
    · intro j
      fin_cases j
      · simpa using hw0
      · simpa using hw1
      · simpa using hw2
    · change a0 % 2 = a1 % 2; omega
    · change a1 % 2 = a2 % 2; omega
  · rintro ⟨a, hwa, hp01, hp12⟩ x hx
    rcases hx with ⟨s, hs⟩
    have hd1 : ∃ d1 : ℤ, a 1 = a 0 + 2 * d1 := ⟨(a 1 - a 0) / 2, by omega⟩
    have hd2 : ∃ d2 : ℤ, a 2 = a 0 + 2 * d2 := ⟨(a 2 - a 0) / 2, by omega⟩
    rcases hd1 with ⟨d1, hd1⟩
    rcases hd2 with ⟨d2, hd2⟩
    refine ⟨a 0 * s + d1 * x 1 + d2 * x 2, ?_⟩
    rw [Fin.sum_univ_three, hwa 0, hwa 1, hwa 2]
    have hint : a 0 * x 0 + a 1 * x 1 + a 2 * x 2 =
        2 * (a 0 * s + d1 * x 1 + d2 * x 2) := by
      rw [hd1, hd2]
      linear_combination a 0 * hs
    have hintQ : ((a 0 * x 0 + a 1 * x 1 + a 2 * x 2 : ℤ) : ℚ) =
        2 * ((a 0 * s + d1 * x 1 + d2 * x 2 : ℤ) : ℚ) := by
      exact_mod_cast hint
    push_cast at hintQ ⊢
    linarith

/-- **`P(A₃) ≃ D₃*` Weight-Lattice Bijection:**
`a3ToD3VecQ` maps `A3WeightLatticeQ` bijectively onto `D3DualLatticeQ` (`= BccHalfLatticeQ`),
with inverse `d3ToA3VecQ`, sending the fundamental weight `ω₁ = (3/4, -1/4, -1/4, -1/4) ∈ P(A₃)`
to the BCC body center `(1/2, 1/2, 1/2) ∈ D₃* \ D₃`. -/
theorem a3WeightLatticeQ_iff_d3DualLatticeQ :
    (∀ μ ∈ A3WeightLatticeQ, a3ToD3VecQ μ ∈ D3DualLatticeQ) ∧
      (∀ w ∈ D3DualLatticeQ, d3ToA3VecQ w ∈ A3WeightLatticeQ) ∧
      (![(3 : ℚ) / 4, -1 / 4, -1 / 4, -1 / 4] ∈ A3WeightLatticeQ ∧
        a3ToD3VecQ ![(3 : ℚ) / 4, -1 / 4, -1 / 4, -1 / 4] = ![(1 : ℚ) / 2, 1 / 2, 1 / 2] ∧
        (![(1 : ℚ) / 2, 1 / 2, 1 / 2] : Fin 3 → ℚ) ∈ BccHalfLatticeQ) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro μ ⟨hμ0, hμdual⟩ x hx
    let α := a3ToD3LinearEquiv.symm ⟨x, hx⟩
    have hα0 : (α.1 0 : ℚ) + (α.1 1 : ℚ) + (α.1 2 : ℚ) + (α.1 3 : ℚ) = 0 := by
      have hαZ : α.1 0 + α.1 1 + α.1 2 + α.1 3 = 0 := α.2
      exact_mod_cast hαZ
    have himg : a3ToD3VecQ (fun i => (α.1 i : ℚ)) = fun j => (x j : ℚ) := by
      ext j
      rw [a3ToD3VecQ_intCast]
      have hx_eq : (a3ToD3LinearEquiv α).1 = x :=
        congrArg Subtype.val (a3ToD3LinearEquiv.apply_symm_apply ⟨x, hx⟩)
      exact congrArg (fun z : ℤ => (z : ℚ)) (congrFun hx_eq j)
    rcases hμdual α.1 α.2 with ⟨k, hk⟩
    refine ⟨k, ?_⟩
    rw [← hk, ← a3ToD3VecQ_preserves_inner hμ0 hα0, himg]
  · intro w hw
    refine ⟨d3ToA3VecQ_zero_sum w, ?_⟩
    intro α hα
    have hα0 : (α 0 : ℚ) + (α 1 : ℚ) + (α 2 : ℚ) + (α 3 : ℚ) = 0 := by
      have hαZ : α 0 + α 1 + α 2 + α 3 = 0 := hα
      exact_mod_cast hαZ
    rcases hw (a3ToD3Vec α) (a3ToD3Vec_mem_d3 hα) with ⟨k, hk⟩
    refine ⟨k, ?_⟩
    rw [← a3ToD3VecQ_preserves_inner (d3ToA3VecQ_zero_sum w) hα0, a3ToD3VecQ_d3ToA3VecQ]
    have himg : a3ToD3VecQ (fun i => (α i : ℚ)) = fun j => (a3ToD3Vec α j : ℚ) := by
      ext j; exact a3ToD3VecQ_intCast α j
    rw [himg, hk]
  · refine ⟨⟨by show (3 : ℚ) / 4 + -1 / 4 + -1 / 4 + -1 / 4 = 0; norm_num, ?_⟩, ?_, ?_⟩
    · intro α hα
      have hαZ : α 0 + α 1 + α 2 + α 3 = 0 := hα
      refine ⟨α 0, ?_⟩
      rw [Fin.sum_univ_four]
      change (3 : ℚ) / 4 * (α 0 : ℚ) + (-1 / 4) * (α 1 : ℚ) +
        (-1 / 4) * (α 2 : ℚ) + (-1 / 4) * (α 3 : ℚ) = (α 0 : ℚ)
      have hαQ : (α 0 : ℚ) + (α 1 : ℚ) + (α 2 : ℚ) + (α 3 : ℚ) = 0 := by
        exact_mod_cast hαZ
      linarith
    · ext j; fin_cases j <;> simp [a3ToD3VecQ] <;> norm_num
    · refine ⟨![1, 1, 1], ?_, rfl, rfl⟩
      intro j; fin_cases j <;> simp

/-- **Complete Theorem Bundle for `prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb`.**
Conjoins `kashiwara_crystal_a3_d3_and_watson_fcc_coulomb_package` (Items 1–3) with the full
dual weight-lattice bijection `P(A₃) ≃ D₃* = BccHalfLatticeQ`. -/
theorem kashiwara_crystal_a3_d3_and_watson_fcc_coulomb_complete
    (R : Type*) [CommRing R] :
    -- Full package (Items 1, 2, 3)
    ((∀ u : A3RootLattice, (a3ToD3LinearEquiv u).1 = a3ToD3Vec u.1) ∧
      (∀ x : D3FccLattice, (a3ToD3LinearEquiv.symm x).1 = d3ToA3Vec x.1) ∧
      (∀ x : Fin 3 → ℤ, ∀ s : ℤ, x 0 + x 1 + x 2 = 2 * s →
        d3ToA3Vec x = ![s, x 0 - s, x 1 - s, x 2 - s]) ∧
      (∀ u w : A3RootLattice,
        (∑ j : Fin 3, (a3ToD3LinearEquiv u).1 j * (a3ToD3LinearEquiv w).1 j) =
          ∑ i : Fin 4, u.1 i * w.1 i) ∧
      a3Roots.card = 12 ∧ fccNearestNeighbors.card = 12 ∧
      a3Roots.image a3ToD3Vec = fccNearestNeighbors ∧
      ((![1, 1, 1] : Fin 3 → ℤ) ∉ D3FccLattice ∧
        a3ToD3Vec ![3, -1, -1, -1] = ![2, 2, 2]) ∧
      -- Explicit P(A₃) ≃ D₃* = BCC dual weight-lattice characterization
      D3DualLatticeQ = BccHalfLatticeQ ∧
      (∀ μ ∈ A3WeightLatticeQ, a3ToD3VecQ μ ∈ D3DualLatticeQ ∧
        d3ToA3VecQ (a3ToD3VecQ μ) = μ) ∧
      (∀ w ∈ D3DualLatticeQ, d3ToA3VecQ w ∈ A3WeightLatticeQ ∧
        a3ToD3VecQ (d3ToA3VecQ w) = w) ∧
      (![(3 : ℚ) / 4, -1 / 4, -1 / 4, -1 / 4] ∈ A3WeightLatticeQ ∧
        a3ToD3VecQ ![(3 : ℚ) / 4, -1 / 4, -1 / 4, -1 / 4] = ![(1 : ℚ) / 2, 1 / 2, 1 / 2] ∧
        (![(1 : ℚ) / 2, 1 / 2, 1 / 2] : Fin 3 → ℚ) ∈ BccHalfLatticeQ)) ∧
    -- Item 2: crystal confinement and quartet closure
    (((∀ b : Fin 3, ¬ IsCrystalSinglet sl3Crystal b) ∧
        (∀ b : Fin 3 × Fin 3, ¬ IsCrystalSinglet sl3TwoQuarkCrystal b) ∧
        (∀ b : (Fin 3 × Fin 3) × Fin 3,
          IsCrystalSinglet sl3ThreeQuarkCrystal b ↔ b = ((0, 1), 2))) ∧
      ((∀ a : Fin 4, ¬ IsCrystalSinglet sl4Crystal a) ∧
        (∀ p : Fin 4 × Fin 4, p.1 < p.2 → ¬ IsCrystalSinglet sl4Tensor2 p) ∧
        (∀ p : (Fin 4 × Fin 4) × Fin 4, p.1.1 < p.1.2 ∧ p.1.2 < p.2 →
          ¬ IsCrystalSinglet sl4Tensor3 p) ∧
        (∀ a b c d : Fin 4, a < b → b < c → c < d →
          (IsCrystalSinglet sl4Tensor4 (((a, b), c), d) ↔
            a = 0 ∧ b = 1 ∧ c = 2 ∧ d = 3)) ∧
        ∀ A : ℕ, 5 ≤ A →
          (Finset.univ.filter (fun s : Finset (Fin 4) => s.card = A)).card = 0)) ∧
    -- Item 3: the Watson–Cserti identities
    (∀ G I : (Fin 3 → ℤ) → R,
      (∀ e ∈ fccNearestNeighbors, G e = G ![1, 1, 0]) →
      12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1 →
      (∀ v, I v = 4 * G v) →
      12 * (G 0 - G ![1, 1, 0]) = 1 ∧
        6 * (2 * (G 0 - G ![1, 1, 0])) = 1 ∧
        3 * (I 0 - I ![1, 1, 0]) = 1) ∧
    (∀ G I : (Fin 3 → ℤ) → R,
      IsOctahedralSymmetric G →
      12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1 →
      (∀ v, I v = 4 * G v) →
      12 * (G 0 - G ![1, 1, 0]) = 1 ∧
        6 * (2 * (G 0 - G ![1, 1, 0])) = 1 ∧
        3 * (I 0 - I ![1, 1, 0]) = 1) := by
  have hpkg := kashiwara_crystal_a3_d3_and_watson_fcc_coulomb_package R
  have hwt := a3WeightLatticeQ_iff_d3DualLatticeQ
  rcases hpkg with ⟨⟨h1a, h1b, h1c, h1d, h1e, h1f, h1g, h1h⟩, h2, h3a, h3b⟩
  refine ⟨⟨h1a, h1b, h1c, h1d, h1e, h1f, h1g, h1h,
    d3DualLatticeQ_eq_bccHalfLatticeQ,
    fun μ hμ => ⟨hwt.1 μ hμ, d3ToA3VecQ_a3ToD3VecQ hμ.1⟩,
    fun w hw => ⟨hwt.2.1 w hw, a3ToD3VecQ_d3ToA3VecQ w⟩,
    hwt.2.2⟩, h2, h3a, h3b⟩

end QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice
