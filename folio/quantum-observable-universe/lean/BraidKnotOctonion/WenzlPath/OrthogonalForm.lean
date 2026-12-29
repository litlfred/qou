import BraidKnotOctonion.WenzlPath.TableauRepresentations
import BraidKnotOctonion.WenzlPath.Corollary
import BraidKnotOctonion.ClassicalMarkovTrace
import BraidKnotOctonion.QuantumGLIsotypic

/-!
# Wenzl's orthogonal representations of the Hecke algebra (Wenzl 1988, Theorem 2.2)

Wenzl's parameter is `q²` here and his projection is `e_i = (q² - q σ_i) / (1 + q²)` (`projGen`). On
the free module with basis the standard tableaux of shape `λ` he sets, (2.3),

`π_λ(e_i) v_T = a_d v_T + (a_d a_{-d})^{1/2} v_{s_i T}`,

with `d = d_i(T)` the content of the cell of `i` minus that of `i + 1`, and `a_d` as in `coeff`. The
second term is left out when `s_i T` is not standard.

Over a commutative ring the square roots are a function `s` with `s(d) s(-d) = a_d a_{-d}`
(`Couplings`). Wenzl's `s` is even. The choice `s(d) = a_d` for `|d| ≥ 2` needs no square root
(`couplings_coeff`), as in his Remark 1.

`theorem_2_2` states, when `q^{2k} - 1` is a unit for `1 ≤ k ≤ m + 1`, which over `ℂ` is Wenzl's
condition that `q²` is `(m+1)`-regular:

* `π_λ` is a representation of `H_{m+1}(q)`, onto `End(V_λ)`; over a field `V_λ` is irreducible;
* `π_λ` and `π_μ` are not isomorphic for `λ ≠ μ`;
* `⊕_λ π_λ` is faithful, and is an isomorphism onto `∏_λ End(V_λ)`;
* `H_{m+1}(q) ≅ R[S_{m+1}]` if `(m+1)!` is a unit of `R`.

-- Ref: [wenzl1988] §2, (2.3), Theorem 2.2 (p. 364–365), Remarks 1–2.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl
open QOU.SchurWeyl.SemisimpleCriterion QOU.SchurWeyl.HeckeSeparable

variable {R : Type*} [CommRing R] (u : Rˣ) {m : ℕ}

/-- The off-diagonal coefficients of (2.3): `s(d) s(-d) = a_d a_{-d}` in the range that tableaux with
`m + 1` cells need, and `s(±1) = 0`. -/
structure Couplings (m : ℕ) (s : ℤ → R) : Prop where
  one : s 1 = 0
  neg_one : s (-1) = 0
  mul : ∀ d : ℤ, 2 ≤ d.natAbs → d.natAbs ≤ m →
    s d * s (-d) = coeff (u : R) ((u⁻¹ : Rˣ) : R) d * coeff (u : R) ((u⁻¹ : Rˣ) : R) (-d)

/-- Without square roots: `s(d) = a_d` for `d ≠ ±1`. -/
theorem couplings_coeff (m : ℕ) : Couplings u m fun d =>
    if d.natAbs = 1 then 0 else coeff (u : R) ((u⁻¹ : Rˣ) : R) d where
  one := if_pos rfl
  neg_one := if_pos rfl
  mul d h _ := by rw [if_neg (by omega), if_neg (by omega)]

variable {u}

theorem SeparatedUpTo.regular {N : ℕ} (h : SeparatedUpTo u N) : Regular (u : R) N := by
  intro k h1 h2
  have e := geom_sum_mul ((u : R) ^ 2) k
  have hk := h k (by omega) (by simpa using h2)
  have h3 : qpow2 u (k : ℤ) = ((u : R) ^ 2) ^ k := by
    rw [qpow2, zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val]
    congr 1
  rw [h3, ← e] at hk
  simp only [pow_mul]
  exact isUnit_of_mul_isUnit_left hk

