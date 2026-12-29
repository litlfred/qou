import CompactQuantumMetrics.OqSU2HaarRootOfUnity
import Mathlib.Algebra.MonoidAlgebra.Basic

/-!
# The Haar integral of `O_q(SU(2))` when the quantum integers are units

`K` is a commutative ring and `q` a unit. If every `[k+1]_{q²} = 1 + q² + ⋯ + q^{2k}` is a unit, the Haar state is a
normalised two-sided integral
(`isIntegral₂_haarState_of_units`). The unit `q` itself may be a root of unity, for example `q = ±1` over a ring that
contains the rationals.

The weights of the torus are read from a grading, not from the values of `q`. For an additive commutative group `G` with
elements `u, v`, the map
`grade` sends `α, β, γ, δ` to `α u, β v, γ (−v), δ (−u)` in the group algebra `A[G]`. The Haar state vanishes on every nonzero weight.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate.OqSU2.HaarQuantumIntegers

open MathlibExt.CosemisimpleIntegral
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.FluidDynamics.HaarFieldInvariance
  QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance HaarRootOfUnity

variable {K : Type*} [CommRing K] (q : Kˣ)

/-! ### The Haar state on the ordered monomials -/

theorem haar_mono (i : MonoIdx) (h : i.1 ≠ 0 ∨ i.2.1 ≠ i.2.2) : haarState (K := K) q (pbwMono q i) = 0 := by
  rw [haarState, zeroWeightFunctional_apply, monoRep_pbwMono]
  obtain ⟨a, b, c⟩ := i
  rw [zeroRead_single, if_neg (by simp only at h; tauto), mul_zero]

/-! ### The grading -/

section Grade

variable {G : Type*} [AddCommGroup G] (u v : G)

theorem gradeQuad : IsOqSU2Quadruple (R := K) q (AddMonoidAlgebra.single u (α (R := K) q)) (AddMonoidAlgebra.single v (β (R := K) q))
    (AddMonoidAlgebra.single (-v) (γ (R := K) q)) (AddMonoidAlgebra.single (-u) (δ (R := K) q)) where
  ab := by rw [AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single, rel_ab, AddMonoidAlgebra.smul_single, add_comm]
  ag := by rw [AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single, rel_ag, AddMonoidAlgebra.smul_single, add_comm]
  bd := by rw [AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single, rel_bd, AddMonoidAlgebra.smul_single, add_comm]
  gd := by rw [AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single, rel_gd, AddMonoidAlgebra.smul_single, add_comm]
  bg := by rw [AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single, rel_bg, add_comm]
  det_left := by
    rw [AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.smul_single, add_neg_cancel,
        add_neg_cancel]
    exact (Finsupp.single_sub _ _ _).symm.trans (congrArg (AddMonoidAlgebra.single (0 : G)) (rel_det_left q))
  det_right := by
    rw [AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.smul_single, neg_add_cancel,
        add_neg_cancel]
    exact (Finsupp.single_sub _ _ _).symm.trans (congrArg (AddMonoidAlgebra.single (0 : G)) (rel_det_right q))

/-- The grading by `G`. -/
noncomputable def grade : OqSU2 K q →ₐ[K] AddMonoidAlgebra (OqSU2 K q) G := liftQuadruple q _ _ _ _ (gradeQuad q u v)

/-- The elements of weight `w`. -/
def Wt (w : G) : Submodule K (OqSU2 K q) where
  carrier := {x | grade q u v x = AddMonoidAlgebra.single w x}
  add_mem' {x y} hx hy := by
    simp only [Set.mem_setOf_eq] at *
    rw [map_add, hx, hy, AddMonoidAlgebra.single_add]
  zero_mem' := by simp
  smul_mem' r x hx := by
    simp only [Set.mem_setOf_eq] at *
    rw [map_smul, hx, AddMonoidAlgebra.smul_single]

