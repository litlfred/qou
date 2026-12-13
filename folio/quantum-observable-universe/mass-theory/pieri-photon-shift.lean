import Mathlib.Data.Finset.Basic
import QOU.StandardModel.Photon
import BraidKnotOctonion.PieriSupport
import HeckeTemperleyLieb.YoungLatticeUpOperator
import BraidKnotOctonion.JimboActionKernel


/-!
# QOU.Photon.Pieri — Pieri rule shift for degree-one Hecke elements

The photon is `def:photon`, `QOU.Photon.photon`:
`γ(φ) = 𝟙 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` (owner ruling, bean `qou-99qc`,
2026-11-18, confirmed 2026-11-20; the fourth term is the chiral vertex).
Multiplied against a state `β_m` supported on the partition `λ`, its support
is contained in `{λ}` (same level) or in the partitions containing `λ` with one
box more (next level). No box is ever removed. The
degree-one element `1 + Σ_i φ_i σ_i` of the earlier statement is the named
specialisation `φ₀₁ = 0` on one strand pair (photon-usage audit 2026-11-17, C10).

Step 1 of the narrative proof, for the four-term photon, is
`commute_photon_of_commute` below: anything commuting with `σ₀` and `σ₁`
(e.g. a central idempotent `e_λ`) commutes with the whole photon, including
its vertex term `σ₀σ₁⁻¹`. The `λ ± □` part (a photon reaching one further
strand) is `pieri_one_box_shift`, proved for every `m` and every partition
from the seminormal branching in `QOU.SchurWeyl.PieriSupport` (no `sorry`).

The headline containment on `V_{1/2}^{⊗(n+1)}` is `photon_pieri_tensor`; the
three-row vanishing there comes from Jimbo's `Ř`-matrix action
(`JimboActionKernel.jimbo_eq_zero_iff_twoRow_blocks_vanish`).

LaTeX label: `prop:pieri-photon-shift`

## References

- [fulton1997] Young Tableaux (Cambridge University Press, 1997),
  Chapter 2.
- [kassel1995] Quantum Groups (Springer GTM 155, 1995), Chapter XI.
- [leitner2026] braids-and-knots / pieri-photon-shift
-/

namespace QOU.Photon

