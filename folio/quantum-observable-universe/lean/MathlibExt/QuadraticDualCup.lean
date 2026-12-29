/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.RingTheory.PowerSeries.Basic
import MathlibExt.QuantumPlanePBW

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The quadratic dual of a one-relation quadratic algebra

Let `V` be free on a finite type `ι` over a commutative ring `R`, and let `η = Σ E_ij e_i ⊗ e_j`
be a cup (one quadratic relation), so `A = T(V)/(R·η)` (the vacuum algebra `Vac(V)`). Pair
`V* ⊗ V*` with `V ⊗ V` by `⟨φ, η⟩ = Σ φ_ij E_ij` (`pairing`). The quadratic dual is

  `A^! = T(V*) / ((R·η)^⊥)`,  `(R·η)^⊥ = ker ⟨·, η⟩ ⊆ V* ⊗ V*`.

**What is proved, over any commutative ring.**

* `perpEquiv`, `finrank_perp` — if one coefficient `E p₀` is a unit, `(R·η)^⊥` is free of rank
  `|ι|² − 1`: restricting away from `p₀` is a linear isomorphism onto `{p // p ≠ p₀} → R`.
* `Dual E` — the quadratic dual algebra, as a `RingQuot` of the free algebra on `ι`.
* `rep` — a representation of `Dual E` on `R × (ι → R) × R` (`x_i (r, v, s) = (0, r e_i, Σ_j
  E_ij v_j)`), valid for every `E`. It separates `1`, the generators and `ω`.
* Under `DualData E` (a vector `u` with `uᵀE = e_aᵀ` and a unimodular row `b ≠ a` of `E`):
  `x_i x_j = E_ij · ω` with `ω = Σ_i u_i x_i x_a` (`gen_mul_gen`), and every cubic word vanishes
  (`gen_mul_gen_mul_gen`). Hence the graded ranks are `1, |ι|, 1, 0, 0, …` (`dualRank_eq`).
  `DualData` holds whenever `E` is invertible and `|ι| ≥ 2` (`DualData.ofInverse`), and for the
  quantum-plane cup `E₀₁ = 1, E₁₀ = −q` for **every** `q` (`quantumPlaneDualData`).
* `hilbert_identity` — for the quantum plane `A` at `n = 2` and any `q`, with `h_A(t) = Σ (k+1)tᵏ`
  (from the PBW basis) and `h_{A^!}(t) = 1 + 2t + t²`: `h_A(t) · h_{A^!}(−t) = 1` in `ℤ⟦t⟧`.

At `n = 2` the dual is the `q`-exterior algebra `Λ_q` (ranks `1, 2, 1`). Literature: Manin,
*Quantum groups and noncommutative geometry* (1988), §§4–5; Polishchuk–Positselski, *Quadratic
algebras*, AMS ULS 37 (2005), Ch. 1. Mathlib-generic: no `QOU` import. No measured value enters.
-/

namespace QuadraticDualCup

open Finsupp

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-! ## The relation space `(R·η)^⊥` -/

/-- The pairing `⟨φ, η⟩ = Σ φ_ij E_ij` of `V* ⊗ V*` (coefficient arrays) with the cup `η`. -/
def pairing (E : ι → ι → R) : (ι × ι → R) →ₗ[R] R where
  toFun φ := ∑ p, φ p * E p.1 p.2
  map_add' φ ψ := by simp [add_mul, Finset.sum_add_distrib]
  map_smul' r φ := by simp [Finset.mul_sum, mul_assoc]

/-- `(R·η)^⊥`: the relation space of the quadratic dual. -/
def perp (E : ι → ι → R) : Submodule R (ι × ι → R) := LinearMap.ker (pairing E)

omit [DecidableEq ι] in
theorem mem_perp {E : ι → ι → R} {φ : ι × ι → R} : φ ∈ perp E ↔ ∑ p, φ p * E p.1 p.2 = 0 :=
  Iff.rfl

