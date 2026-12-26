import QOU.BraidsAndKnots.SeminormalGeneral
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra

/-!
# Hoefsmit's seminormal form is a representation of `H_n(q)`, ring-first

`prop:hoefsmit-seminormal-form` (i), cited to Hoefsmit 1974 and Ram 1997, says that Hoefsmit's
formulas

  `σ_i v_T = a(ρ_T) v_T + c(ρ_T) v_{s_i T}`  (`v_{s_i T} := 0` if `s_i T` is not standard)

define a representation of `H_n(q)` on the free module with basis the standard tableaux of a
shape `μ`. `SeminormalGeneral` proves the three defining relations for the operators
(`gen_sq`, `gen_braid`, `gen_comm`). This file packages them through the universal property of
the presentation `QOU.SchurWeyl.Hecke R q qi m` (generators `σ₀, …, σ_{m-1}`, so `n = m + 1`
entries): `seminormalRep D μ m` is an `R`-algebra map

  `H_{m+1}(q) →ₐ[R] Module.End R (SYT μ (m+1) → R)`,  `σ_i ↦ gen μ D i (i+1)`

(`seminormalRep_σ`), for any seminormal data `D` over any commutative ring. With Hoefsmit's
scalars (`hoefsmitData`: `q` a unit, every `q^{2x} − 1`, `x ≠ 0`, invertible) this is the
seminormal representation of the block (`hoefsmitRep`, `hoefsmitRep_σ_vec`).

The `ρ_λ` are together an isomorphism onto `∏_λ End(V_λ)` as soon as `q^{2x} − 1` is invertible for
`1 ≤ x ≤ m + 1`: `BraidKnotOctonion/HeckeSemisimpleCriterion.lean` (`heckeSplitting`).

Base ring: generic `[CommRing R]` (§7c). No `ℝ`, no division, no `Matrix`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SeminormalGeneral

open QOU.SchurWeyl

section Bounded

variable {R : Type*} [CommRing R] (D : SeminormalScalars R) (μ : YoungDiagram) (m : ℕ)

/-- Hoefsmit's operator for the pair `i, i + 1` as an `R`-linear endomorphism. -/
def genLin (i : Fin m) : Module.End R (SYT μ (m + 1) → R) where
  toFun := gen μ D i.castSucc i.succ
  map_add' := gen_add D i.castSucc i.succ
  map_smul' r f := gen_smul D i.castSucc i.succ r f

@[simp] theorem genLin_apply (i : Fin m) (f : SYT μ (m + 1) → R) :
    genLin D μ m i f = gen μ D i.castSucc i.succ f := rfl

variable {D} {N : ℕ} (L : D.Bounded N) (hm : m ≤ N)
include L hm

theorem genLin_quadratic (i : Fin m) :
    genLin D μ m i * genLin D μ m i
      = (D.q - D.qi) • genLin D μ m i + (D.q * D.qi) • (1 : Module.End R (SYT μ (m + 1) → R)) := by
  rw [L.q_mul_qi, one_smul]
  refine LinearMap.ext fun f => ?_
  simp only [Module.End.mul_apply, genLin_apply, LinearMap.add_apply, LinearMap.smul_apply,
    Module.End.one_apply]
  exact gen_sq_of_bounded D L (by omega) (by simp) f

theorem genLin_braid (i : Fin m) (hi : (i : ℕ) + 1 < m) :
    genLin D μ m i * genLin D μ m ⟨(i : ℕ) + 1, hi⟩ * genLin D μ m i
      = genLin D μ m ⟨(i : ℕ) + 1, hi⟩ * genLin D μ m i * genLin D μ m ⟨(i : ℕ) + 1, hi⟩ := by
  refine LinearMap.ext fun f => ?_
  simp only [Module.End.mul_apply, genLin_apply]
  have hj : (Fin.castSucc (⟨(i : ℕ) + 1, hi⟩ : Fin m)) = i.succ := by ext; simp
  rw [hj]
  exact gen_braid_of_bounded D L (by omega) (by simp) (by simp) f

omit hm in
theorem genLin_comm (i j : Fin m) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    genLin D μ m i * genLin D μ m j = genLin D μ m j * genLin D μ m i := by
  refine LinearMap.ext fun f => ?_
  simp only [Module.End.mul_apply, genLin_apply]
  exact gen_comm_of_bounded D L (by simp) (by simp) (Or.inr (by simpa using h)) f