theorem wt_gens : α (R := K) q ∈ Wt q u v u ∧ β (R := K) q ∈ Wt q u v v ∧ γ (R := K) q ∈ Wt q u v (-v) ∧ δ (R := K) q ∈ Wt q u v (-u) :=
  ⟨liftQuadruple_alpha .., liftQuadruple_beta .., liftQuadruple_gamma .., liftQuadruple_delta ..⟩

theorem wt_one : (1 : OqSU2 K q) ∈ Wt q u v 0 := map_one (grade q u v)

variable {q u v}

theorem wt_mul {w w' : G} {x y : OqSU2 K q} (hx : x ∈ Wt q u v w) (hy : y ∈ Wt q u v w') : x * y ∈ Wt q u v (w + w') := by
  change grade q u v x = _ at hx
  change grade q u v y = _ at hy
  change grade q u v (x * y) = _
  rw [map_mul, hx, hy, AddMonoidAlgebra.single_mul_single]

theorem wt_pow {w : G} {x : OqSU2 K q} (hx : x ∈ Wt q u v w) (n : ℕ) : x ^ n ∈ Wt q u v (n • w) := by
  induction n with
  | zero => rw [pow_zero, zero_smul]; exact wt_one q u v
  | succ n ih => rw [pow_succ, succ_nsmul]; exact wt_mul ih hx

variable (q u v)

theorem wt_mono (i : MonoIdx) : pbwMono (R := K) q i ∈ Wt q u v (i.1 • u + ((i.2.1 : ℤ) - i.2.2) • v) := by
  obtain ⟨ha, hb, hc, hd⟩ := wt_gens q u v
  obtain ⟨a, b, c⟩ := i
  have hy : monoY (R := K) q b c ∈ Wt q u v (((b : ℤ) - c) • v) := by
    have := wt_mul (wt_pow hb b) (wt_pow hc c)
    rwa [show b • v + c • -v = ((b : ℤ) - c) • v by rw [sub_smul, natCast_zsmul, natCast_zsmul, smul_neg, sub_eq_add_neg]] at this
  rcases Int.eq_nat_or_neg a with ⟨n, rfl | rfl⟩
  · rw [pbwMono_nat]
    simpa using wt_mul (wt_pow ha n) hy
  · rw [pbwMono_neg_nat]
    simpa using wt_mul (wt_pow hd n) hy

/-- **The Haar state vanishes on every nonzero weight.** -/
theorem haar_wt {w : G} (hw : w ≠ 0) {x : OqSU2 K q} (hx : x ∈ Wt q u v w) : haarState q x = 0 := by
  let e : AddMonoidAlgebra (OqSU2 K q) G →ₗ[K] OqSU2 K q := Finsupp.lapply 0
  have key : haarState q ∘ₗ e ∘ₗ (grade q u v).toLinearMap = haarState q := (pbwBasis q).ext fun i => by
    rw [pbwBasis_apply]
    change haarState q (e (grade q u v (pbwMono q i))) = _
    rw [show grade q u v (pbwMono q i) = _ from wt_mono q u v i]
    change haarState q (Finsupp.single (i.1 • u + ((i.2.1 : ℤ) - i.2.2) • v) (pbwMono q i) 0) = _
    by_cases h : i.1 • u + ((i.2.1 : ℤ) - i.2.2) • v = 0
    · rw [h, Finsupp.single_eq_same]
    · rw [Finsupp.single_eq_of_ne (Ne.symm h), map_zero, haar_mono]
      by_contra hn
      push_neg at hn
      exact h (by rw [hn.1, hn.2]; simp)
  have h := LinearMap.congr_fun key x
  rw [← h]
  change haarState q (e (grade q u v x)) = 0
  rw [show grade q u v x = _ from hx]
  change haarState q (Finsupp.single w x 0) = 0
  rw [Finsupp.single_eq_of_ne (Ne.symm hw), map_zero]

end Grade

/-! ### The fields shift the weight -/

section Shift

variable {G : Type*} [AddCommGroup G] {u v : G}

variable {q} in
/-- `x` has weight `w` and `X x` has weight `w + s`. -/
theorem shift_mono {X : OqSU2 K q →ₗ[K] OqSU2 K q} {s : G} (hX : ∀ x y, X (x * y) = X x * torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ y + x * X y)
    (h1 : X 1 = 0) (ha : X (α q) ∈ Wt q u v (u + s)) (hb : X (β q) ∈ Wt q u v (v + s)) (hc : X (γ q) ∈ Wt q u v (-v + s))
    (hd : X (δ q) ∈ Wt q u v (-u + s)) (i : MonoIdx) :
    X (pbwMono q i) ∈ Wt q u v (i.1 • u + ((i.2.1 : ℤ) - i.2.2) • v + s) := by
  let P : G → OqSU2 K q → Prop := fun w x => x ∈ Wt q u v w ∧ torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ x ∈ Wt q u v w ∧ X x ∈ Wt q u v (w + s)
  have pm : ∀ {w w' x y}, P w x → P w' y → P (w + w') (x * y) := fun {w w' x y} hx hy => by
    refine ⟨wt_mul hx.1 hy.1, by rw [map_mul]; exact wt_mul hx.2.1 hy.2.1, ?_⟩
    rw [hX]
    refine add_mem ?_ ?_
    · rw [show w + w' + s = (w + s) + w' by abel]; exact wt_mul hx.2.2 hy.2.1
    · rw [add_assoc]; exact wt_mul hx.1 hy.2.2
  have p1 : P 0 1 := ⟨wt_one q u v, by rw [map_one]; exact wt_one q u v, by rw [h1]; exact zero_mem _⟩
  have pp : ∀ {w x} (n : ℕ), P w x → P (n • w) (x ^ n) := fun {w x} n hx => by
    induction n with
    | zero => rw [pow_zero, zero_smul]; exact p1
    | succ n ih => rw [pow_succ, succ_nsmul]; exact pm ih hx
  obtain ⟨ga, gb, gc, gd⟩ := wt_gens q u v
  obtain ⟨ta, tb, tc, td⟩ := field_twist_generators (R := K) q
  have pa : P u (α q) := ⟨ga, by rw [ta]; exact Submodule.smul_mem _ _ ga, ha⟩
  have pb : P v (β q) := ⟨gb, by rw [tb]; exact Submodule.smul_mem _ _ gb, hb⟩
  have pc : P (-v) (γ q) := ⟨gc, by rw [tc]; exact Submodule.smul_mem _ _ gc, hc⟩
  have pd : P (-u) (δ q) := ⟨gd, by rw [td]; exact Submodule.smul_mem _ _ gd, hd⟩
  obtain ⟨a, b, c⟩ := i
  have hy : P (((b : ℤ) - c) • v) (monoY (R := K) q b c) := by
    have := pm (pp b pb) (pp c pc)
    rwa [show b • v + c • -v = ((b : ℤ) - c) • v by rw [sub_smul, natCast_zsmul, natCast_zsmul, smul_neg, sub_eq_add_neg]] at this
  rcases Int.eq_nat_or_neg a with ⟨n, rfl | rfl⟩
  · rw [pbwMono_nat]
    simpa using (pm (pp n pa) hy).2.2
  · rw [pbwMono_neg_nat]
    simpa using (pm (pp n pd) hy).2.2

end Shift

variable (hq : ∀ k, IsUnit (qSqNum q k))
include hq

/-- `h ∘ X₊ = 0`. -/
theorem haar_fieldPlus (x : OqSU2 K q) : haarState q (fieldPlus q x) = 0 := by
  obtain ⟨pa, pb, pg, pd⟩ := fieldPlus_generators (R := K) q
  obtain ⟨ga, gb, gc, gd⟩ := wt_gens (G := ℤ × ℤ) q (1, 0) (0, 1)
  suffices h : (haarState q).comp (fieldPlus q) = 0 from LinearMap.congr_fun h x
  refine (pbwBasis q).ext fun i => ?_
  have hw := shift_mono (u := ((1, 0) : ℤ × ℤ)) (v := (0, 1)) (s := (1, -1)) (X := fieldPlus q) (field_leibniz q 0 1 0)
      (field_one q 0 1 0)
    (by rw [pa]; exact zero_mem _) (by rw [pb]; exact ga) (by rw [pg]; exact zero_mem _) (by rw [pd]; exact gc) i
  obtain ⟨a, b, c⟩ := i
  simp only [pbwBasis_apply, LinearMap.comp_apply, LinearMap.zero_apply]
  by_cases h : a = -((1 : ℕ) : ℤ) ∧ b = c + 1
  · obtain ⟨rfl, rfl⟩ := h
    rw [pbwMono_neg_nat, monoD_one_eq, map_smul, map_smul, haarState_fieldPlus_zeta_pow_betaDelta q hq, smul_zero]
  · refine haar_wt q _ _ (fun e => h ?_) hw
    have e1 := congrArg Prod.fst e
    have e2 := congrArg Prod.snd e
    simp at e1 e2
    omega

/-- `h ∘ X₋ = 0`. -/
theorem haar_fieldMinus (x : OqSU2 K q) : haarState q (fieldMinus q x) = 0 := by
  obtain ⟨pa, pb, pg, pd⟩ := fieldMinus_generators (R := K) q
  obtain ⟨ga, gb, gc, gd⟩ := wt_gens (G := ℤ × ℤ) q (1, 0) (0, 1)
  suffices h : (haarState q).comp (fieldMinus q) = 0 from LinearMap.congr_fun h x
  refine (pbwBasis q).ext fun i => ?_
  have hw := shift_mono (u := ((1, 0) : ℤ × ℤ)) (v := (0, 1)) (s := (-1, 1)) (X := fieldMinus q) (field_leibniz q 0 0 1)
      (field_one q 0 0 1)
    (by rw [pa]; exact gb) (by rw [pb]; exact zero_mem _) (by rw [pg]; exact gd) (by rw [pd]; exact zero_mem _) i
  obtain ⟨a, b, c⟩ := i
  simp only [pbwBasis_apply, LinearMap.comp_apply, LinearMap.zero_apply]
  by_cases h : a = ((1 : ℕ) : ℤ) ∧ c = b + 1
  · obtain ⟨rfl, rfl⟩ := h
    rw [pbwMono_nat, monoA_one_eq, map_smul, map_smul, haarState_fieldMinus_zeta_pow_alphaGamma q hq, smul_zero]
  · refine haar_wt q _ _ (fun e => h ?_) hw
    have e1 := congrArg Prod.fst e
    have e2 := congrArg Prod.snd e
    simp at e1 e2
    omega

/-- **Uniqueness.** A functional that kills the values of `X₊` and `X₋` and the monomials `β^b γ^c`, `b ≠ c`, is `g(1) h`. -/
theorem eq_smul_haar (g : OqSU2 K q →ₗ[K] K) (hp : ∀ x, g (fieldPlus q x) = 0) (hm : ∀ x, g (fieldMinus q x) = 0)
    (h0 : ∀ b c : ℕ, b ≠ c → g (monoY q b c) = 0) : g = g 1 • haarState q := by
  set D := g - g 1 • haarState q with hD
  have Dp : ∀ x, D (fieldPlus q x) = 0 := fun x => by simp [hD, hp, haar_fieldPlus q hq]
  have Dm : ∀ x, D (fieldMinus q x) = 0 := fun x => by simp [hD, hm, haar_fieldMinus q hq]
  have D1 : D 1 = 0 := by simp [hD, haarState_one]
  suffices h : D = 0 from sub_eq_zero.1 h
  refine (pbwBasis q).ext fun i => ?_
  obtain ⟨a, b, c⟩ := i
  simp only [pbwBasis_apply, LinearMap.zero_apply]
  rcases lt_trichotomy a 0 with ha | rfl | ha
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, a = -((n + 1 : ℕ) : ℤ) := ⟨(-a - 1).toNat, by omega⟩
    subst hn
    rw [pbwMono_neg_nat]
    have h := Dm (monoD q n b (c + 1))
    rw [fieldMinus_monoD, map_smul, smul_eq_mul] at h
    refine (IsUnit.mul_right_eq_zero ?_).mp h
    refine (((Units.isUnit _).pow _).mul ?_).mul ((Units.isUnit q).pow _)
    rw [← qSqNum_eq_jk]; exact hq c
  · rw [show ((0 : ℤ), b, c) = (((0 : ℕ) : ℤ), b, c) from rfl, pbwMono_nat, monoA_zero]
    by_cases hbc : b = c
    · subst hbc
      rw [← zetaB_pow_eq]
      induction b with
      | zero => rw [pow_zero]; exact D1
      | succ k ih =>
        have h := lap_recursion q D Dp k
        rw [ih, mul_zero, zero_add] at h
        exact (IsUnit.mul_right_eq_zero ((jk_inv_isUnit q k (hq k)).mul (hq (k + 1)))).mp h
    · have h := haar_mono q (((0 : ℕ) : ℤ), b, c) (Or.inr hbc)
      rw [pbwMono_nat, monoA_zero] at h
      rw [hD, LinearMap.sub_apply, LinearMap.smul_apply, h, h0 b c hbc, smul_zero, sub_zero]
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, a = ((n + 1 : ℕ) : ℤ) := ⟨(a - 1).toNat, by omega⟩
    subst hn
    rw [pbwMono_nat]
    have h := Dp (monoA q n (b + 1) c)
    rw [fieldPlus_monoA, map_smul, smul_eq_mul] at h
    refine (IsUnit.mul_right_eq_zero ?_).mp h
    exact (((Units.isUnit q).pow _).mul (jk_inv_isUnit q b (hq b))).mul ((Units.isUnit _).pow _)

omit hq in
/-- The coproduct keeps the weight of the right factor, for the weights `1, −1, 1, −1` of `α, β, γ, δ`. -/
theorem coprod_right_weight (b c : ℕ) :
    coprod q (monoY (R := K) q b c) ∈ LinearMap.range ((Wt q (1 : ℤ) (-1) ((c : ℤ) - b)).subtype.lTensor (OqSU2 K q)) := by
  let B : ℤ → Submodule K (OqSU2 K q ⊗[K] OqSU2 K q) := fun n => LinearMap.range ((Wt q (1 : ℤ) (-1) n).subtype.lTensor (OqSU2 K q))
  have tm : ∀ {n : ℤ} (x : OqSU2 K q) {y : OqSU2 K q}, y ∈ Wt q (1 : ℤ) (-1) n → x ⊗ₜ y ∈ B n := fun {n} x {y} hy => ⟨x ⊗ₜ ⟨y, hy⟩, rfl⟩
  have key : ∀ {n m : ℤ} (s : OqSU2 K q ⊗[K] Wt q (1 : ℤ) (-1) n) (t : OqSU2 K q ⊗[K] Wt q (1 : ℤ) (-1) m),
      (Wt q (1 : ℤ) (-1) n).subtype.lTensor (OqSU2 K q) s * (Wt q (1 : ℤ) (-1) m).subtype.lTensor (OqSU2 K q) t ∈ B (n + m) :=
          fun {n m} s t => by
    induction s with
    | zero => rw [map_zero, zero_mul]; exact zero_mem _
    | add a b ha hb => rw [map_add, add_mul]; exact add_mem ha hb
    | tmul a b =>
      induction t with
      | zero => rw [map_zero, mul_zero]; exact zero_mem _
      | add c d hc hd => rw [map_add, mul_add]; exact add_mem hc hd
      | tmul c d =>
        rw [LinearMap.lTensor_tmul, LinearMap.lTensor_tmul, Algebra.TensorProduct.tmul_mul_tmul]
        exact tm _ (wt_mul b.2 d.2)
  have mm : ∀ {n m : ℤ} {x y}, x ∈ B n → y ∈ B m → x * y ∈ B (n + m) := fun {n m x y} ⟨s, hs⟩ ⟨t, ht⟩ => by rw [← hs, ← ht]; exact key s t
  have pp : ∀ {n : ℤ} {x} (k : ℕ), x ∈ B n → x ^ k ∈ B (k • n) := fun {n x} k hx => by
    induction k with
    | zero => rw [pow_zero, zero_smul, Algebra.TensorProduct.one_def]; exact tm 1 (wt_one q _ _)
    | succ k ih => rw [pow_succ, succ_nsmul]; exact mm ih hx
  obtain ⟨ga, gb, gc, gd⟩ := wt_gens q (1 : ℤ) (-1)
  rw [neg_neg] at gc
  have hb : coprod q (β (R := K) q) ∈ B (-1) := by rw [coprod_beta]; exact add_mem (tm _ gb) (tm _ gd)
  have hc : coprod q (γ (R := K) q) ∈ B 1 := by rw [coprod_gamma]; exact add_mem (tm _ ga) (tm _ gc)
  have h := mm (pp b hb) (pp c hc)
  rw [show b • (-1 : ℤ) + c • (1 : ℤ) = (c : ℤ) - b by simp; ring] at h
  rw [monoY, map_mul, map_pow, map_pow]
  exact h

/-- `(id ⊗ h) Δ x = h(x) 1`. -/
theorem haar_leftInvOp (x : OqSU2 K q) : leftInvOp q (haarState q) x = haarState q x • 1 := by
  refine eq_of_forall_functional q fun f => ?_
  set g := haarState q ∘ₗ leftConv q f with hg
  have gX : ∀ (s0 sp sm : K) y, g (field q s0 sp sm y) = haarState q (field q s0 sp sm (leftConv q f y)) := fun s0 sp sm y => by
    simp only [hg, LinearMap.comp_apply, field, leftConv_leftInvOp]
  have key := eq_smul_haar q hq g (fun y => by rw [fieldPlus, gX]; exact haar_fieldPlus q hq _)
    (fun y => by rw [fieldMinus, gX]; exact haar_fieldMinus q hq _) fun b c hbc => by
      obtain ⟨t, ht⟩ := coprod_right_weight (K := K) q b c
      refine haar_wt q (1 : ℤ) (-1) (w := (c : ℤ) - b) (by omega) ?_
      change TensorProduct.lid K _ (f.rTensor _ (coprod q (monoY q b c))) ∈ _
      rw [← ht]
      generalize t = s
      induction s with
      | zero => simp
      | add a b ha hb => simp only [map_add]; exact add_mem ha hb
      | tmul a b => simpa using Submodule.smul_mem _ (f a) b.2
  have g1 : g 1 = f 1 := by simp [hg, leftConv_one, haarState_one]
  have := LinearMap.congr_fun key x
  rw [g1] at this
  rw [pair_leftInvOp, map_smul, smul_eq_mul]
  simpa [hg, mul_comm] using this

omit hq in
theorem haar_transpose (x : OqSU2 K q) : haarState q (transpose q x) = haarState q x := by
  suffices h : haarState q ∘ₗ (transpose q).toLinearMap = haarState q from LinearMap.congr_fun h x
  refine (pbwBasis q).ext fun i => ?_
  obtain ⟨a, b, c⟩ := i
  simp only [pbwBasis_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, transpose_pbwMono]
  by_cases h : a = 0 ∧ b = c
  · obtain ⟨rfl, rfl⟩ := h; rfl
  · rw [haar_mono q (a, b, c) (by dsimp only; tauto), haar_mono q (a, c, b) (by dsimp only; tauto)]

/-- **If every `[k+1]_{q²}` is a unit, the Haar state is a normalised two-sided integral.** -/
theorem isIntegral₂_haarState_of_units : IsIntegral₂ (haarState (K := K) q) := by
  refine ⟨fun x => haar_leftInvOp q hq x, fun x => ?_⟩
  obtain ⟨y, rfl⟩ : ∃ y, transpose q y = x := ⟨transpose q x, transpose_transpose q x⟩
  have hT : haarState q ∘ₗ (transpose q).toLinearMap = haarState q := LinearMap.ext (haar_transpose q)
  rw [ro_eq, leftConv_transpose, hT, haar_leftInvOp q hq, map_smul, map_one, haar_transpose q]

end QOU.AlgebraicSubstrate.OqSU2.HaarQuantumIntegers
