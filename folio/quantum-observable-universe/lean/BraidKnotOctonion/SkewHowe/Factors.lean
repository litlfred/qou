import BraidKnotOctonion.SkewHowe.MutualCommutants
import BraidKnotOctonion.HeckeTensorFrobenius
import BraidKnotOctonion.GhostWeightModule

/-!
# The factors of the decomposition

For a standard tableau `T` of shape `λ ⊢ m + 1`, the part `tabPart ρ T` of `(R^d)^{⊗(m+1)}` is the
range of the idempotent of `T`.

* `trace_cartan_tabIdem`: the diagonal operator of `x_1, …, x_d` has the trace `s_λ(x_1, …, x_d)` on
  it, over every commutative ring in which `q` and every `1 - q^k`, `k ≠ 0`, are units;
* over a field, for `q` not a root of unity, it is `0` exactly when `λ` has more than `d` rows
  (`tabPart_eq_bot_iff`), and `U_q(gl_d)` carries every nonzero vector to every other
  (`exists_move`).

So it is the simple module of `U_q(gl_d)` with the character `s_λ`, or `0`.

**Base ring (§7c).** Simplicity is a statement over a field.

-- Ref: [cautis-kamnitzer-morrison2014] Theorem 4.2.2 (3).
-/

namespace QOU.SkewHowe

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing MathlibExt.QuantumExterior
open GenericParameter QOU.SchurWeyl.HeckeFrobenius QOU.Braiding.JimboCoproduct
open QOU.SchurWeyl.SeminormalRep QOU.Mathlib.RSSYTSchur Module.SplitIsotypic
open scoped TensorProduct

section Character

variable {R : Type*} [CommRing R] {q qi : R} {d m : ℕ}

theorem rhoGL_eq_jimboEnd (hqi : q * qi = 1) (h : Hecke R q qi m) :
    rhoGL (d := d) q qi hqi m h = jimboEnd hqi h := by
  suffices H : rhoGL (d := d) q qi hqi m = jimboEnd hqi from AlgHom.congr_fun H h
  apply Hecke.hom_ext
  intro i
  rw [rhoGL_σ, jimboEnd_σ]
  refine LinearMap.ext fun w => funext fun c => ?_
  rw [QOU.SchurWeyl.SiteRMatrix.braidEnd_apply]
  change _ = HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower.jimboDiag q qi (c i.castSucc) (c i.succ) * w c + _
  simp only [HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower.jimboDiag, swapAt]

theorem cartanEnd_eq_diagOp (x : Fin d → R) :
    cartanEnd (n := m + 1) x = (diagOpₗ x : Module.End R (Vec R m d)) :=
  LinearMap.ext fun w => funext fun c => cartanEnd_apply x w c