/-- **The seminormal form is a representation of `H_{m+1}(q)`** as soon as the scalar identities hold
at arguments of absolute value at most `N`, `m ≤ N`. -/
noncomputable def seminormalRepOfBounded :
    Hecke R D.q D.qi m →ₐ[R] Module.End R (SYT μ (m + 1) → R) :=
  Hecke.lift R D.q D.qi m (genLin D μ m) (genLin_quadratic μ m L hm) (genLin_braid μ m L hm)
    (genLin_comm μ m L)

@[simp] theorem seminormalRepOfBounded_σ (i : Fin m) :
    seminormalRepOfBounded μ m L hm (Hecke.σ R D.q D.qi m i) = genLin D μ m i :=
  Hecke.lift_σ R D.q D.qi m _ (genLin_quadratic μ m L hm) (genLin_braid μ m L hm)
    (genLin_comm μ m L) i

end Bounded

variable {R : Type*} [CommRing R] (D : SeminormalData R) (μ : YoungDiagram) (m : ℕ)

/-- **Hoefsmit's seminormal form is a representation of `H_{m+1}(q)`**: the algebra map
`H_{m+1}(q) →ₐ[R] End_R(SYT μ (m+1) → R)` sending `σ_i` to Hoefsmit's operator for `i, i + 1`. -/
noncomputable def seminormalRep :
    Hecke R D.q D.qi m →ₐ[R] Module.End R (SYT μ (m + 1) → R) :=
  seminormalRepOfBounded μ m (D.bounded m) le_rfl

@[simp] theorem seminormalRep_σ (i : Fin m) :
    seminormalRep D μ m (Hecke.σ R D.q D.qi m i) = genLin D μ m i :=
  seminormalRepOfBounded_σ μ m (D.bounded m) le_rfl i

section Hoefsmit

variable (q : Rˣ) {d : ℤ → R} (hd : ∀ x : ℤ, x ≠ 0 → (qpow2 q x - 1) * d x = 1)

/-- **`prop:hoefsmit-seminormal-form` (i), the representation.**  With `q` a unit and every
`q^{2x} − 1` (`x ≠ 0`) invertible, Hoefsmit's scalars `a_ρ = (q − q⁻¹)/(1 − q^{−2ρ})`,
`c_ρ = q⁻¹ + a_ρ` define an algebra map `H_{m+1}(q) →ₐ[R] End_R(SYT μ (m+1) → R)`. -/
noncomputable def hoefsmitRep :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₐ[R] Module.End R (SYT μ (m + 1) → R) :=
  seminormalRep (hoefsmitData q hd) μ m

/-- Hoefsmit's formula on basis vectors: `σ_i v_T = a(ρ_T) v_T + c(ρ_T) v_{s_i T}`, the second
term present exactly when `s_i T` is standard. -/
theorem hoefsmitRep_σ_vec (i : Fin m) (T : SYT μ (m + 1)) :
    hoefsmitRep μ m q hd (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i) (vec R T)
      = aR q d (rho T.1 i.castSucc i.succ) • vec R T +
        (if h : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
          cR q d (rho T.1 i.castSucc i.succ) • vec R (⟨_, h⟩ : SYT μ (m + 1)) else 0) := by
  have := gen_vec (hoefsmitData q hd).toSeminormalScalars (μ := μ) (i := i.castSucc) (j := i.succ) (by simp) T
  exact (congrArg (fun φ => φ (vec R T)) (seminormalRep_σ (hoefsmitData q hd) μ m i)).trans this

/-- **`prop:hoefsmit-seminormal-form` (i), as cited (the representation half).**  For every shape
`μ` and every `m`, Hoefsmit's formulas on the standard tableaux of shape `μ` with `m + 1` entries
are the action of an `R`-algebra map `H_{m+1}(q) → End_R(SYT μ (m+1) → R)`. -/
theorem hoefsmit_seminormal_form_rep (hd : ∀ x : ℤ, x ≠ 0 → (qpow2 q x - 1) * d x = 1) :
    ∃ φ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₐ[R] Module.End R (SYT μ (m + 1) → R),
      ∀ (i : Fin m) (T : SYT μ (m + 1)),
        φ (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i) (vec R T)
          = aR q d (rho T.1 i.castSucc i.succ) • vec R T +
            (if h : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
              cR q d (rho T.1 i.castSucc i.succ) • vec R (⟨_, h⟩ : SYT μ (m + 1)) else 0) :=
  ⟨hoefsmitRep μ m q hd, hoefsmitRep_σ_vec μ m q hd⟩

end Hoefsmit

end QOU.BraidKnot.SeminormalGeneral
