import Mathlib.Data.Finset.Basic
import QOU.StandardModel.Photon
import BraidKnotOctonion.PieriSupport
import BraidKnotOctonion.QuantumGLNotRootOfUnity
import BraidKnotOctonion.PieriSpinShift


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
its vertex term `σ₀σ₁⁻¹`.

* `pieri_one_box_shift`: a product with an element of the next level has support in the partitions
  that contain `λ`, over any commutative ring in which the seminormal form exists.
* `tensor_support`: on `V^{⊗(n+1)}`, `V = ℂ²`, only those with at most two rows are left.
* `pieri_photon_shift`: the proposition, for the photon itself.
* `pieri_photon_spin_shift`: the same on `V^{⊗(m+2)}` in spin language: from a spin-`j` state
  (`λ` two-row, `2j = λ₁ − λ₂`) the photon reaches only spin `j ± 1/2`.

LaTeX label: `prop:pieri-photon-shift`

## References

- [fulton1997] Young Tableaux (Cambridge University Press, 1997),
  Chapter 2.
- [kassel1995] Quantum Groups (Springer GTM 155, 1995), Chapter XI.
- [leitner2026] braids-and-knots / pieri-photon-shift
-/

namespace QOU.Photon

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter
open QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.JimboGL QOU.Mathlib