/-- Hoefsmit's diagonal entry of `σ_i` in terms of Wenzl's `a_d`. -/
theorem aR_eq_coeff (h : SeparatedUpTo u (m + 1)) {x : ℤ} (hx : x ≠ 0) (hb : x.natAbs ≤ m) :
    aR u (fun x => Ring.inverse (qpow2 u x - 1)) x
      = u - (u + ((u⁻¹ : Rˣ) : R)) * coeff (u : R) ((u⁻¹ : Rˣ) : R) (-x) := by
  have hr := SeparatedUpTo.regular h
  have hq : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv u
  have hn : IsUnit (num (u : R) ((u⁻¹ : Rˣ) : R) (-x)) := isUnit_num hq hr (by omega) (by omega)
  have h2 : IsUnit (1 + (u : R) ^ 2) := by
    simpa [Finset.sum_range_succ] using hr 2 (by omega) (by omega)
  have e1 := Ring.mul_inverse_cancel _ h2
  have e2 := Ring.mul_inverse_cancel _ hn
  have e3 := sub_mul_num u (-x)
  have e4 := Ring.mul_inverse_cancel _ (h x hx (by omega))
  have e5 : ((u ^ (2 * -x) : Rˣ) : R) * qpow2 u x = 1 := qpow2_neg_mul u x
  rw [coeff_eq hq hn, aR]
  set W := Ring.inverse (1 + (u : R) ^ 2)
  set N := num (u : R) ((u⁻¹ : Rˣ) : R) (-x)
  set I := Ring.inverse N
  set P := qpow2 u x
  set D := Ring.inverse (P - 1)
  set X := (u : R) - ((u⁻¹ : Rˣ) : R)
  have e6 : X * P * D = -I := by
    linear_combination (-(X * P * D)) * e2 + P * D * I * e3 + D * I * e5 - I * e4
  rw [e6]
  linear_combination (u + I) * e1 + (W * u + W * I) * hq

/-- The scalars of `σ_i` in Wenzl's form. -/
noncomputable def wenzlScalars (u : Rˣ) (s : ℤ → R) : SeminormalScalars R where
  q := u
  qi := ((u⁻¹ : Rˣ) : R)
  a := aR u fun x => Ring.inverse (qpow2 u x - 1)
  c x := -((u + ((u⁻¹ : Rˣ) : R)) * s (-x))
  e := qpow2 u

theorem good_wenzlScalars (h : SeparatedUpTo u (m + 1)) {s : ℤ → R} (hs : Couplings u m s) :
    Good u m (wenzlScalars u s) := by
  have L := h.bounded
  have hq : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv u
  have hc : ∀ x : ℤ, x ≠ 0 → x.natAbs ≤ m → (wenzlScalars u s).c x * (wenzlScalars u s).c (-x)
      = cR u (fun x => Ring.inverse (qpow2 u x - 1)) x
        * cR u (fun x => Ring.inverse (qpow2 u x - 1)) (-x) := by
    intro x hx hb
    refine Eq.trans ?_ (L.c_mul x hx (by omega)).symm
    change -((u + ((u⁻¹ : Rˣ) : R)) * s (-x)) * -((u + ((u⁻¹ : Rˣ) : R)) * s (- -x))
      = aR u (fun x => Ring.inverse (qpow2 u x - 1)) x
        * aR u (fun x => Ring.inverse (qpow2 u x - 1)) (-x) + 1
    rw [neg_neg]
    by_cases h1 : x = 1
    · subst h1
      have := L.c_mul 1 one_ne_zero (by simp)
      rw [L.c_one, zero_mul] at this
      rw [hs.one, mul_zero, neg_zero, mul_zero]
      exact this
    by_cases h2 : x = -1
    · subst h2
      have := L.c_mul (-1) (by norm_num) (by simp)
      rw [L.c_neg_one, zero_mul] at this
      rw [hs.neg_one, mul_zero, neg_zero, mul_zero]
      exact this
    have e1 := hs.mul x (by omega) hb
    have e2 := L.a_add_neg x hx (by omega)
    change aR u (fun x => Ring.inverse (qpow2 u x - 1)) x
      + aR u (fun x => Ring.inverse (qpow2 u x - 1)) (-x) = (u : R) - ((u⁻¹ : Rˣ) : R) at e2
    rw [aR_eq_coeff h hx hb, aR_eq_coeff h (by omega : -x ≠ 0) (by omega), neg_neg] at e2 ⊢
    linear_combination (u + ((u⁻¹ : Rˣ) : R)) ^ 2 * e1 - (u : R) * e2 + hq
  refine ⟨⟨hq, fun x hx hb => L.a_add_neg x hx (by omega), ?_, ?_, fun x hx hb => ?_,
    fun x y hx hy hxy b1 b2 b3 => L.yb x y hx hy hxy (by omega) (by omega) (by omega), L.e_zero,
    fun x y hxy hb => L.a_e x y hxy (by omega)⟩, fun _ => rfl, fun x h0 h1 h2 hb => ?_, h⟩
  · change -((u + ((u⁻¹ : Rˣ) : R)) * s (-1)) = 0
    rw [hs.neg_one, mul_zero, neg_zero]
  · change -((u + ((u⁻¹ : Rˣ) : R)) * s (- -1)) = 0
    rw [neg_neg, hs.one, mul_zero, neg_zero]
  · exact (hc x hx hb).trans (L.c_mul x hx (by omega))
  · have := (isUnit_coupling h h0 h1 h2 hb).mul
      (isUnit_coupling h (x := -x) (by omega) (by omega) (by omega) (by omega))
    rw [← hc x h0 hb] at this
    exact isUnit_of_mul_isUnit_left this