/-- The coordinate at `p₀` of an element of `(R·η)^⊥` is determined by the others. -/
theorem perp_coord {E : ι → ι → R} {p₀ : ι × ι} (hu : IsUnit (E p₀.1 p₀.2))
    {φ : ι × ι → R} (hφ : φ ∈ perp E) :
    φ p₀ = -(hu.unit⁻¹ : Rˣ) * ∑ p : {p // p ≠ p₀}, φ p * E p.1.1 p.1.2 := by
  rw [mem_perp, Fintype.sum_eq_add_sum_subtype_ne _ p₀] at hφ
  have h1 : φ p₀ * E p₀.1 p₀.2 = -∑ p : {p // p ≠ p₀}, φ p * E p.1.1 p.1.2 :=
    eq_neg_of_add_eq_zero_left hφ
  calc φ p₀ = φ p₀ * E p₀.1 p₀.2 * (hu.unit⁻¹ : Rˣ) := by
        rw [mul_assoc]; simp
    _ = _ := by rw [h1]; ring

/-- **`(R·η)^⊥` is free on the coordinates away from a unit coefficient.** -/
noncomputable def perpEquiv (E : ι → ι → R) (p₀ : ι × ι) (hu : IsUnit (E p₀.1 p₀.2)) :
    perp E ≃ₗ[R] ({p // p ≠ p₀} → R) where
  toFun φ p := (φ : ι × ι → R) p
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun g := ⟨fun p => if h : p = p₀ then
      -(hu.unit⁻¹ : Rˣ) * ∑ p' : {p // p ≠ p₀}, g p' * E p'.1.1 p'.1.2 else g ⟨p, h⟩, by
    rw [mem_perp, Fintype.sum_eq_add_sum_subtype_ne _ p₀]
    rw [dif_pos rfl]
    have : ∀ p' : {p // p ≠ p₀}, (if h : (p' : ι × ι) = p₀ then
        -(hu.unit⁻¹ : Rˣ) * ∑ p' : {p // p ≠ p₀}, g p' * E p'.1.1 p'.1.2 else g ⟨p', h⟩) = g p' :=
      fun p' => by rw [dif_neg p'.2]
    simp only [this]
    have hE : (hu.unit⁻¹ : Rˣ) * E p₀.1 p₀.2 = 1 := by simp
    linear_combination (-(∑ p' : {p // p ≠ p₀}, g p' * E p'.1.1 p'.1.2)) * hE⟩
  left_inv φ := by
    ext p
    by_cases h : p = p₀
    · subst h; simp [perp_coord hu φ.2]
    · simp [h]
  right_inv g := by
    funext p
    simp [p.2]

/-- **`(R·η)^⊥` has rank `|ι|² − 1`** as soon as one coefficient of `η` is a unit. -/
theorem finrank_perp [Nontrivial R] (E : ι → ι → R) (p₀ : ι × ι) (hu : IsUnit (E p₀.1 p₀.2)) :
    Module.finrank R (perp E) = Fintype.card ι ^ 2 - 1 := by
  rw [(perpEquiv E p₀ hu).finrank_eq, Module.finrank_fintype_fun_eq_card,
    Fintype.card_subtype_compl, Fintype.card_subtype_eq, Fintype.card_prod, sq]

/-! ## The quadratic dual algebra -/

/-- The free-algebra quadratic element `Σ φ_ij x_i x_j`. -/
noncomputable def quad (φ : ι × ι → R) : FreeAlgebra R ι :=
  ∑ p, φ p • (FreeAlgebra.ι R p.1 * FreeAlgebra.ι R p.2)

/-- The relations of the quadratic dual: `Σ φ_ij x_i x_j = 0` for every `φ ∈ (R·η)^⊥`. -/
inductive Rel (E : ι → ι → R) : FreeAlgebra R ι → FreeAlgebra R ι → Prop
  | perp (φ : ι × ι → R) (hφ : φ ∈ perp E) : Rel E (quad φ) 0

/-- **The quadratic dual** `A^! = T(V*)/((R·η)^⊥)` of `A = T(V)/(R·η)`. -/
abbrev Dual (E : ι → ι → R) : Type _ := RingQuot (Rel E)

/-- The generators `x_i` of the dual. -/
noncomputable def gen (E : ι → ι → R) (i : ι) : Dual E :=
  RingQuot.mkAlgHom R (Rel E) (FreeAlgebra.ι R i)

omit [DecidableEq ι] in
theorem quad_rel (E : ι → ι → R) (φ : ι × ι → R) (hφ : φ ∈ perp E) :
    ∑ p, φ p • (gen E p.1 * gen E p.2) = 0 := by
  have h := RingQuot.mkAlgHom_rel R (Rel.perp φ hφ)
  simpa [quad, gen, map_sum, map_smul, map_mul] using h

/-- `φ ↦ Σ φ_ij x_i x_j`, as a linear map into the dual. -/
noncomputable def quadMap (E : ι → ι → R) : (ι × ι → R) →ₗ[R] Dual E where
  toFun φ := ∑ p, φ p • (gen E p.1 * gen E p.2)
  map_add' φ ψ := by simp [add_smul, Finset.sum_add_distrib]
  map_smul' r φ := by simp [Finset.smul_sum, smul_smul]

omit [DecidableEq ι] in
theorem quadMap_perp (E : ι → ι → R) (φ : ι × ι → R) (hφ : φ ∈ perp E) : quadMap E φ = 0 :=
  quad_rel E φ hφ

theorem quadMap_single (E : ι → ι → R) (i j : ι) :
    quadMap E (Pi.single (i, j) 1) = gen E i * gen E j := by
  simp [quadMap, Pi.single_apply]

/-! ## A representation separating degrees 0, 1, 2 -/

/-- `x_i (r, v, s) = (0, r e_i, Σ_j E_ij v_j)`. -/
noncomputable def opX (E : ι → ι → R) (i : ι) : Module.End R (R × (ι → R) × R) where
  toFun m := (0, m.1 • (Pi.single i (1 : R) : ι → R), ∑ j, E i j * m.2.1 j)
  map_add' m m' := by
    ext <;> simp [add_mul, mul_add, Finset.sum_add_distrib]
  map_smul' r m := by
    ext <;> simp [smul_smul, Finset.mul_sum, mul_left_comm]

theorem opX_apply (E : ι → ι → R) (i : ι) (m : R × (ι → R) × R) :
    opX E i m = (0, m.1 • (Pi.single i (1 : R) : ι → R), ∑ j, E i j * m.2.1 j) := rfl

theorem opX_opX (E : ι → ι → R) (i j : ι) (m : R × (ι → R) × R) :
    opX E i (opX E j m) = (0, 0, E i j * m.1) := by
  simp [opX_apply, Pi.single_apply, mul_comm]

/-- The operators satisfy every relation of the dual. -/
theorem op_rel (E : ι → ι → R) (φ : ι × ι → R) (hφ : φ ∈ perp E) :
    ∑ p, φ p • (opX E p.1 * opX E p.2) = 0 := by
  refine LinearMap.ext fun m => ?_
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, Module.End.mul_apply, opX_opX,
    LinearMap.zero_apply]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [Prod.fst_sum]
  · funext l; simp [Prod.snd_sum, Prod.fst_sum, Finset.sum_apply]
  · simp only [Prod.snd_sum, Prod.smul_snd, smul_eq_mul, Prod.snd_zero]
    have : ∑ p : ι × ι, φ p * (E p.1 p.2 * m.1) = (∑ p, φ p * E p.1 p.2) * m.1 := by
      rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun _ _ => by ring
    rw [this, mem_perp.mp hφ, zero_mul]

/-- The dual acting on `R × (ι → R) × R`. -/
noncomputable def rep (E : ι → ι → R) : Dual E →ₐ[R] Module.End R (R × (ι → R) × R) :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (opX E), by
    rintro _ _ ⟨φ, hφ⟩
    simpa [quad, map_sum, map_smul, map_mul, FreeAlgebra.lift_ι_apply] using op_rel E φ hφ⟩

theorem rep_gen (E : ι → ι → R) (i : ι) : rep E (gen E i) = opX E i := by
  simp [rep, gen, RingQuot.liftAlgHom_mkAlgHom_apply]

/-- Evaluation at the vacuum vector `(1, 0, 0)`. -/
noncomputable def evalVac (E : ι → ι → R) : Dual E →ₗ[R] R × (ι → R) × R :=
  (LinearMap.applyₗ ((1 : R), (0 : ι → R), (0 : R))).comp (rep E).toLinearMap

theorem evalVac_one (E : ι → ι → R) : evalVac E 1 = (1, 0, 0) := by
  simp [evalVac]

theorem evalVac_gen (E : ι → ι → R) (i : ι) : evalVac E (gen E i) = (0, (Pi.single i (1 : R) : ι → R), 0) := by
  simp [evalVac, rep_gen, opX_apply]

theorem evalVac_gen_mul_gen (E : ι → ι → R) (i j : ι) :
    evalVac E (gen E i * gen E j) = (0, 0, E i j) := by
  simp [evalVac, rep_gen, opX_opX]

/-! ## The data that collapses degree 3 -/

/-- `uᵀE = e_aᵀ` and row `b ≠ a` of `E` is unimodular (`Σ_l E_bl c_l = 1`). -/
structure DualData (E : ι → ι → R) where
  a : ι
  b : ι
  hab : a ≠ b
  u : ι → R
  hu : ∀ l, ∑ i, u i * E i l = if l = a then 1 else 0
  c : ι → R
  hc : ∑ l, E b l * c l = 1

/-- **Invertible cups give `DualData` once `|ι| ≥ 2`.** -/
def DualData.ofInverse (E G : ι → ι → R) (hGE : ∀ i k, ∑ j, G i j * E j k = if i = k then 1 else 0)
    (hEG : ∀ i k, ∑ j, E i j * G j k = if i = k then 1 else 0) (a b : ι) (hab : a ≠ b) :
    DualData E where
  a := a
  b := b
  hab := hab
  u := G a
  hu l := by rw [hGE a l]; exact if_congr eq_comm rfl rfl
  c := fun l => G l b
  hc := by simpa using hEG b b

variable {E : ι → ι → R} (D : DualData E)

/-- `z = Σ_i u_i x_i`, so that `z x_j = δ_ja ω`. -/
noncomputable def zz : Dual E := ∑ i, D.u i • gen E i

/-- `ω = z x_a`: the top class of the dual. -/
noncomputable def omega : Dual E := zz D * gen E D.a

/-- `ψ = u ⊗ e_a`, with `⟨ψ, η⟩ = 1`. -/
def psi : ι × ι → R := fun p => D.u p.1 * if p.2 = D.a then 1 else 0

theorem quadMap_psi : quadMap E (psi D) = omega D := by
  simp only [quadMap, LinearMap.coe_mk, AddHom.coe_mk, psi, omega, zz, Finset.sum_mul,
    smul_mul_assoc, Fintype.sum_prod_type, mul_ite, mul_one, mul_zero, ite_smul, zero_smul,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem psi_mem (i j : ι) : Pi.single (i, j) 1 - E i j • psi D ∈ perp E := by
  rw [mem_perp]
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_mul, Finset.sum_sub_distrib,
    Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have : ∑ p : ι × ι, E i j * psi D p * E p.1 p.2 = E i j := by
    simp only [psi, Fintype.sum_prod_type, mul_ite, mul_one, mul_zero, ite_mul, zero_mul,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rw [show ∑ x, E i j * D.u x * E x D.a = E i j * ∑ x, D.u x * E x D.a by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring, D.hu D.a, if_pos rfl,
      mul_one]
  rw [this, sub_self]

/-- **`x_i x_j = E_ij · ω` in the dual.** -/
theorem gen_mul_gen (i j : ι) : gen E i * gen E j = E i j • omega D := by
  have h := quadMap_perp E _ (psi_mem D i j)
  rw [map_sub, map_smul, quadMap_single, quadMap_psi, sub_eq_zero] at h
  exact h

theorem zz_mul_gen (j : ι) : zz D * gen E j = if j = D.a then omega D else 0 := by
  simp only [zz, Finset.sum_mul, smul_mul_assoc, gen_mul_gen D, smul_smul, ← Finset.sum_smul,
    D.hu j]
  split_ifs <;> simp

/-- `ω = x_b y` with `y = Σ_l c_l x_l`. -/
theorem omega_eq : omega D = gen E D.b * ∑ l, D.c l • gen E l := by
  simp only [Finset.mul_sum, mul_smul_comm, gen_mul_gen D, smul_smul, ← Finset.sum_smul]
  rw [show ∑ l, D.c l * E D.b l = 1 by simpa [mul_comm] using D.hc, one_smul]

theorem zz_mul_omega : zz D * omega D = 0 := by
  rw [omega_eq, ← mul_assoc, zz_mul_gen, if_neg D.hab.symm, zero_mul]

/-- `ω x_k = 0`. -/
theorem omega_mul_gen (k : ι) : omega D * gen E k = 0 := by
  rw [omega, mul_assoc, gen_mul_gen D, mul_smul_comm, zz_mul_omega, smul_zero]

/-- `x_i ω = 0`. -/
theorem gen_mul_omega (i : ι) : gen E i * omega D = 0 := by
  rw [omega_eq, ← mul_assoc, gen_mul_gen D, smul_mul_assoc, Finset.mul_sum]
  simp [omega_mul_gen]

include D in
/-- **Every cubic word of the dual vanishes.** -/
theorem gen_mul_gen_mul_gen (i j k : ι) : gen E i * gen E j * gen E k = 0 := by
  rw [gen_mul_gen D, smul_mul_assoc, omega_mul_gen, smul_zero]

theorem evalVac_omega : evalVac E (omega D) = (0, 0, 1) := by
  simp only [omega, zz, Finset.sum_mul, map_sum, smul_mul_assoc, map_smul, evalVac_gen_mul_gen]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [Prod.fst_sum]
  · funext l; simp [Prod.snd_sum, Prod.fst_sum, Finset.sum_apply]
  · simp only [Prod.snd_sum, Prod.smul_snd, smul_eq_mul]
    rw [D.hu D.a, if_pos rfl]

/-! ## The grading and graded ranks -/

variable (E) in
/-- The degree-`k` piece of the dual: spanned by the words of length `k`. -/
noncomputable def deg : ℕ → Submodule R (Dual E)
  | 0 => Submodule.span R {1}
  | k + 1 => ⨆ i, (deg k).map (LinearMap.mulLeft R (gen E i))

omit [DecidableEq ι] in
theorem deg_one : deg E 1 = Submodule.span R (Set.range (gen E)) := by
  simp only [deg, Submodule.map_span, Set.image_singleton, LinearMap.mulLeft_apply, mul_one,
    ← Submodule.span_iUnion]
  congr 1
  ext x; simp [eq_comm]

theorem deg_two : deg E 2 = Submodule.span R {omega D} := by
  apply le_antisymm
  · show (⨆ i, (deg E 1).map (LinearMap.mulLeft R (gen E i))) ≤ _
    refine iSup_le fun i => ?_
    rw [deg_one, Submodule.map_span, Submodule.span_le]
    rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
    simp only [LinearMap.mulLeft_apply, SetLike.mem_coe]
    rw [gen_mul_gen D]
    exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)
  · rw [Submodule.span_le, Set.singleton_subset_iff, SetLike.mem_coe, omega_eq]
    show _ ∈ ⨆ i, (deg E 1).map (LinearMap.mulLeft R (gen E i))
    apply Submodule.mem_iSup_of_mem D.b
    refine ⟨_, ?_, rfl⟩
    rw [deg_one]
    exact Submodule.sum_mem _ fun l _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨l, rfl⟩)

include D in
/-- **Degree 3 and higher vanish.** -/
theorem deg_eq_bot (k : ℕ) (hk : 3 ≤ k) : deg E k = ⊥ := by
  induction k, hk using Nat.le_induction with
  | base =>
    show (⨆ i, (deg E 2).map (LinearMap.mulLeft R (gen E i))) = ⊥
    refine eq_bot_iff.mpr (iSup_le fun i => ?_)
    rw [deg_two D, Submodule.map_span, Submodule.span_le]
    rintro _ ⟨_, rfl, rfl⟩
    simp [gen_mul_omega D]
  | succ k _ ih =>
    show (⨆ i, (deg E k).map (LinearMap.mulLeft R (gen E i))) = ⊥
    simp [ih]

/-- The graded rank of the dual. -/
noncomputable def dualRank (E : ι → ι → R) (k : ℕ) : ℕ := Module.finrank R (deg E k)

theorem finrank_deg_zero [Nontrivial R] : Module.finrank R (deg E 0) = 1 := by
  have hli : LinearIndependent R (fun _ : Unit => (1 : Dual E)) := by
    apply LinearIndependent.of_comp ((LinearMap.fst R R ((ι → R) × R)).comp (evalVac E))
    have : (⇑((LinearMap.fst R R ((ι → R) × R)).comp (evalVac E))) ∘
        (fun _ : Unit => (1 : Dual E)) = fun _ => (1 : R) := by
      funext; simp [evalVac_one]
    rw [this]
    convert (Module.Basis.singleton Unit R).linearIndependent using 1
    funext u; simp
  have h := finrank_span_eq_card hli
  rw [Set.range_const] at h
  simpa [deg] using h

theorem finrank_deg_one [Nontrivial R] : Module.finrank R (deg E 1) = Fintype.card ι := by
  have hli : LinearIndependent R (gen E) := by
    apply LinearIndependent.of_comp ((LinearMap.fst R (ι → R) R).comp
      ((LinearMap.snd R R ((ι → R) × R)).comp (evalVac E)))
    have : (⇑((LinearMap.fst R (ι → R) R).comp ((LinearMap.snd R R ((ι → R) × R)).comp
        (evalVac E)))) ∘ gen E = fun i => Pi.single i (1 : R) := by
      funext i; simp [evalVac_gen]
    rw [this]
    convert (Pi.basisFun R ι).linearIndependent using 1
    funext i
    exact (Pi.basisFun_apply R ι i).symm
  rw [deg_one, finrank_span_eq_card hli]

include D in
theorem finrank_deg_two [Nontrivial R] : Module.finrank R (deg E 2) = 1 := by
  have hli : LinearIndependent R (fun _ : Unit => omega D) := by
    apply LinearIndependent.of_comp ((LinearMap.snd R (ι → R) R).comp
      ((LinearMap.snd R R ((ι → R) × R)).comp (evalVac E)))
    have : (⇑((LinearMap.snd R (ι → R) R).comp ((LinearMap.snd R R ((ι → R) × R)).comp
        (evalVac E)))) ∘ (fun _ : Unit => omega D) = fun _ => (1 : R) := by
      funext; simp [evalVac_omega D]
    rw [this]
    convert (Module.Basis.singleton Unit R).linearIndependent using 1
    funext u; simp
  have h := finrank_span_eq_card hli
  rw [Set.range_const] at h
  rw [deg_two D]
  simpa using h

include D in
/-- **The graded ranks of the quadratic dual are `1, |ι|, 1, 0, 0, …`.** -/
theorem dualRank_eq [Nontrivial R] (k : ℕ) :
    dualRank E k = if k = 0 then 1 else if k = 1 then Fintype.card ι else if k = 2 then 1 else 0 := by
  unfold dualRank
  match k with
  | 0 => simpa using finrank_deg_zero (E := E)
  | 1 => simpa using finrank_deg_one (E := E)
  | 2 => simpa using finrank_deg_two D
  | k + 3 => rw [deg_eq_bot D (k + 3) (by omega)]; simp

/-! ## `n = 2`: the quantum plane and `Λ_q` -/

/-- The quantum-plane cup `E₀₁ = 1`, `E₁₀ = −q` admits `DualData` for **every** `q`:
`a = 1`, `u = e₀` (`uᵀE = e₁ᵀ`), and row `b = 0` is `(0, 1)`. -/
def quantumPlaneDualData (q : R) : DualData (QuantumPlane.cupCoeff q) where
  a := 1
  b := 0
  hab := by decide
  u := ![1, 0]
  hu l := by fin_cases l <;> simp [QuantumPlane.cupCoeff]
  c := ![0, 1]
  hc := by simp [QuantumPlane.cupCoeff]

/-- **At `n = 2` the dual (`Λ_q`) has ranks `1, 2, 1, 0, 0, …`, for every `q`.** -/
theorem quantumPlane_dualRank [Nontrivial R] (q : R) (k : ℕ) :
    dualRank (QuantumPlane.cupCoeff q) k =
      if k = 0 then 1 else if k = 1 then 2 else if k = 2 then 1 else 0 := by
  simpa using dualRank_eq (quantumPlaneDualData q) k

/-- **The relation space of `Λ_q` has rank `3 = 2² − 1`.** -/
theorem quantumPlane_finrank_perp [Nontrivial R] (q : R) :
    Module.finrank R (perp (QuantumPlane.cupCoeff q)) = 3 := by
  rw [finrank_perp _ (0, 1) (by simp [QuantumPlane.cupCoeff])]
  simp

open PowerSeries in
/-- **Hilbert-series identity at `n = 2`, every `q`:** `h_A(t) · h_{A^!}(−t) = 1`, where `A` is
the quantum plane (ranks `k + 1` from the PBW basis) and `A^!` its quadratic dual. -/
theorem hilbert_identity [Nontrivial R] (q : R) :
    PowerSeries.mk (fun k => (QuantumPlane.gradedRank q k : ℤ)) *
      PowerSeries.mk (fun k => (-1) ^ k * (dualRank (QuantumPlane.cupCoeff q) k : ℤ)) = 1 := by
  have hA : PowerSeries.mk (fun k => (QuantumPlane.gradedRank q k : ℤ)) =
      PowerSeries.mk (fun k => (k : ℤ) + 1) := by
    ext k; simp [QuantumPlane.gradedRank_eq]
  have hD : PowerSeries.mk (fun k => (-1) ^ k * (dualRank (QuantumPlane.cupCoeff q) k : ℤ)) =
      1 - 2 * X + X ^ 2 := by
    have h2 : ∀ n, coeff n (2 : PowerSeries ℤ) = if n = 0 then 2 else 0 := fun n => by
      rw [← map_ofNat C 2, coeff_C]
    have h2' : constantCoeff (2 : PowerSeries ℤ) = 2 := map_ofNat _ 2
    ext k
    rw [PowerSeries.coeff_mk, quantumPlane_dualRank q k]
    rcases k with _ | _ | _ | k <;>
      simp [coeff_X_pow, coeff_X, coeff_one, h2, h2']
  rw [hA, hD]
  ext k
  rcases k with _ | _ | k
  · simp [coeff_mul]
  · simp [coeff_mul, Finset.Nat.antidiagonal_succ, coeff_X_pow, coeff_X, coeff_one, map_ofNat]
  · have e : (PowerSeries.mk fun k => (k : ℤ) + 1) * (1 - 2 * X + X ^ 2) =
        PowerSeries.mk (fun k => (k : ℤ) + 1) - C (2 : ℤ) * (PowerSeries.mk (fun k => (k : ℤ) + 1) * X)
          + PowerSeries.mk (fun k => (k : ℤ) + 1) * X ^ 2 := by
      rw [show (C (2 : ℤ) : PowerSeries ℤ) = 2 from map_ofNat C 2]; ring
    rw [e, map_add, map_sub, coeff_C_mul, show k + 1 + 1 = k + 2 from rfl, coeff_mul_X_pow,
      show k + 2 = (k + 1) + 1 from rfl, coeff_succ_mul_X]
    simp [coeff_one]
    ring

end QuadraticDualCup