/-- **The Pieri rule, general form.** Let `y ∈ H_m(q)` be supported on the
    `λ`-block (its seminormal representation vanishes on every other partition of
    `m`). For every `a ∈ H_{m+1}(q)` and every `μ ⊢ m + 1` that is not `λ` with one
    box added, the seminormal representation of `a · y` at `μ` vanishes. So the
    support of `a · y` lies in `{μ ⊃ λ, |μ| = |λ| + 1}`, the three-row shape
    included. This is case 2 of the content block before the restriction to
    `V_{1/2}^{⊗(n+1)}`; it holds for every `m` and every `λ`.

    Proved in `QOU/SchurWeyl/PieriSupport.lean` from the seminormal branching
    `compress_seminormalRep_heckeIncl`. It replaces the earlier statement over an
    abstract `PieriInterface`, whose sets were not tied to Young's lattice and so
    could not be proved (QA on #8888, 2026-11-21). Real field, `q ≠ 0` and not a
    root of unity: the seminormal machinery is stated over `ℝ` (§7c, archimedean
    side of the wall). -/
-- Ref: [fulton1997] Young Tableaux, Ch. 2
theorem pieri_one_box_shift {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q)
    (m : ℕ) (lam : YoungDiagram) (y : QOU.SchurWeyl.Hecke ℝ q q⁻¹ m)
    (hy : QOU.SchurWeyl.SeminormalRep.SupportedOn hq0 hq2 m lam y)
    (a : QOU.SchurWeyl.Hecke ℝ q q⁻¹ (m + 1))
    (μ : YoungDiagram) (hN : μ.cells.card = m + 2)
    (hμ : ∀ (c : ℕ × ℕ) (hc : QOU.Mathlib.IsCornerCell μ c),
      QOU.Mathlib.eraseCorner μ c hc ≠ lam) :
    QOU.SchurWeyl.SeminormalRep.seminormalRep q hq0 hq2 (m + 1) hN
      (a * QOU.SchurWeyl.HeckeInclusion.heckeIncl ℝ q q⁻¹ m y) = 0 :=
  QOU.SchurWeyl.SeminormalRep.pieri_support hq0 hq2 m lam y hy a μ hN hμ

/-- **Step 1 for the four-term photon.** If `e` commutes with `σ₀` and with the
    unit `σ₁`, it commutes with every photon `γ(φ)`, the vertex term `σ₀σ₁⁻¹`
    included. With `e = e_λ` central this is the level-`n` containment
    `γ · (e_λ β) = e_λ (γ · β)`. Generic ring, no ordering (§7c). -/
-- Ref: [leitner2026] prop:pieri-photon-shift; def:photon
theorem commute_photon_of_commute {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {e σ₀ : A} {σ₁ : Aˣ} (h0 : Commute e σ₀) (h1 : Commute e (σ₁ : A)) (c : Colour R) :
    Commute e (photon σ₀ σ₁ c) := by
  have hinv : Commute e (↑σ₁⁻¹ : A) := h1.units_inv_right
  have hv : Commute e (vertex σ₀ σ₁) := h0.mul_right hinv
  have hs : ∀ (r : R) {x : A}, Commute e x → Commute e (r • x) := fun r x hx => by
    rw [Algebra.smul_def]
    exact (Algebra.commute_algebraMap_right r e).mul_right hx
  unfold photon
  exact (((Commute.one_right e).add_right (hs _ h0)).add_right (hs _ h1)).add_right (hs _ hv)

/-! ## The photon inside `H_{m+1}(q)`, and the three support theorems

The theorems below close the three gaps a blind review found on 2026-12-13
(issue #14121): the photon itself is named in every support statement, case 1
has its own support theorem, and the two-row containment `λ ± □` is proved.
The photon on the generator pair `(σ_i, σ_{i+1})` is `QOU.Photon.photon` with
`σ₀ = σ_i` and `σ₁ = σ_{i+1}` as a unit (`Hecke.σUnit`, inverse
`σ_{i+1} − (q − q⁻¹)`). -/

open QOU.SchurWeyl QOU.Mathlib

/-- `q · q⁻¹ = 1` for `q ≠ 0`: the hypothesis `Hecke.σUnit` asks for. -/
theorem q_mul_inv_eq_one {q : ℝ} (hq0 : q ≠ 0) : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0

/-- **The photon on the generator pair `(σ_i, σ_{i+1})` of `H_{m+1}(q)`**:
    `γ(φ) = 𝟙 + φ₀σ_i + φ₁σ_{i+1} + φ₀₁σ_iσ_{i+1}⁻¹`, with `i + 1 < m`
    (`Hecke ℝ q q⁻¹ m` has the `m` generators `σ_0, …, σ_{m-1}`). -/
noncomputable def heckePhoton {q : ℝ} (hq0 : q ≠ 0) (m : ℕ) (i : ℕ) (hi : i + 1 < m)
    (c : Colour ℝ) : Hecke ℝ q q⁻¹ m :=
  photon (Hecke.σ ℝ q q⁻¹ m ⟨i, by omega⟩)
    (Hecke.σUnit ℝ q q⁻¹ m (q_mul_inv_eq_one hq0) ⟨i + 1, hi⟩) c

/-- **Case 1: the photon does not move the support (gap 2 of #14121).** If `β`
    is supported on the block `λ` of `H_{m+1}(q)` and the photon's generators
    lie inside `H_{m+1}(q)`, then `γ · β` is still supported on `λ` alone. A
    block is a two-sided ideal, so this holds for any left factor; it is the
    statement `γ e_λ β = e_λ γ β` of the narrative proof, read through the
    seminormal representations. -/
-- Ref: [ram1997] Hecke algebra branching rule
theorem photon_supportedOn_same_level {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) (lam : YoungDiagram)
    (β : Hecke ℝ q q⁻¹ m) (hβ : SeminormalRep.SupportedOn hq0 hq2 m lam β)
    (i : ℕ) (hi : i + 1 < m) (c : Colour ℝ) :
    SeminormalRep.SupportedOn hq0 hq2 m lam (heckePhoton hq0 m i hi c * β) :=
  SeminormalRep.supportedOn_mul_left hq0 hq2 m lam β hβ _

/-- **Case 2 for the photon (gap 3 of #14121).** Read `β ∈ H_{m+1}(q)` in
    `H_{m+2}(q)` and multiply by a photon on any adjacent generator pair of
    `H_{m+2}(q)` (the case of interest is the pair reaching the new strand; the
    statement holds for every pair). The seminormal matrix of `γ · β` vanishes on every `μ ⊢ m + 2` that is not
    `λ` plus one box. -/
-- Ref: [ram1997] Hecke algebra branching rule
theorem photon_pieri_support {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) (lam : YoungDiagram)
    (β : Hecke ℝ q q⁻¹ m) (hβ : SeminormalRep.SupportedOn hq0 hq2 m lam β)
    (i : ℕ) (hi : i + 1 < m + 1) (c : Colour ℝ)
    (μ : YoungDiagram) (hN : μ.cells.card = m + 2)
    (hμ : ∀ (c : ℕ × ℕ) (hc : IsCornerCell μ c), eraseCorner μ c hc ≠ lam) :
    SeminormalRep.seminormalRep q hq0 hq2 (m + 1) hN
      (heckePhoton hq0 (m + 1) i hi c * HeckeInclusion.heckeIncl ℝ q q⁻¹ m β) = 0 :=
  SeminormalRep.pieri_support hq0 hq2 m lam β hβ _ μ hN hμ

/-- **Adding one box to a diagram with at most two rows.** If removing a corner
    of `μ` leaves `λ`, and `λ` has at most two rows (`λ.rowLen 2 = 0`), then the
    box sits in row `0`, `1` or `2`: `μ` agrees with `λ` in every row except
    one row `a ≤ 2`, where it is one longer. -/
theorem rows_of_eraseCorner_eq_twoRow (μ lam : YoungDiagram) (hlam : lam.rowLen 2 = 0)
    (c : ℕ × ℕ) (hc : IsCornerCell μ c) (he : eraseCorner μ c hc = lam) :
    c.1 ≤ 2 ∧ μ.rowLen c.1 = lam.rowLen c.1 + 1 ∧
      ∀ j, j ≠ c.1 → μ.rowLen j = lam.rowLen j := by
  obtain ⟨a, b⟩ := c
  have hrow : ∀ j, lam.rowLen j = if j = a then μ.rowLen j - 1 else μ.rowLen j := by
    intro j; rw [← he]; exact rowLen_eraseCorner μ a b hc j
  have hb : μ.rowLen a = b + 1 := ((corner_iff μ a b).mp hc).1
  have ha : a ≤ 2 := by
    by_contra h
    push_neg at h
    have h2 := hrow 2
    rw [if_neg (by omega)] at h2
    have hanti : μ.rowLen a ≤ μ.rowLen 2 := μ.rowLen_anti 2 a (by omega)
    omega
  refine ⟨ha, ?_, ?_⟩
  · have h := hrow a
    rw [if_pos rfl] at h
    simp only
    omega
  · intro j hj
    have h := hrow j
    rw [if_neg hj] at h
    exact h.symm

/-- **The two-row containment `λ ± □` (gap 1 of #14121).** Let `λ` have at most
    two rows and `β ∈ H_{m+1}(q)` be supported on `λ`. If the photon product
    `γ · β ∈ H_{m+2}(q)` acts nontrivially on a two-row shape `μ ⊢ m + 2`, then
    `μ` is `λ + □ = (λ₁ + 1, λ₂)` or `λ − □ = (λ₁, λ₂ + 1)`.

    The restriction to two-row `μ` is the hypothesis `μ.rowLen 2 = 0`. That the
    three-row component acts by zero on `V_{1/2}^{⊗(n+1)}` is Jimbo's q-Schur–Weyl
    duality: the image of `H_n(q)` in `End(V^{⊗n})`, `dim V = 2`, is the sum of
    the blocks with at most two rows; it is used in `photon_pieri_tensor` below. -/
-- Ref: [jimbo1986] q-Schur–Weyl duality for U_q(gl_N) and H_n(q)
theorem photon_pieri_twoRow {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) (lam : YoungDiagram)
    (hlam : lam.rowLen 2 = 0)
    (β : Hecke ℝ q q⁻¹ m) (hβ : SeminormalRep.SupportedOn hq0 hq2 m lam β)
    (i : ℕ) (hi : i + 1 < m + 1) (c : Colour ℝ)
    (μ : YoungDiagram) (hN : μ.cells.card = m + 2) (hμ2 : μ.rowLen 2 = 0)
    (hne : SeminormalRep.seminormalRep q hq0 hq2 (m + 1) hN
      (heckePhoton hq0 (m + 1) i hi c * HeckeInclusion.heckeIncl ℝ q q⁻¹ m β) ≠ 0) :
    (μ.rowLen 0 = lam.rowLen 0 + 1 ∧ μ.rowLen 1 = lam.rowLen 1) ∨
      (μ.rowLen 0 = lam.rowLen 0 ∧ μ.rowLen 1 = lam.rowLen 1 + 1) := by
  obtain ⟨⟨a, b⟩, hc, he⟩ :=
    SeminormalRep.exists_corner_of_pieri_ne_zero hq0 hq2 m lam β hβ _ μ hN hne
  obtain ⟨ha, hup, hrest⟩ := rows_of_eraseCorner_eq_twoRow μ lam hlam (a, b) hc he
  simp only at ha hup hrest
  have h2 : a ≠ 2 := by
    rintro rfl
    omega
  have ha01 : a = 0 ∨ a = 1 := by omega
  rcases ha01 with rfl | rfl
  · exact Or.inl ⟨hup, hrest 1 (by omega)⟩
  · exact Or.inr ⟨hrest 0 (by omega), hup⟩

/-- **The three-row component is the single shape `(λ₁, λ₂, 1)`.** Without the
    two-row restriction, the only extra shape the photon can reach from a
    two-row `λ` is `λ` with one box in a new third row. -/
-- Ref: [fulton1997] Young Tableaux, Ch. 2
theorem photon_pieri_threeRow {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) (lam : YoungDiagram)
    (hlam : lam.rowLen 2 = 0)
    (β : Hecke ℝ q q⁻¹ m) (hβ : SeminormalRep.SupportedOn hq0 hq2 m lam β)
    (i : ℕ) (hi : i + 1 < m + 1) (c : Colour ℝ)
    (μ : YoungDiagram) (hN : μ.cells.card = m + 2) (hμ2 : μ.rowLen 2 ≠ 0)
    (hne : SeminormalRep.seminormalRep q hq0 hq2 (m + 1) hN
      (heckePhoton hq0 (m + 1) i hi c * HeckeInclusion.heckeIncl ℝ q q⁻¹ m β) ≠ 0) :
    μ.rowLen 0 = lam.rowLen 0 ∧ μ.rowLen 1 = lam.rowLen 1 ∧ μ.rowLen 2 = 1 := by
  obtain ⟨⟨a, b⟩, hc, he⟩ :=
    SeminormalRep.exists_corner_of_pieri_ne_zero hq0 hq2 m lam β hβ _ μ hN hne
  obtain ⟨ha, hup, hrest⟩ := rows_of_eraseCorner_eq_twoRow μ lam hlam (a, b) hc he
  simp only at ha hup hrest
  have ha2 : a = 2 := by
    by_contra h
    exact hμ2 (by rw [hrest 2 (Ne.symm h)]; exact hlam)
  subst ha2
  exact ⟨hrest 0 (by omega), hrest 1 (by omega), by omega⟩

/-- **The main claim on `V_{1/2}^{⊗(m+2)}`: the photon moves the support only to
    `λ ± □`.** Let `λ` have at most two rows, `β ∈ H_{m+1}(q)` be supported on
    `λ`, and `γ` be a photon whose generators reach the new strand. On
    `V^{⊗(m+2)}`, `dim V = 2`, through Jimbo's `Ř`-matrix action, `γ · β` acts by
    zero exactly when its two blocks `λ + □ = (λ₁ + 1, λ₂)` and
    `λ − □ = (λ₁, λ₂ + 1)` vanish. So its action on the tensor space is carried by
    `λ ± □` alone: read as a support statement, the `Ř`-image of `γ · β` is
    determined by those two blocks, so its support on the tensor space is
    contained in `{λ + □, λ − □}`.

    The three-row block needs no separate argument: Jimbo's action kills every
    block with three or more rows (`JimboActionKernel.jimbo_eq_zero_iff_twoRow_blocks_vanish`,
    from the `Ř`-matrix on generators and the positivity of the weighted trace
    form). Every other two-row block vanishes by `photon_pieri_twoRow`. -/
-- Ref: [jimbo1986]; [ram1997]
theorem photon_pieri_tensor {q : ℝ} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) (lam : YoungDiagram)
    (hlam : lam.rowLen 2 = 0)
    (β : Hecke ℝ q q⁻¹ m) (hβ : SeminormalRep.SupportedOn hq0 hq2 m lam β)
    (i : ℕ) (hi : i + 1 < m + 1) (c : Colour ℝ) :
    JimboActionKernel.jimbo q hq0 (m + 1)
        (heckePhoton hq0 (m + 1) i hi c * HeckeInclusion.heckeIncl ℝ q q⁻¹ m β) = 0 ↔
      ∀ (d : YoungDiagram) (hd : d.cells.card = m + 2), d.rowLen 2 = 0 →
        ((d.rowLen 0 = lam.rowLen 0 + 1 ∧ d.rowLen 1 = lam.rowLen 1) ∨
          (d.rowLen 0 = lam.rowLen 0 ∧ d.rowLen 1 = lam.rowLen 1 + 1)) →
        SeminormalRep.seminormalRep q hq0 hq2 (m + 1) hd
          (heckePhoton hq0 (m + 1) i hi c * HeckeInclusion.heckeIncl ℝ q q⁻¹ m β) = 0 := by
  have hgen : ∀ k : ℕ, 0 < k → (q ^ 2 : ℝ) ^ k ≠ 1 := fun k hk => by
    rw [← pow_mul]; exact hq2 (2 * k) (by omega)
  rw [JimboActionKernel.jimbo_eq_zero_iff_twoRow_blocks_vanish q hq0 hq2 hgen]
  constructor
  · intro h d hd hd2 _
    exact h d hd hd2
  · intro h d hd hd2
    by_contra hne
    exact hne (h d hd hd2
      (photon_pieri_twoRow hq0 hq2 m lam hlam β hβ i hi c d hd hd2 hne))

end QOU.Photon