/-- The character of a shape at the idempotent of a tableau. -/
theorem character_tabIdem (hqi : q * qi = 1) (hq : GenericUnits q) {lam : Nat.Partition (m + 1)}
    (T : Tab lam) (mu : Nat.Partition (m + 1)) :
    character qi hqi hq m (partitionShape_card_succ mu) (tabIdem q qi m T)
      = if mu = lam then 1 else 0 := by
  nontriviality R
  have h := congrFun (heckeBlocks_tabIdem q qi hqi hq m T) mu
  change LinearMap.trace R _ (heckeBlocks q qi hqi hq m (tabIdem q qi m T) mu) = _
  rw [h]
  split_ifs with e
  · subst e
    rw [Pi.single_eq_same, coordUnit, LinearMap.trace_comp_comm']
    have : LinearMap.proj T ∘ₗ LinearMap.single R (fun _ : Tab mu => R) T = LinearMap.id :=
      LinearMap.proj_comp_single_same R (fun _ : Tab mu => R) T
    rw [this, LinearMap.trace_id, Module.finrank_self, Nat.cast_one]
  · rw [Pi.single_eq_of_ne e, map_zero]

/-- **The character of the part of a tableau is the Schur polynomial of its shape.** -/
theorem trace_cartan_tabIdem (hqi : q * qi = 1) (hq : GenericUnits q)
    {lam : Nat.Partition (m + 1)} (T : Tab lam) (x : Fin d → R) :
    LinearMap.trace R (Tensor R d (m + 1))
        (cartanEnd x * rhoGL q qi hqi m (tabIdem q qi m T)) = bsum (partitionShape lam) d x := by
  rw [rhoGL_eq_jimboEnd, cartanEnd_eq_diagOp]
  refine (HeckeTensorFrobenius.trace_diag_eq hqi hq x _).trans ?_
  simp only [character_tabIdem hqi hq T, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]

end Character

section Field

variable {K : Type*} [Field K] (p : K) (hp : p ≠ 0) (hp2 : NotRootOfUnity p) {d m : ℕ}

/-- The idempotent of a tableau is the diagonal matrix unit of its block. -/
theorem tabIdem_eq_unitA {lam : Nat.Partition (m + 1)} (T : Tab lam) :
    tabIdem p p⁻¹ m T = unitA (AnyChar.heckeWedderburnF p hp hp2 m) lam T T := by
  refine (AnyChar.heckeWedderburnF p hp hp2 m).injective ?_
  rw [W_unitA]
  funext mu
  have h := congrFun (heckeBlocks_tabIdem p p⁻¹ (mul_inv_cancel₀ hp)
    (notRootOfUnity_iff_genericUnits.1 hp2) m T) mu
  have h' : AnyChar.heckeWedderburnF p hp hp2 m (tabIdem p p⁻¹ m T) mu
      = LinearMap.toMatrixAlgEquiv' (heckeBlocks p p⁻¹ (mul_inv_cancel₀ hp)
        (notRootOfUnity_iff_genericUnits.1 hp2) m (tabIdem p p⁻¹ m T) mu) :=
    (LinearMap.toMatrixAlgEquiv'.apply_symm_apply _).symm
  rw [h', h]
  by_cases e : mu = lam
  · subst e
    rw [Pi.single_eq_same, Pi.single_eq_same]
    ext i j
    rw [LinearMap.toMatrixAlgEquiv'_apply, coordUnit, LinearMap.comp_apply, Matrix.single, Matrix.of_apply]
    change (Pi.single T (if T = j then (1 : K) else 0) : Tab mu → K) i = _
    by_cases h1 : i = T
    · subst h1
      rw [Pi.single_eq_same]
      simp only [true_and]
    · rw [Pi.single_eq_of_ne h1, if_neg fun h => h1 h.1.symm]
  · rw [Pi.single_eq_of_ne e, Pi.single_eq_of_ne e, map_zero]

variable (d) in
/-- `E^λ_{bT}`, from the part of `T` to the multiplicity space. -/
noncomputable abbrev unitOp {lam : Nat.Partition (m + 1)} (S T : Tab lam) :
    Module.End K (Tensor K d (m + 1)) :=
  Module.SplitIsotypic.E (AnyChar.heckeWedderburnF p hp hp2 m) (QuantumGL.rho d p hp m) lam S T

theorem unitOp_unitOp {lam : Nat.Partition (m + 1)} (S T U : Tab lam) (v) :
    unitOp p hp hp2 d S T (unitOp p hp hp2 d T U v) = unitOp p hp hp2 d S U v :=
  E_E_same _ _ lam S T U v

theorem mem_tabPart {lam : Nat.Partition (m + 1)} {T : Tab lam} {x : Tensor K d (m + 1)}
    (hx : x ∈ tabPart (QuantumGL.rho d p hp m) T) : unitOp p hp hp2 d T T x = x := by
  obtain ⟨w, rfl⟩ := hx
  rw [tabIdem_eq_unitA p hp hp2]
  exact unitOp_unitOp p hp hp2 T T T w

theorem unitOp_mem {lam : Nat.Partition (m + 1)} (S T : Tab lam) (x : Tensor K d (m + 1)) :
    unitOp p hp hp2 d S T x ∈ tabPart (QuantumGL.rho d p hp m) S :=
  ⟨unitOp p hp hp2 d S T x, by
    rw [tabIdem_eq_unitA p hp hp2]; exact unitOp_unitOp p hp hp2 S S T x⟩

theorem mult_eq (lam : Nat.Partition (m + 1)) : QuantumGL.mult d p hp hp2 m lam
    = tabPart (QuantumGL.rho d p hp m) (QuantumGL.baseTab m lam) := by
  rw [tabPart, tabIdem_eq_unitA p hp hp2]; rfl

include hp2 in
/-- The part of a tableau is `0` exactly when the shape has more than `d` rows. -/
theorem tabPart_eq_bot_iff [NeZero d] {lam : Nat.Partition (m + 1)} (T : Tab lam) :
    tabPart (QuantumGL.rho d p hp m) T = ⊥ ↔ d < (partitionShape lam).colLen 0 := by
  rw [← QuantumGL.mult_eq_bot_iff_notRoot p hp hp2 m lam, mult_eq]
  have key : ∀ S U : Tab lam, tabPart (QuantumGL.rho d p hp m) S = ⊥ →
      tabPart (QuantumGL.rho d p hp m) U = ⊥ := by
    intro S U h
    rw [eq_bot_iff]
    intro x hx
    have h0 : unitOp p hp hp2 d S U x = 0 := by
      have := unitOp_mem p hp hp2 S U x
      rwa [h, Submodule.mem_bot] at this
    rw [Submodule.mem_bot, ← mem_tabPart p hp hp2 hx, ← unitOp_unitOp p hp hp2 U S U, h0, map_zero]
  exact ⟨key _ _, key _ _⟩

include hp2 in
/-- **The part of a tableau is a simple module**: `U_q(gl_d)` carries every nonzero vector to every
other. -/
theorem exists_move [NeZero d] {lam : Nat.Partition (m + 1)} {T : Tab lam} {x y : Tensor K d (m + 1)}
    (hx : x ∈ tabPart (QuantumGL.rho d p hp m) T) (hy : y ∈ tabPart (QuantumGL.rho d p hp m) T)
    (h0 : x ≠ 0) : ∃ u ∈ QuantumGL.uqImage d p m, u x = y := by
  set b := QuantumGL.baseTab m lam
  have hU := QuantumGL.uqImage_eq_centralizer_notRoot (d := d) p hp hp2 m
  have back : ∀ z ∈ tabPart (QuantumGL.rho d p hp m) T,
      unitOp p hp hp2 d T b (unitOp p hp hp2 d b T z) = z := fun z hz => by
    rw [unitOp_unitOp, mem_tabPart p hp hp2 hz]
  have hm : ∀ z, unitOp p hp hp2 d b T z ∈ QuantumGL.mult d p hp hp2 m lam := fun z => by
    rw [mult_eq]; exact unitOp_mem p hp hp2 b T z
  obtain ⟨u, hu, h1, -⟩ := QuantumGL.exists_uqImage_map hp hp2 hU ⟨_, hm x⟩ ⟨_, hm y⟩
    fun h => h0 (by rw [← back x hx, show unitOp p hp hp2 d b T x = 0 from congrArg Subtype.val h,
      map_zero])
  refine ⟨u, hu, ?_⟩
  have hc : ∀ z, u (unitOp p hp hp2 d T b z) = unitOp p hp hp2 d T b (u z) := fun z => by
    have h2 := hu
    rw [hU, Subalgebra.mem_centralizer_iff] at h2
    exact (LinearMap.congr_fun (h2 _ ⟨_, rfl⟩) z).symm
  rw [← back x hx, hc, show u (unitOp p hp hp2 d b T x) = unitOp p hp hp2 d b T y from h1,
    back y hy]

end Field

end QOU.SkewHowe
