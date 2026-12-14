import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.MvPolynomial.CommRing

namespace QOU.QJacobiator

variable {K F M : Type*} [CommRing K] [CommRing F] [Algebra K F]
  [LieRing M] [LieAlgebra K M] [Module F M] [IsScalarTower K F M]

/-- The q-deformed bracket `[V,W]_q = p[V,W] + (1-p)(Θ(V) L_ξ W - Θ(W) L_ξ V)`,
`p = q⁻¹`, for a contact form `Θ` and the Reeb Lie derivative `L_ξ`. -/
def qbr (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (V W : M) : M :=
  p • ⁅V, W⁆ + (1 - p) • (Θ V • L W - Θ W • L V)

/-- The q-Jacobiator, cyclic sum of `[[V,W]_q, U]_q`. -/
def jac (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (U V W : M) : M :=
  qbr Θ L p (qbr Θ L p V W) U + qbr Θ L p (qbr Θ L p W U) V + qbr Θ L p (qbr Θ L p U V) W

theorem qbr_antisymm (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (V W : M) :
    qbr Θ L p W V = -qbr Θ L p V W := by
  simp only [qbr, ← lie_skew V W, smul_neg]
  module

/-- **q-Jacobiator formula.** For horizontal `U, V, W` (`Θ = 0` on them), with Levi
form `dΘ(V,W) = -Θ([V,W])`, `Jac_q(U,V,W) = -p(1-p) Σ_cyc dΘ(V,W) L_ξ U`. -/
theorem q_jacobiator (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (levi : M → M → F) (U V W : M)
    (hU : Θ U = 0) (hV : Θ V = 0) (hW : Θ W = 0)
    (lVW : Θ ⁅V, W⁆ = -levi V W) (lWU : Θ ⁅W, U⁆ = -levi W U) (lUV : Θ ⁅U, V⁆ = -levi U V) :
    jac Θ L p U V W
      = -(p * (1 - p)) • (levi V W • L U + levi W U • L V + levi U V • L W) := by
  have hJ : ⁅⁅V, W⁆, U⁆ + ⁅⁅W, U⁆, V⁆ + ⁅⁅U, V⁆, W⁆ = 0 := by
    rw [← lie_skew ⁅V, W⁆ U, ← lie_skew ⁅W, U⁆ V, ← lie_skew ⁅U, V⁆ W]
    have := lie_jacobi U V W
    rw [← neg_add, ← neg_add, this, neg_zero]
  have e : ∀ (a b c : M), Θ a = 0 → Θ b = 0 → Θ c = 0 → Θ ⁅a, b⁆ = -levi a b →
      qbr Θ L p (qbr Θ L p a b) c = (p * p) • ⁅⁅a, b⁆, c⁆ - (p * (1 - p)) • (levi a b • L c) := by
    intro a b c ha hb hc hl
    simp only [qbr, ha, hb, hc, zero_smul, sub_zero, smul_zero, add_zero, smul_lie, map_smul, hl,
      zero_smul, sub_zero, smul_smul]
    simp only [neg_smul, smul_neg, smul_assoc, smul_smul]
    rw [mul_comm (1 - p) p]
    exact (sub_eq_add_neg _ _).symm
  simp only [jac]
  rw [e V W U hV hW hU lVW, e W U V hW hU hV lWU, e U V W hU hV hW lUV]
  have : (p * p) • ⁅⁅V, W⁆, U⁆ + (p * p) • ⁅⁅W, U⁆, V⁆ + (p * p) • ⁅⁅U, V⁆, W⁆ = 0 := by
    rw [← smul_add, ← smul_add, hJ, smul_zero]
  calc _ = ((p * p) • ⁅⁅V, W⁆, U⁆ + (p * p) • ⁅⁅W, U⁆, V⁆ + (p * p) • ⁅⁅U, V⁆, W⁆)
        - (p * (1 - p)) • (levi V W • L U + levi W U • L V + levi U V • L W) := by module
    _ = _ := by rw [this, zero_sub, neg_smul]

theorem qbr_neg_left (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (X Y : M) :
    qbr Θ L p (-X) Y = -qbr Θ L p X Y := by
  simp only [qbr, neg_lie, map_neg, neg_smul, smul_neg]
  module

/-- For an antisymmetric bracket, the Leibniz identity forces the Jacobiator to vanish. -/
theorem jac_zero_of_leibniz (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (U V W : M)
    (hLeib : ∀ a b c, qbr Θ L p a (qbr Θ L p b c)
      = qbr Θ L p (qbr Θ L p a b) c + qbr Θ L p b (qbr Θ L p a c)) :
    jac Θ L p U V W = 0 := by
  have h := hLeib U V W
  rw [qbr_antisymm Θ L p (qbr Θ L p V W) U, qbr_antisymm Θ L p (qbr Θ L p U W) V,
    qbr_antisymm Θ L p W U, qbr_neg_left] at h
  simp only [jac]
  rw [neg_neg] at h
  rw [← neg_eq_zero, neg_add, neg_add, h]
  abel

/-- **Not a Leibniz algebra.** A nonzero q-Jacobiator rules out the Leibniz identity. -/
theorem not_leibniz (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (U V W : M)
    (hne : jac Θ L p U V W ≠ 0) :
    ¬ ∀ a b c, qbr Θ L p a (qbr Θ L p b c)
      = qbr Θ L p (qbr Θ L p a b) c + qbr Θ L p b (qbr Θ L p a c) :=
  fun h => hne (jac_zero_of_leibniz Θ L p U V W h)

/-! ## The Darboux model: the Jacobiator is non-zero

Polynomial vector fields on a Darboux chart with coordinates `x, y, z` are the `K`-derivations of
`K[x, y, z]`. The contact form is `Θ = dz − y dx`, so `Θ(D) = D z − y · D x`, the Reeb field is
`ξ = ∂_z`, and `L_ξ D = [∂_z, D]`. The fields `V = ∂_x + y ∂_z` and `W = ∂_y` are horizontal with
`dΘ(V, W) = 1`, and `U = z V` is horizontal with `L_ξ U = V`. -/

section Darboux

open MvPolynomial

variable {K : Type*} [CommRing K]

/-- Polynomial vector fields on the Darboux chart: derivations of `K[x, y, z]`. -/
abbrev DarbouxField (K : Type*) [CommRing K] :=
  Derivation K (MvPolynomial (Fin 3) K) (MvPolynomial (Fin 3) K)

/-- The coordinate functions `x = coord 0`, `y = coord 1`, `z = coord 2`. -/
noncomputable def coord (K : Type*) [CommRing K] (i : Fin 3) : MvPolynomial (Fin 3) K := X i

/-- The coordinate vector fields `∂_x, ∂_y, ∂_z`. -/
noncomputable def coordField (K : Type*) [CommRing K] (i : Fin 3) : DarbouxField K := pderiv i

/-- The Darboux contact form `Θ = dz − y dx`. -/
noncomputable def darbouxTheta : DarbouxField K →ₗ[K] MvPolynomial (Fin 3) K where
  toFun D := D (coord K 2) - coord K 1 * D (coord K 0)
  map_add' D E := by simp only [Derivation.add_apply]; ring
  map_smul' c D := by
    simp only [Derivation.smul_apply, RingHom.id_apply, Algebra.smul_def]; ring

/-- The Lie derivative along the Reeb field `ξ = ∂_z`. -/
noncomputable def darbouxReeb : DarbouxField K →ₗ[K] DarbouxField K where
  toFun D := ⁅coordField K 2, D⁆
  map_add' D E := by
    refine Derivation.ext fun a => ?_
    simp only [Derivation.commutator_apply, Derivation.add_apply, map_add]; abel
  map_smul' c D := by
    refine Derivation.ext fun a => ?_
    simp only [Derivation.commutator_apply, Derivation.smul_apply, RingHom.id_apply,
      Derivation.map_smul, smul_sub]

/-- `V = ∂_x + y ∂_z`. -/
noncomputable def darbouxV : DarbouxField K := coordField K 0 + coord K 1 • coordField K 2
/-- `W = ∂_y`. -/
noncomputable def darbouxW : DarbouxField K := coordField K 1
/-- `U = z V`. -/
noncomputable def darbouxU : DarbouxField K := coord K 2 • darbouxV

@[simp] theorem coordField_coord (i j : Fin 3) :
    coordField K i (coord K j) = if j = i then 1 else 0 := by
  simp [coordField, coord, pderiv_X, Pi.single_apply]

@[simp] theorem darbouxV_apply (a : MvPolynomial (Fin 3) K) :
    (darbouxV : DarbouxField K) a = coordField K 0 a + coord K 1 * coordField K 2 a := by
  simp [darbouxV]

@[simp] theorem darbouxW_apply (a : MvPolynomial (Fin 3) K) :
    (darbouxW : DarbouxField K) a = coordField K 1 a := rfl

@[simp] theorem darbouxU_apply (a : MvPolynomial (Fin 3) K) :
    (darbouxU : DarbouxField K) a =
      coord K 2 * (coordField K 0 a + coord K 1 * coordField K 2 a) := by
  simp [darbouxU]

/-- In the Darboux model, `Jac_q(U, V, W)` evaluated on the coordinate `x` is `−p(1 − p)`. -/
theorem darboux_jac_apply_x (p : K) :
    (jac darbouxTheta darbouxReeb p darbouxU darbouxV darbouxW) (coord K 0)
      = algebraMap K (MvPolynomial (Fin 3) K) (-(p * (1 - p))) := by
  have hU : darbouxTheta (darbouxU : DarbouxField K) = 0 := by simp [darbouxTheta]; ring
  have hV : darbouxTheta (darbouxV : DarbouxField K) = 0 := by simp [darbouxTheta]
  have hW : darbouxTheta (darbouxW : DarbouxField K) = 0 := by simp [darbouxTheta]
  rw [q_jacobiator darbouxTheta darbouxReeb p (fun a b => -darbouxTheta ⁅a, b⁆)
    darbouxU darbouxV darbouxW hU hV hW (neg_neg _).symm (neg_neg _).symm (neg_neg _).symm]
  have hlevi : darbouxTheta ⁅(darbouxV : DarbouxField K), (darbouxW : DarbouxField K)⁆ = -1 := by
    change darbouxTheta (⁅darbouxV, darbouxW⁆ : DarbouxField K) = -1
    simp [darbouxTheta, Derivation.commutator_apply]
  have hLU : (darbouxReeb (darbouxU : DarbouxField K)) (coord K 0) = 1 := by
    simp [darbouxReeb, Derivation.commutator_apply]
  have hLV : (darbouxReeb (darbouxV : DarbouxField K)) (coord K 0) = 0 := by
    simp [darbouxReeb, Derivation.commutator_apply]
  have hLW : (darbouxReeb (darbouxW : DarbouxField K)) (coord K 0) = 0 := by
    simp [darbouxReeb, Derivation.commutator_apply]
  simp only [Derivation.smul_apply, Derivation.add_apply, hLU, hLV, hLW, hlevi, smul_eq_mul,
    mul_zero, add_zero, neg_neg, mul_one, Algebra.smul_def]

/-- **The Jacobiator is non-zero in the Darboux model** whenever `p = q⁻¹` satisfies `p ≠ 0` and
`p ≠ 1` over an integral domain. -/
theorem darboux_jac_ne_zero [IsDomain K] (p : K) (hp0 : p ≠ 0) (hp1 : p ≠ 1) :
    jac darbouxTheta darbouxReeb p darbouxU darbouxV darbouxW ≠ 0 := by
  intro h
  have hx := darboux_jac_apply_x (K := K) p
  rw [h, Derivation.zero_apply] at hx
  have hinj : Function.Injective (algebraMap K (MvPolynomial (Fin 3) K)) := C_injective _ _
  have h0 : -(p * (1 - p)) = 0 := hinj (by rw [← hx, map_zero])
  have : p * (1 - p) = 0 := neg_eq_zero.mp h0
  rcases mul_eq_zero.mp this with h' | h'
  · exact hp0 h'
  · exact hp1 (sub_eq_zero.mp h').symm

end Darboux

/-- **Bundled statement of `prop:q-jacobiator`.** Over any commutative ring: the `q`-bracket is
antisymmetric, the Jacobiator of horizontal fields is `−p(1 − p) Σ_cyc dΘ(V, W) L_ξ U` with
`p = q⁻¹`, and the Leibniz identity forces the Jacobiator to vanish. In the Darboux model over an
integral domain, with `p ≠ 0, 1`, the Jacobiator of the horizontal fields `U = zV`, `V = ∂_x + y∂_z`,
`W = ∂_y` is non-zero, so the bracket satisfies neither the Jacobi nor the Leibniz identity. -/
theorem q_jacobiator_statement {K' : Type*} [CommRing K'] [IsDomain K'] (p' : K')
    (hp0 : p' ≠ 0) (hp1 : p' ≠ 1) :
    (∀ (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (V W : M), qbr Θ L p W V = -qbr Θ L p V W) ∧
    (∀ (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (levi : M → M → F) (U V W : M),
      Θ U = 0 → Θ V = 0 → Θ W = 0 →
      Θ ⁅V, W⁆ = -levi V W → Θ ⁅W, U⁆ = -levi W U → Θ ⁅U, V⁆ = -levi U V →
      jac Θ L p U V W
        = -(p * (1 - p)) • (levi V W • L U + levi W U • L V + levi U V • L W)) ∧
    (∀ (Θ : M →ₗ[K] F) (L : M →ₗ[K] M) (p : K) (U V W : M),
      (∀ a b c, qbr Θ L p a (qbr Θ L p b c)
        = qbr Θ L p (qbr Θ L p a b) c + qbr Θ L p b (qbr Θ L p a c)) →
      jac Θ L p U V W = 0) ∧
    (jac darbouxTheta darbouxReeb p' darbouxU darbouxV darbouxW ≠ 0 ∧
      ¬ ∀ a b c : DarbouxField K',
        qbr darbouxTheta darbouxReeb p' a (qbr darbouxTheta darbouxReeb p' b c)
          = qbr darbouxTheta darbouxReeb p' (qbr darbouxTheta darbouxReeb p' a b) c
            + qbr darbouxTheta darbouxReeb p' b (qbr darbouxTheta darbouxReeb p' a c)) :=
  ⟨qbr_antisymm,
    fun Θ L p levi U V W hU hV hW h1 h2 h3 => q_jacobiator Θ L p levi U V W hU hV hW h1 h2 h3,
    jac_zero_of_leibniz, darboux_jac_ne_zero p' hp0 hp1,
    not_leibniz _ _ p' _ _ _ (darboux_jac_ne_zero p' hp0 hp1)⟩

end QOU.QJacobiator