/-- The content of the cell of `i` minus that of the next entry. -/
def cellDist {μ : YoungDiagram} (T : SeminormalGeneral.SYT μ (m + 1)) (i : Fin m) : ℤ :=
  cont (T.1 i.castSucc).1 - cont (T.1 i.succ).1

/-- **(2.3)**: the action of the projections on the tableaux. -/
theorem tabRep_projGen (h : SeparatedUpTo u (m + 1)) {s : ℤ → R} (hs : Couplings u m s)
    (μ : YoungDiagram) (i : Fin m) (T : SeminormalGeneral.SYT μ (m + 1)) :
    tabRep (good_wenzlScalars h hs) μ (projGen (u : R) ((u⁻¹ : Rˣ) : R) i) (vec R T)
      = coeff (u : R) ((u⁻¹ : Rˣ) : R) (cellDist T i) • vec R T +
        if hT : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
          s (cellDist T i) • vec R (⟨_, hT⟩ : SeminormalGeneral.SYT μ (m + 1)) else 0 := by
  have hq : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv u
  have hij : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
  have hd : cellDist T i = -rho T.1 i.castSucc i.succ := by unfold cellDist rho; ring
  have h2 : IsUnit (1 + (u : R) ^ 2) := by
    simpa [Finset.sum_range_succ] using
      SeparatedUpTo.regular h 2 (by omega) (by have := i.isLt; omega)
  have e1 := Ring.inverse_mul_cancel _ h2
  have hσ : tabRep (good_wenzlScalars h hs) μ (Hecke.σ R (u : R) ((u⁻¹ : Rˣ) : R) m i) (vec R T)
      = aR u (fun x => Ring.inverse (qpow2 u x - 1)) (rho T.1 i.castSucc i.succ) • vec R T +
        if hT : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
          (-((u + ((u⁻¹ : Rˣ) : R)) * s (-rho T.1 i.castSucc i.succ))) •
            vec R (⟨_, hT⟩ : SeminormalGeneral.SYT μ (m + 1)) else 0 :=
    (LinearMap.congr_fun (tabRep_σ (good_wenzlScalars h hs) μ i) _).trans (gen_vec _ hij T)
  have hp : tabRep (good_wenzlScalars h hs) μ (projGen (u : R) ((u⁻¹ : Rˣ) : R) i) (vec R T)
      = Ring.inverse (1 + (u : R) ^ 2) • ((u : R) ^ 2 • vec R T - (u : R) •
        tabRep (good_wenzlScalars h hs) μ (Hecke.σ R (u : R) ((u⁻¹ : Rˣ) : R) m i) (vec R T)) := by
    rw [projGen]
    erw [map_smul, map_sub, map_smul, map_smul, map_one]
    rfl
  rw [hp, hσ, aR_eq_coeff h (T.2.rho_ne_zero hij) (T.2.natAbs_rho_le le_rfl _ _), ← hd]
  set W := Ring.inverse (1 + (u : R) ^ 2)
  set a := coeff (u : R) ((u⁻¹ : Rˣ) : R) (cellDist T i)
  have k1 : W * ((u : R) ^ 2 - u * (u - (u + ((u⁻¹ : Rˣ) : R)) * a)) = a := by
    linear_combination a * e1 + W * a * hq
  have k2 : W * (u * ((u + ((u⁻¹ : Rˣ) : R)) * s (cellDist T i))) = s (cellDist T i) := by
    linear_combination s (cellDist T i) * e1 + W * s (cellDist T i) * hq
  split_ifs with hT
  · conv_rhs => rw [← k1, ← k2]
    module
  · conv_rhs => rw [← k1]
    module

/-! ## The modules of one family of couplings -/

section Modules

variable {D : SeminormalScalars R} (G : Good u m D)

include G