/-- **The Pieri rule, general form.** Let `y ∈ H_{m+1}(q)` be supported on the `λ`-block (its
seminormal matrix vanishes on every other partition). For every `a ∈ H_{m+2}(q)` and every
`μ ⊢ m + 2` that is not `λ` with one box added, the seminormal matrix of `a · y` at `μ` vanishes. -/
-- Ref: [fulton1997] Young Tableaux, Ch. 2
theorem pieri_one_box_shift {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (hq2 : GenericUnits q) (m : ℕ) (lam : YoungDiagram) (y : Hecke R q qi m)
    (hy : SupportedOn hqi hq2 m lam y) (a : Hecke R q qi (m + 1))
    (μ : YoungDiagram) (hN : μ.cells.card = m + 2)
    (hμ : ∀ (c : ℕ × ℕ) (hc : IsCornerCell μ c), eraseCorner μ c hc ≠ lam) :
    seminormalRepOf q qi hqi hq2 (m + 1) hN (a * heckeIncl R q qi m y) = 0 :=
  pieri_support hqi hq2 m lam y hy a μ hN hμ

/-- **On the tensor power.** If the operator of `a · y` on `V^{⊗(m+2)}`, `V = ℂ²`, sends some vector
to one with a nonzero component in the isotypic part of `μ`, then `μ` is `λ` plus one box and has at
most two rows. -/
theorem tensor_support {q : ℂ} (hq0 : q ≠ 0) (hq2 : NotRootOfUnity q) (m : ℕ) (lam : YoungDiagram)
    (y : Hecke ℂ q q⁻¹ m)
    (hy : SupportedOn (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.1 hq2) m lam y)
    (a : Hecke ℂ q q⁻¹ (m + 1)) (v : QuantumGL.TensorSpace ℂ 2 (m + 1)) (μ : Nat.Partition (m + 2))
    (k : StandardYoungTableau (partitionShape μ))
    (h : (QuantumGL.isotypicDecomp 2 q hq0 hq2 (m + 1)).symm
      (QuantumGL.rho 2 q hq0 (m + 1) (a * heckeIncl ℂ q q⁻¹ m y) v) μ k ≠ 0) :
    (∃ (c : ℕ × ℕ) (hc : IsCornerCell (partitionShape μ) c),
      eraseCorner (partitionShape μ) c hc = lam) ∧ (partitionShape μ).colLen 0 ≤ 2 := by
  obtain ⟨f, rfl⟩ := (QuantumGL.isotypicDecomp 2 q hq0 hq2 (m + 1)).surjective v
  rw [QuantumGL.rho_isotypicDecomp, LinearEquiv.symm_apply_apply] at h
  constructor
  · by_contra hc
    push_neg at hc
    refine h (Finset.sum_eq_zero fun l _ => ?_)
    have h0 := pieri_one_box_shift (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.1 hq2) m
      lam y hy a (partitionShape μ) (partitionShape_card_succ μ) hc
    have h1 := congrFun (congrFun h0 k) l
    exact (congrArg (· • f μ l) h1).trans (zero_smul _ _)
  · by_contra hc
    have hb := (QuantumGL.mult_eq_bot_iff_notRoot (d := 2) q hq0 hq2 (m + 1) μ).2 (not_le.1 hc)
    refine h (Subtype.ext ((Submodule.mem_bot ℂ).1 (hb ▸ Subtype.property _)))

/-- **`prop:pieri-photon-shift`.** Let `y ∈ H_{m+1}(q)`, `q ∈ ℂ` not zero and not a root of unity, be
supported on the block `λ`, and let `γ(φ) = 1 + φ₀σ_a + φ₁σ_b + φ₀₁σ_aσ_b⁻¹`.

1. If `a, b` are generators of `H_{m+1}(q)`, then `γ y` is supported on `λ`.
2. If they are generators of `H_{m+2}(q)`, the support of `γ y` consists of partitions that are `λ`
   plus one box.
3. On `V^{⊗(m+2)}` only those with at most two rows occur. -/
theorem pieri_photon_shift {q : ℂ} (hq0 : q ≠ 0) (hq2 : NotRootOfUnity q) (m : ℕ)
    (lam : YoungDiagram) (y : Hecke ℂ q q⁻¹ m)
    (hy : SupportedOn (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.1 hq2) m lam y)
    (φ : Colour ℂ) :
    (∀ a b : Fin m, SupportedOn (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.1 hq2) m lam
      (photon (Hecke.σ ℂ q q⁻¹ m a) (Hecke.σUnit ℂ q q⁻¹ m (mul_inv_cancel₀ hq0) b) φ * y)) ∧
    ∀ a b : Fin (m + 1),
      let γ := photon (Hecke.σ ℂ q q⁻¹ (m + 1) a)
        (Hecke.σUnit ℂ q q⁻¹ (m + 1) (mul_inv_cancel₀ hq0) b) φ
      (∀ (μ : YoungDiagram) (hN : μ.cells.card = m + 2),
        seminormalRepOf q q⁻¹ (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.1 hq2) (m + 1) hN
          (γ * heckeIncl ℂ q q⁻¹ m y) ≠ 0 →
        ∃ (c : ℕ × ℕ) (hc : IsCornerCell μ c), eraseCorner μ c hc = lam) ∧
      ∀ (v : QuantumGL.TensorSpace ℂ 2 (m + 1)) (μ : Nat.Partition (m + 2))
        (k : StandardYoungTableau (partitionShape μ)),
        (QuantumGL.isotypicDecomp 2 q hq0 hq2 (m + 1)).symm
          (QuantumGL.rho 2 q hq0 (m + 1) (γ * heckeIncl ℂ q q⁻¹ m y) v) μ k ≠ 0 →
        (∃ (c : ℕ × ℕ) (hc : IsCornerCell (partitionShape μ) c),
          eraseCorner (partitionShape μ) c hc = lam) ∧ (partitionShape μ).colLen 0 ≤ 2 :=
  ⟨fun _ _ => supportedOn_mul_left _ _ m lam y hy _, fun _ _ =>
    ⟨fun μ hN h => exists_corner_of_pieri_ne_zero _ _ m lam y hy _ μ hN h,
      fun v μ k h => tensor_support hq0 hq2 m lam y hy _ v μ k h⟩⟩

/-- **The Pieri shift as a spin selection rule.** With `λ` a shape of spin `j`
(`twiceSpin λ = λ₁ − λ₂ = 2j`) and `γ` a photon reaching one strand past `y`, every isotypic
component of `γ y` on `V^{⊗(m+2)}`, `V = ℂ²`, has spin `j + 1/2` or `j − 1/2`. -/
theorem pieri_photon_spin_shift {q : ℂ} (hq0 : q ≠ 0) (hq2 : NotRootOfUnity q) (m : ℕ)
    (lam : YoungDiagram) (y : Hecke ℂ q q⁻¹ m)
    (hy : SupportedOn (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.1 hq2) m lam y)
    (φ : Colour ℂ) (a b : Fin (m + 1)) (v : QuantumGL.TensorSpace ℂ 2 (m + 1))
    (μ : Nat.Partition (m + 2)) (k : StandardYoungTableau (partitionShape μ))
    (h : (QuantumGL.isotypicDecomp 2 q hq0 hq2 (m + 1)).symm
      (QuantumGL.rho 2 q hq0 (m + 1) (photon (Hecke.σ ℂ q q⁻¹ (m + 1) a)
        (Hecke.σUnit ℂ q q⁻¹ (m + 1) (mul_inv_cancel₀ hq0) b) φ * heckeIncl ℂ q q⁻¹ m y) v) μ k
        ≠ 0) :
    twiceSpin (partitionShape μ) = twiceSpin lam + 1 ∨
      twiceSpin (partitionShape μ) = twiceSpin lam - 1 := by
  obtain ⟨⟨c, hc, he⟩, hrow⟩ := tensor_support hq0 hq2 m lam y hy _ v μ k h
  exact twiceSpin_of_eraseCorner hrow hc he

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

end QOU.Photon
