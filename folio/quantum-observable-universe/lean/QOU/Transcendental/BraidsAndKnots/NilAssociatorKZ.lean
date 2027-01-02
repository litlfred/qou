import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.FiniteClass
import QOU.Transcendental.BraidsAndKnots.KZGroupLike
import QOU.BraidsAndKnots.RationalAssociator.KZTowerTarget
import QOU.BraidsAndKnots.RationalAssociator.NilOfAssociator

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Knizhnik–Zamolodchikov associator on nilpotent elements

Beans `qou-3fdg`, `qou-tnz5`. At the scale `−1/(2πi)` the half-monodromy `e^{−iπx}` is `exp(a/2)`
(`eπ_scale`), so the KZ associator on finite-dimensional `ℂ`-algebras gives a `NilAssociator ℂ` for them (`kzNil`),
and by `NilAssociator.exists_assoc` a group-like `ℂ`-associator modulo words of every length: the instance
`KZAssociatorExists ℂ`. The rational associators are in `RationalAssociator/AllLevels.lean`.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, §5

Archimedean step: T2 eπ_scale
-/

namespace QOU.KZ.NilAssociatorKZ

open QOU.KZ.KZHexagon QOU.KZ.AssociatorLaws QOU.BraidsAndKnots.RationalAssociator

/-- The scale `−1/(2πi)`. -/
noncomputable def scale : ℂ := -(2 * Real.pi * Complex.I)⁻¹

theorem eπ_scale {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] {N : ℕ} {x : R} (hx : x ^ N = 0) :
    eπ (scale • x) = expHalfK ℂ N x := by
  have hs : -(Real.pi * Complex.I) * scale = 1 / 2 := by
    have h : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
    have hI := Complex.I_ne_zero
    rw [scale]; field_simp
  have h (n : ℕ) : (n.factorial⁻¹ : ℂ) • ((1 / 2 : ℂ) • x) ^ n =
      algebraMap ℚ ℂ (((2 ^ n * n.factorial : ℕ) : ℚ)⁻¹) • x ^ n := by
    rw [smul_pow, smul_smul]
    congr 1
    rw [eq_ratCast]; push_cast
    rw [mul_inv, one_div, inv_pow, mul_comm]
  rw [eπ, smul_smul, hs, NormedSpace.exp_eq_tsum ℂ]
  change ∑' n : ℕ, (n.factorial⁻¹ : ℂ) • ((1 / 2 : ℂ) • x) ^ n = _
  rw [tsum_eq_sum (s := Finset.range N) fun n hn => ?_, expHalfK]
  · exact Finset.sum_congr rfl fun n _ => h n
  · rw [h, pow_eq_zero_of_le (not_lt.mp fun h => hn (Finset.mem_range.mpr h)) hx, smul_zero]

/-- The property of being finite-dimensional. -/
abbrev FinDim (B : Type) [Ring B] [Algebra ℂ B] : Prop := Module.Finite ℂ B

instance (B : Type) [Ring B] [Algebra ℂ B] [h : Fact (FinDim B)] : Module.Finite ℂ B := h.out

/-- The KZ associator over the finite-dimensional `ℂ`-algebras. -/
noncomputable def kzFin : Associator (algClass.{0} ℂ FinDim) :=
  kzFinite.comap (fun X : AlgOf ℂ FinDim => ⟨X.carrier⟩)
    (fun {X Y} f => ∀ r : ℂ, f (algebraMap ℂ X.carrier r) = algebraMap ℂ Y.carrier r) fun _ hf => hf

/-- **The KZ associator on the nilpotent elements of the finite-dimensional `ℂ`-algebras.** -/
noncomputable def kzNil : NilAssociator.{0} ℂ FinDim :=
  NilAssociator.ofAssociator kzFin scale
    (fun X _ _ hx => @eπ_scale X.carrier (finNormedRing X.carrier) (finNormedAlgebra X.carrier) _ _ hx)
    fun X => @KZShiftPhi.Φ_mul X.carrier (finNormedRing X.carrier) (finNormedAlgebra X.carrier)
      (finCompleteSpace X.carrier)

/-- **`KZAssociatorExists ℂ`**: a group-like associator over `ℂ` modulo words of every length. -/
instance : KZTowerTarget.KZAssociatorExists ℂ :=
  ⟨fun _ hN => kzNil.exists_assoc (fun _ _ _ h => h) (by omega)⟩

end QOU.KZ.NilAssociatorKZ
