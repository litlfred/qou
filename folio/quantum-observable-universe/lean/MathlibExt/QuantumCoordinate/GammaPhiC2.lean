import MathlibExt.QuantumCoordinate.GammaPhi
import MathlibExt.PBWCrystal.TypeB2PBW

/-!
# `γ = Φ` in type `C₂`

The theorem of `MathlibExt/QuantumCoordinate/GammaPhi.lean` for the two reduced words `1 2 1 2` and `2 1 2 1` of the longest element of type `C₂`, with
explicit labels.

* `existsUnique_phi`: the intertwiner, the solution of the 3D reflection equation of Kuniba and Okado, exists and is unique;
* `gamma_eq_phi`: its matrix is the transition matrix of the two PBW bases.

-- Ref: [kuniba-okado-yamada2013] Thm 5, §4.3; [kuniba-okado2012]
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate.C2

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset
open QuantumWeight.PBWCrystal.Lusztig (Laced Lab PP)
open QuantumWeight.PBWCrystal.Weyl (PosDef Long Red)
open QuantumWeight.PBWCrystal.B2 (cartan)

theorem laced : Laced cartan where
  entry := by decide
  tree := by intro i j k h1 h2 h3; omega
  short := by decide

theorem posDef : PosDef cartan := by
  intro v hv
  have h : v 0 ≠ 0 ∨ v 1 ≠ 0 := by
    by_contra hc; push_neg at hc
    exact hv (funext fun i => by fin_cases i; exacts [hc.1, hc.2])
  have e : Weyl.form cartan v v = 2 * (v 0 - v 1) ^ 2 + 2 * (v 0) ^ 2 := by
    simp [Weyl.form_apply, Weyl.op_apply, cartan, Fin.sum_univ_two]; ring
  rw [e]
  by_contra hc
  have h1 : (v 0) ^ 2 = 0 := by nlinarith [sq_nonneg (v 0 - v 1), sq_nonneg (v 0)]
  have h2 : (v 0 - v 1) ^ 2 = 0 := by nlinarith [sq_nonneg (v 0 - v 1), sq_nonneg (v 0)]
  have h3 : v 0 = 0 := pow_eq_zero_iff two_ne_zero |>.1 h1
  have h4 : v 0 - v 1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 h2
  omega

theorem s0 (x y : ℤ) : Weyl.s cartan 0 ![x, y] = ![y - x, y] := by
  funext i; fin_cases i <;> simp [Weyl.s_apply, Weyl.op_apply, cartan, Fin.sum_univ_two, Weyl.e]; ring
theorem s1 (x y : ℤ) : Weyl.s cartan 1 ![x, y] = ![x, 2 * x - y] := by
  funext i; fin_cases i <;> simp [Weyl.s_apply, Weyl.op_apply, cartan, Fin.sum_univ_two, Weyl.e]; ring
theorem e0 : (Weyl.e 0 : Fin 2 → ℤ) = ![1, 0] := by funext i; fin_cases i <;> simp [Weyl.e]
theorem e1 : (Weyl.e 1 : Fin 2 → ℤ) = ![0, 1] := by funext i; fin_cases i <;> simp [Weyl.e]

/-- The word `1 2 1 2` of the longest element of type `C₂`, with `1` the short root. -/
abbrev w1 : List (Fin 2) := [1, 0, 1, 0]
/-- The word `2 1 2 1`. -/
abbrev w2 : List (Fin 2) := [0, 1, 0, 1]

theorem long1 : Long cartan w1 := by
  refine ⟨?_, fun j => ?_⟩
  · rw [w1, show [1, 0, 1, 0] = ((([] ++ [1]) ++ [0]) ++ [1]) ++ [(0 : Fin 2)] from rfl, posDef.red_snoc, posDef.red_snoc, posDef.red_snoc, posDef.red_snoc]
    refine ⟨⟨⟨⟨Weyl.red_nil, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;>
      simp [Weyl.act, e0, e1, s0, s1, Pi.le_def, Fin.forall_fin_two]
  · fin_cases j <;> simp [Weyl.act, e0, e1, s0, s1, Pi.le_def, Fin.forall_fin_two]

theorem long2 : Long cartan w2 := by
  refine ⟨?_, fun j => ?_⟩
  · rw [w2, show [0, 1, 0, 1] = ((([] ++ [0]) ++ [1]) ++ [0]) ++ [(1 : Fin 2)] from rfl, posDef.red_snoc, posDef.red_snoc, posDef.red_snoc, posDef.red_snoc]
    refine ⟨⟨⟨⟨Weyl.red_nil, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;>
      simp [Weyl.act, e0, e1, s0, s1, Pi.le_def, Fin.forall_fin_two]
  · fin_cases j <;> simp [Weyl.act, e0, e1, s0, s1, Pi.le_def, Fin.forall_fin_two]

variable {K : Type*} [CommRing K] {q : Kˣ} (G : Gen q)

/-- Labels of the word `1 2 1 2`. -/
def l1 (a b c d : ℕ) : Lab w1 := ⟨[(1, a), (0, b), (1, c), (0, d)], rfl⟩
/-- Labels of the word `2 1 2 1`. -/
def l2 (a b c d : ℕ) : Lab w2 := ⟨[(0, a), (1, b), (0, c), (1, d)], rfl⟩

/-- **`γ = Φ` in type `C₂`.** Let `Φ` be the intertwiner from the Fock space of `1 2 1 2` to that of `2 1 2 1`, normalised by `Φ|0⟩ = |0⟩`. Then
`F_2^{abcd} = ∑_{ijkl} ⟨abcd| Φ |ijkl⟩ F_1^{ijkl}`: the coefficients of the PBW basis of `2 1 2 1` in the PBW basis of `1 2 1 2` are the matrix
elements of `Φ`. -/
theorem gamma_eq_phi {Φ : (Lab w1 →₀ K) →ₗ[K] (Lab w2 →₀ K)} (h : IsPhi G cartan w1 w2 Φ) (a b c d i j k l : ℕ) :
    (ppBasis laced G posDef long1).repr (PP laced G.good [(0, a), (1, b), (0, c), (1, d)]) (l1 i j k l) = Φ (ket (l1 i j k l)) (l2 a b c d) :=
  QuantumCoordinate.gamma_eq_phi laced G posDef long1 long2 h (l1 i j k l) (l2 a b c d)

/-- There is exactly one such `Φ`. -/
theorem existsUnique_phi : ∃! Φ : (Lab w1 →₀ K) →ₗ[K] (Lab w2 →₀ K), IsPhi G cartan w1 w2 Φ :=
  QuantumCoordinate.existsUnique_phi laced G posDef long1 long2

end MathlibExt.QuantumCoordinate.C2