/-- `H_{m+1}` maps onto `End(V_λ)`. -/
theorem tabRep_surjective (lam : Nat.Partition (m + 1)) :
    Function.Surjective (tabRep G (partitionShape lam)) := fun φ => by
  obtain ⟨x, hx⟩ := (tabRepAll_bijective G).2 (Pi.single lam φ)
  exact ⟨x, (congrFun hx lam).trans (Pi.single_eq_same _ _)⟩

/-- Over a field `V_λ` is irreducible. -/
theorem tabRep_irreducible (hR : IsField R) (lam : Nat.Partition (m + 1))
    (W : Submodule R (SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R))
    (hW : ∀ x, ∀ w ∈ W, tabRep G (partitionShape lam) x w ∈ W) : W = ⊥ ∨ W = ⊤ := by
  refine or_iff_not_imp_left.2 fun hbot => ?_
  obtain ⟨w, hw, hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hbot
  obtain ⟨T, hT⟩ := Function.ne_iff.1 hne
  obtain ⟨r, hr⟩ := hR.mul_inv_cancel hT
  refine eq_top_iff.2 fun v _ => ?_
  obtain ⟨x, hx⟩ := tabRep_surjective G lam ((r • LinearMap.proj T).smulRight v)
  have : tabRep G (partitionShape lam) x w ∈ W := hW x w hw
  rw [hx, LinearMap.smulRight_apply, LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul,
    mul_comm r, hr, one_smul] at this
  exact this

/-- `V_λ` and `V_μ` are not isomorphic for `λ ≠ μ`. -/
theorem tabRep_not_iso [Nontrivial R] {lam mu : Nat.Partition (m + 1)} (hne : lam ≠ mu) :
    ¬ ∃ e : (SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R) ≃ₗ[R]
        (SeminormalGeneral.SYT (partitionShape mu) (m + 1) → R),
      ∀ x v, e (tabRep G (partitionShape lam) x v) = tabRep G (partitionShape mu) x (e v) := by
  rintro ⟨e, he⟩
  obtain ⟨x, hx⟩ := (tabRepAll_bijective G).2 (Pi.single lam 1)
  have h1 : tabRep G (partitionShape lam) x = 1 := (congrFun hx lam).trans (Pi.single_eq_same _ _)
  have h2 : tabRep G (partitionShape mu) x = 0 :=
    (congrFun hx mu).trans (Pi.single_eq_of_ne hne.symm _)
  set T := SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) (QuantumGL.baseTab m lam)
  have h3 : e (tabRep G (partitionShape lam) x (Pi.single T 1))
      = tabRep G (partitionShape mu) x (e (Pi.single T 1)) := he x _
  rw [h1, h2, Module.End.one_apply, LinearMap.zero_apply] at h3
  have h4 := congrFun (e.map_eq_zero_iff.1 h3) T
  rw [Pi.single_eq_same] at h4
  exact one_ne_zero h4

end Modules

