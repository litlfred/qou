import HeckeTemperleyLieb.SeminormalRep
import HeckeTemperleyLieb.SeminormalCharacterConnector

/-!
# Backing for `prop:wigner-2-coefficient`

For a self-conjugate shape `μ = μᵀ` with `|μ| = n + 1`, and every generator `σ_i` of the Hecke
algebra `H_{n+1}(K, q)` (`σ² = (q − q⁻¹)σ + 1`, `q` not a root of unity), the trace of `σ_i` in the
Hoefsmit seminormal representation of shape `μ` satisfies

  `2 · tr(σ_i) = dim(μ) · (q − q⁻¹)`,

hence `tr(σ_i)/dim(μ) = (q − q⁻¹)/2` when `2` and `dim(μ)` are invertible in `K`.

Proof as in the narrative: the diagonal entry at tableau `T` is `a_ρ`, `ρ = axialDist T i`;
conjugate transposition `T ↦ Tᵀ` is an involution of `SYT(μ)` negating every axial distance
(`axialDist_selfTranspose`), and `a_ρ + a_{−ρ} = q − q⁻¹`.
-/

namespace QOU.MassTheory.Backing.Wigner2Coefficient

open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal QOU.Mathlib
open QOU.BraidKnot.SeminormalCharacterConnector

variable {μ : YoungDiagram}

/-- Conjugate transposition moves the cell of every entry `k` to its coordinate swap. -/
theorem cellOf_selfTranspose' (h : μ.transpose = μ) (T : StandardYoungTableau μ) {k : ℕ}
    (hk : k ∈ Set.Icc 1 μ.cells.card) :
    TableauCells.cellOf (selfTranspose h T) k = Prod.swap (TableauCells.cellOf T k) := by
  apply TableauCells.cellOf_unique
  · have h1 : TableauCells.cellOf T k ∈ (μ.transpose.cells : Set (ℕ × ℕ)) := by
      rw [h]; exact Finset.mem_coe.mpr (TableauCells.cellOf_mem T hk)
    exact Finset.mem_coe.mp ((swap_bijOn_cells μ).mapsTo h1)
  · rw [selfTranspose_entry]; exact TableauCells.entry_cellOf T hk

/-- Conjugate transposition negates the axial distance of every generator. -/
theorem axialDist_selfTranspose (h : μ.transpose = μ) (T : StandardYoungTableau μ) {k : ℕ}
    (hk : k ∈ Set.Icc 1 μ.cells.card) (hk' : k + 1 ∈ Set.Icc 1 μ.cells.card) :
    axialDist (selfTranspose h T) k = -axialDist T k := by
  unfold axialDist
  rw [cellOf_selfTranspose' h T hk, cellOf_selfTranspose' h T hk']
  simp only [QOU.SchurWeyl.axialDistance, QOU.SchurWeyl.cellContent,
    Prod.fst_swap, Prod.snd_swap]
  ring

variable {K : Type*} [Field K]

/-- **`prop:wigner-2-coefficient`, trace form.** `2 · tr ρ_μ(σ_i) = dim(μ) · (q − q⁻¹)`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/wigner-2-coefficient.md
theorem two_mul_trace_sigma (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (h : μ.transpose = μ) (n : ℕ) (hN : μ.cells.card = n + 1) (i : Fin n) :
    2 * (SeminormalRep.seminormalRep q hq0 hq2 n hN (Hecke.σ K q q⁻¹ n i)).trace =
      (Fintype.card (StandardYoungTableau μ) : K) * (q - q⁻¹) := by
  rw [SeminormalRep.seminormalRep_σ]
  set k : ℕ := (i : ℕ) + 1 with hkdef
  have hk : k ∈ Set.Icc 1 μ.cells.card := ⟨by omega, by have := i.isLt; omega⟩
  have hk' : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, by have := i.isLt; omega⟩
  let f : StandardYoungTableau μ → K := fun T => seminormalParam q (axialDist T k)
  have htr : (SeminormalRep.seminormalGen q n hN i).trace = ∑ T, f T := by
    simp only [Matrix.trace, Matrix.diag, SeminormalRep.seminormalGen, SeminormalRep.genMat_diag,
      f, hkdef]
  have hpair : ∀ T, f T + f (selfTranspose h T) = q - q⁻¹ := by
    intro T
    simp only [f]
    rw [axialDist_selfTranspose h T hk hk', add_comm]
    have hd0 := axialDist_ne_zero T hk hk'
    have hpow : q ^ (-2 * -axialDist T k) ≠ 1 := GenericParameter.zpow_ne_one hq2 (by omega)
    have := seminormalParam_add_neg q (-axialDist T k) hq0 hpow
    rwa [neg_neg] at this
  let e : StandardYoungTableau μ ≃ StandardYoungTableau μ :=
    ⟨selfTranspose h, selfTranspose h, selfTranspose_selfTranspose h,
      selfTranspose_selfTranspose h⟩
  have hre : ∑ T, f (selfTranspose h T) = ∑ T, f T := Equiv.sum_comp e f
  rw [htr, two_mul]
  nth_rewrite 2 [← hre]
  rw [← Finset.sum_add_distrib, Finset.sum_congr rfl (fun T _ => hpair T), Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul]

/-- **`prop:wigner-2-coefficient`.** `tr(σ_i)/dim(μ) = (q − q⁻¹)/2`, and so for any weight
`w`, `w · tr(σ_i)/dim(μ) = w · (q − q⁻¹)/2` (the substitution giving `C_μ`). -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/wigner-2-coefficient.md
theorem wigner_2_coefficient (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (h : μ.transpose = μ) (n : ℕ) (hN : μ.cells.card = n + 1) (i : Fin n)
    (h2 : (2 : K) ≠ 0) (hd : (Fintype.card (StandardYoungTableau μ) : K) ≠ 0) :
    (SeminormalRep.seminormalRep q hq0 hq2 n hN (Hecke.σ K q q⁻¹ n i)).trace
        / (Fintype.card (StandardYoungTableau μ) : K) = (q - q⁻¹) / 2 ∧
    ∀ w : K, w * ((SeminormalRep.seminormalRep q hq0 hq2 n hN (Hecke.σ K q q⁻¹ n i)).trace
        / (Fintype.card (StandardYoungTableau μ) : K)) = w * ((q - q⁻¹) / 2) := by
  have key := two_mul_trace_sigma q hq0 hq2 h n hN i
  have e : (SeminormalRep.seminormalRep q hq0 hq2 n hN (Hecke.σ K q q⁻¹ n i)).trace
      / (Fintype.card (StandardYoungTableau μ) : K) = (q - q⁻¹) / 2 := by
    rw [div_eq_div_iff hd h2]; linear_combination key
  exact ⟨e, fun w => by rw [e]⟩

end QOU.MassTheory.Backing.Wigner2Coefficient