theorem adjoin_adjT (n : ℕ) (π : Equiv.Perm (Fin (n + 1))) :
    MonoidAlgebra.of R _ π ∈ (QOU.ClassicalClosureOrder.toGroupAlgebra R n).range := by
  have h : π ∈ Submonoid.closure (Set.range fun i : Fin n => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction h using Submonoid.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    exact ⟨_, QOU.ClassicalClosureOrder.toGroupAlgebra_σ n i⟩
  | one => rw [map_one]; exact one_mem _
  | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy

variable (R) in
/-- `H_{n+1}(1)` is the group algebra of `S_{n+1}`. -/
theorem toGroupAlgebra_bijective (n : ℕ) :
    Function.Bijective (QOU.ClassicalClosureOrder.toGroupAlgebra R n) := by
  have hsurj : Function.Surjective (QOU.ClassicalClosureOrder.toGroupAlgebra R n) := fun x => by
    have : x ∈ (QOU.ClassicalClosureOrder.toGroupAlgebra R n).range := by
      induction x using MonoidAlgebra.induction_on with
      | of π => exact adjoin_adjT n π
      | add x y hx hy => exact add_mem hx hy
      | smul r x hx => exact Subalgebra.smul_mem _ hx r
    exact this
  refine ⟨?_, hsurj⟩
  let b := HeckeCoset.stdBasisAny (K := R) 1 1 n
  let f := (MonoidAlgebra.coeffLinearEquiv (R := R) (S := R) (M := Equiv.Perm (Fin (n + 1)))).trans
    ((Finsupp.basisSingleOne (R := R) (ι := Equiv.Perm (Fin (n + 1)))).equiv b (Equiv.refl _))
  have := (OrzechProperty.injective_of_surjective_endomorphism
    (((QOU.ClassicalClosureOrder.toGroupAlgebra R n).toLinearMap) ∘ₗ f.toLinearMap)
    (hsurj.comp f.surjective))
  intro x y hxy
  obtain ⟨x, rfl⟩ := f.surjective x
  obtain ⟨y, rfl⟩ := f.surjective y
  exact congrArg f (this hxy)

/-- **Wenzl 1988, Theorem 2.2, over a commutative ring.** Let `q` be a unit of `R` with `q^{2k} - 1` a
unit for `1 ≤ k ≤ m + 1`, and let `s` be a choice of the square roots, `s(d) s(-d) = a_d a_{-d}`. There
are representations `π_μ` of `H_{m+1}(q)` on the free modules `V_μ` on the standard tableaux, with

`π_μ(e_i) v_T = a_d v_T + s(d) v_{s_i T}`, `d = d_i(T)`, without the second term if `s_i T` is not
standard (2.3), such that:

1. `π_λ` is onto `End(V_λ)` for `λ ⊢ m + 1`, and if `R` is a field then `V_λ` is irreducible;
2. for `λ ≠ μ` no linear isomorphism carries `π_λ` to `π_μ`;
3. `⊕_λ π_λ` is faithful, and is an isomorphism onto `∏_λ End(V_λ)`;
4. `H_{m+1}(q) ≅ R[S_{m+1}]` when `1, …, m + 1` are units of `R`.

Cited result: wenzl1988#theorem:2.2 -/
theorem theorem_2_2 (h : SeparatedUpTo u (m + 1)) {s : ℤ → R} (hs : Couplings u m s) :
    ∃ π : ∀ μ : YoungDiagram, Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m →ₐ[R]
        Module.End R (SeminormalGeneral.SYT μ (m + 1) → R),
      (∀ (μ : YoungDiagram) (i : Fin m) (T : SeminormalGeneral.SYT μ (m + 1)),
        π μ (projGen (u : R) ((u⁻¹ : Rˣ) : R) i) (vec R T)
          = coeff (u : R) ((u⁻¹ : Rˣ) : R) (cellDist T i) • vec R T +
            if hT : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
              s (cellDist T i) • vec R (⟨_, hT⟩ : SeminormalGeneral.SYT μ (m + 1)) else 0) ∧
      ((∀ lam : Nat.Partition (m + 1), Function.Surjective (π (partitionShape lam))) ∧
        (IsField R → ∀ (lam : Nat.Partition (m + 1))
          (W : Submodule R (SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R)),
          (∀ x, ∀ w ∈ W, π (partitionShape lam) x w ∈ W) → W = ⊥ ∨ W = ⊤)) ∧
      (Nontrivial R → ∀ lam mu : Nat.Partition (m + 1), lam ≠ mu →
        ¬ ∃ e : (SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R) ≃ₗ[R]
            (SeminormalGeneral.SYT (partitionShape mu) (m + 1) → R),
          ∀ x v, e (π (partitionShape lam) x v) = π (partitionShape mu) x (e v)) ∧
      Function.Bijective (fun x (lam : Nat.Partition (m + 1)) => π (partitionShape lam) x) ∧
      ((∀ k : ℕ, 1 ≤ k → k ≤ m + 1 → IsUnit (k : R)) →
        Nonempty (Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m
          ≃ₐ[R] MonoidAlgebra R (Equiv.Perm (Fin (m + 1))))) := by
  have G := good_wenzlScalars h hs
  refine ⟨fun μ => tabRep G μ, tabRep_projGen h hs,
    ⟨tabRep_surjective G, fun hR lam W hW => tabRep_irreducible G hR lam W hW⟩,
    fun hR lam mu hne => tabRep_not_iso G hne, tabRepAll_bijective G, fun hk => ?_⟩
  · obtain ⟨e1, -⟩ := HeckeSplit.exists_split_quantum_integers (u : R) ((u⁻¹ : Rˣ) : R)
      (Units.mul_inv u) m (SeparatedUpTo.regular h)
    obtain ⟨e2, -⟩ := HeckeSplit.exists_split_quantum_integers (1 : R) 1 (mul_one 1) m
      fun k h1 h2 => by simpa using hk k h1 h2
    exact ⟨(e1.trans e2.symm).trans (AlgEquiv.ofBijective _ (toGroupAlgebra_bijective R m))⟩

end QOU.WenzlPath
