import BraidKnotOctonion.SeminormalIrreducibles
import HeckeTemperleyLieb.OffDiagNonvanishing
import HeckeTemperleyLieb.SeminormalBridge
import QOU.BraidsAndKnots.SeminormalRationalField

/-!
# The seminormal form does not depend on the coupling

`SeminormalData` fixes the diagonal scalars `a_ρ` of the seminormal form up to a choice of coupling
`c_ρ`, of which only the products `c_ρ c_{−ρ} = a_ρ a_{−ρ} + 1` are prescribed. Two choices give
representations conjugate by a diagonal matrix. For a filling `p` and a function `φ` on `ℤ` put
`scale φ p = ∏_{k < l} φ(ρ_p(k, l))`, the product over all pairs of entries. Swapping `i` and `i + 1`
changes the factor of the pair `(i, i + 1)` from `φ(ρ)` to `φ(−ρ)` and permutes the others
(`exists_scale_eq`). So no choice along paths of swaps is needed: `φ(ρ) = c_ρ`, `φ(−ρ) = c'_ρ` for
`ρ ≥ 2` takes the coupling `c` to `c'`, without a division.

* `SeminormalData.a_eq` — the identities determine `a`: it is Hoefsmit's scalar.
* `seminormalRepEndOf_eq_conj_seminormalRep` — for every seminormal data `D` with `D.q` generic,
  `seminormalRep D μ m` is `seminormalRepEndOf` in another basis.
* `seminormalRep_surjective` — so `seminormalRep D μ m` is onto the endomorphisms, for every coupling
  and every shape. `hoefsmitRep_surjective` is the case `c_ρ = q⁻¹ + a_ρ`, `ratData_surjective` the
  case of `ℚ(q)`.
* `trace_seminormalRep` — its character is that of shape `μ`, for every coupling.

Base ring: a commutative ring in which `q` and the `1 − q^m`, `m ≠ 0`, are units.

Refs: [hoefsmit1974] §2.3; [ram1997] §3, Thm. 3.22 and 3.23.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SeminormalGeneral

open QOU.SchurWeyl
open QOU.SchurWeyl.Seminormal QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter

variable {R : Type*} [CommRing R] {μ : YoungDiagram} {n : ℕ}

/-! ## The scalars -/

/-- The weights are `e x = q^{2x}`. -/
theorem SeminormalData.e_eq (D : SeminormalData R) (x : ℤ) :
    D.e x = qpow2 (SeminormalBridge.qUnit D.q D.qi D.q_mul_qi) x := by
  set u := SeminormalBridge.qUnit D.q D.qi D.q_mul_qi with hu
  have hq := D.q_mul_qi
  have h1 : D.e 1 = qpow2 u 1 := by
    have h := D.a_e 0 1 (by norm_num)
    rw [sub_zero, D.a_one, D.e_zero] at h
    rw [qpow2_one]
    show D.e 1 = D.q * D.q
    linear_combination D.q * h - D.e 1 * hq
  have hn : D.e (-1) * D.e 1 = 1 := by rw [← D.e_add, ← D.e_zero]; norm_num
  have h2 : D.e (-1) = qpow2 u (-1) := by
    have h := qpow2_neg_mul u 1
    linear_combination qpow2 u (-1) * hn - D.e (-1) * h
      - (D.e (-1) * qpow2 u (-1)) * h1
  induction x using Int.induction_on with
  | zero => rw [D.e_zero]; simp [qpow2]
  | succ k ih => rw [D.e_add, qpow2_add, ih, h1]
  | pred k ih => rw [sub_eq_add_neg, D.e_add, qpow2_add, ih, h2]

/-- **The identities determine the diagonal scalars.** -/
theorem SeminormalData.a_eq (D : SeminormalData R) (hq2 : GenericUnits D.q) {x : ℤ} (hx : x ≠ 0) :
    D.a x = seminormalParam D.q x := by
  have hd := SeminormalBridge.qpow2_sub_one_mul_dInv D.q D.qi D.q_mul_qi hq2 hx
  have h := D.a_e 0 x hx.symm
  rw [sub_zero, D.e_zero, D.e_eq] at h
  rw [← SeminormalBridge.aR_eq_seminormalParam D.q D.qi D.q_mul_qi hq2]
  show D.a x = (D.q - D.qi) * _ * _
  linear_combination SeminormalBridge.dInv D.q D.qi D.q_mul_qi x * h - D.a x * hd

/-- The coupling is a unit at the axial distances of the swaps. -/
theorem SeminormalData.isUnit_c (D : SeminormalData R) (hq2 : GenericUnits D.q) {x : ℤ}
    (hx : 2 ≤ x.natAbs) : IsUnit (D.c x) := by
  have hq := (SeminormalBridge.qUnit D.q D.qi D.q_mul_qi).isUnit
  have h : IsUnit (offDiag D.q x * offDiag D.q (-x)) :=
    (isUnit_offDiag D.q hq hq2 (by omega)).mul (isUnit_offDiag D.q hq hq2 (by omega))
  rw [offDiag_mul_neg D.q (by omega)] at h
  refine isUnit_of_mul_isUnit_left (y := D.c (-x)) ?_
  rw [D.c_mul x (by omega), D.a_eq hq2 (by omega), D.a_eq hq2 (by omega), add_comm]
  exact h

/-! ## The rescaling -/

/-- The product of `φ` over the axial distances of all pairs of entries. -/
def scale (φ : ℤ → R) (p : Filling μ n) : R :=
  ∏ x ∈ (Finset.univ : Finset (Fin n × Fin n)).filter fun x => x.1 < x.2, φ (rho p x.1 x.2)

/-- A swap of neighbours keeps the order of every other pair. -/
theorem swap_pair_lt {i j k l : Fin n} (hij : (j : ℕ) = i + 1) (hkl : k < l)
    (hne : (k, l) ≠ (i, j)) :
    Equiv.swap i j k < Equiv.swap i j l ∧ (Equiv.swap i j k, Equiv.swap i j l) ≠ (i, j) := by
  rw [Fin.lt_iff_val_lt_val] at hkl
  have hne' : ¬(k = i ∧ l = j) := fun h => hne (Prod.ext h.1 h.2)
  rw [Fin.lt_iff_val_lt_val, ne_eq, Prod.mk.injEq, Equiv.swap_apply_def, Equiv.swap_apply_def]
  simp only [Fin.ext_iff] at hne' ⊢
  split_ifs <;> constructor <;> omega

/-- **A swap changes one factor only.** -/
theorem exists_scale_eq (φ : ℤ → R) (p : Filling μ n) {i j : Fin n} (hij : (j : ℕ) = i + 1) :
    ∃ r, scale φ p = φ (rho p i j) * r ∧
      scale φ (p ∘ Equiv.swap i j) = φ (-rho p i j) * r := by
  have hlt : i < j := by rw [Fin.lt_iff_val_lt_val]; omega
  set P := (Finset.univ : Finset (Fin n × Fin n)).filter fun x => x.1 < x.2 with hP
  have hmem : (i, j) ∈ P := by simpa [hP] using hlt
  have h1 := Finset.mul_prod_erase P (fun x => φ (rho p x.1 x.2)) hmem
  have h2 := Finset.mul_prod_erase P (fun x => φ (rho (p ∘ Equiv.swap i j) x.1 x.2)) hmem
  have h3 : rho (p ∘ Equiv.swap i j) i j = -rho p i j := by
    rw [rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]
    unfold rho; ring
  refine ⟨∏ x ∈ P.erase (i, j), φ (rho p x.1 x.2), h1.symm, ?_⟩
  refine h2.symm.trans ?_
  dsimp only
  rw [h3]
  refine congrArg _ ?_
  refine Finset.prod_equiv ((Equiv.swap i j).prodCongr (Equiv.swap i j)) ?_ fun x _ => rfl
  rintro ⟨k, l⟩
  simp only [hP, Finset.mem_erase, Finset.mem_filter, Finset.mem_univ, true_and,
    Equiv.prodCongr_apply, Prod.map_apply]
  refine ⟨fun h => (swap_pair_lt hij h.2 h.1).symm, fun h => ?_⟩
  have := swap_pair_lt hij h.2 h.1
  rw [Equiv.swap_apply_self, Equiv.swap_apply_self] at this
  exact this.symm

/-- **Two couplings of the same diagonal scalars.** The rescaling takes the operator of `S` to that
of `S'` as soon as `c'_x φ(x) = c_x φ(−x)` at the axial distances of the swaps. -/
theorem gen_scale (S S' : SeminormalScalars R) {φ : ℤ → R} {i j : Fin n} (hij : (j : ℕ) = i + 1)
    (ha : ∀ x, x ≠ 0 → S.a x = S'.a x)
    (hc : ∀ x : ℤ, 2 ≤ x.natAbs → S'.c x * φ x = S.c x * φ (-x)) (f : SYT μ n → R) :
    gen μ S' i j (fun T => scale φ T.1 * f T) = fun T => scale φ T.1 * gen μ S i j f T := by
  funext T
  simp only [gen]
  rw [ha _ (T.2.rho_ne_zero hij)]
  split_ifs with h
  · obtain ⟨r, h1, h2⟩ := exists_scale_eq φ T.1 hij
    obtain ⟨-, -, h3, h4⟩ := SeminormalBridge.rho_ne_of_isStd_swap T.2 hij h
    have h5 := hc (-rho T.1 i j) (by have := T.2.rho_ne_zero hij; omega)
    rw [neg_neg] at h5
    rw [h1, h2]
    linear_combination (r * f ⟨_, h⟩) * h5
  · ring

/-- The rescaling by units, as a linear equivalence. -/
noncomputable def scaleEquiv (φ : ℤ → R) (hφ : ∀ x, IsUnit (φ x)) :
    (SYT μ n → R) ≃ₗ[R] (SYT μ n → R) :=
  LinearEquiv.piCongrRight fun T : SYT μ n => LinearEquiv.smulOfUnit
    (Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one fun _ _ => hφ _ :
      IsUnit (scale φ T.1)).unit

theorem scaleEquiv_apply (φ : ℤ → R) (hφ : ∀ x, IsUnit (φ x)) (f : SYT μ n → R) :
    scaleEquiv φ hφ f = fun T => scale φ T.1 * f T := rfl

/-- The factor that takes the coupling `c` to `c'`. -/
def pairScale (c c' : ℤ → R) (x : ℤ) : R :=
  if 2 ≤ x then c x else if x ≤ -2 then c' (-x) else 1

/-! ## Every coupling gives the same irreducible representation -/

section Main

variable (D : SeminormalData R) (hq2 : GenericUnits D.q)

include hq2 in
theorem isUnit_pairScale (x : ℤ) :
    IsUnit (pairScale D.c (SeminormalBridge.seminormalRepData D.q D.qi D.q_mul_qi hq2).c x) := by
  unfold pairScale
  split_ifs with h h'
  · exact D.isUnit_c hq2 (by omega)
  · exact (SeminormalBridge.seminormalRepData D.q D.qi D.q_mul_qi hq2).isUnit_c hq2 (by omega)
  · exact isUnit_one

/-- **The seminormal form of any coupling is `seminormalRepEndOf` in another basis.** -/
theorem seminormalRepEndOf_eq_conj_seminormalRep (m : ℕ) (hN : μ.cells.card = m + 1) :
    seminormalRepEndOf D.q D.qi D.q_mul_qi hq2 m hN
      = (((scaleEquiv _ (isUnit_pairScale D hq2)).trans (LinearEquiv.funCongrLeft R R
          (SeminormalBridge.sytEquivFilling hN))).conjAlgEquiv R).toAlgHom.comp (seminormalRep D μ m) := by
  set D' := SeminormalBridge.seminormalRepData D.q D.qi D.q_mul_qi hq2 with hD'
  have key : seminormalRep D' μ m
      = ((scaleEquiv _ (isUnit_pairScale D hq2)).conjAlgEquiv R).toAlgHom.comp
          (seminormalRep D μ m) := by
    refine Hecke.hom_ext R D.q D.qi m fun i => ?_
    have h1 := seminormalRep_σ D' μ m i
    have h2 := seminormalRep_σ D μ m i
    rw [AlgHom.comp_apply, h2]
    refine Eq.trans h1 (LinearMap.ext fun f => ?_)
    obtain ⟨g, rfl⟩ := (scaleEquiv _ (isUnit_pairScale D hq2)).surjective f
    change gen μ D' i.castSucc i.succ _ = (scaleEquiv _ (isUnit_pairScale D hq2))
      (genLin D μ m i ((scaleEquiv _ (isUnit_pairScale D hq2)).symm _))
    rw [LinearEquiv.symm_apply_apply, scaleEquiv_apply, scaleEquiv_apply]
    refine gen_scale D.toSeminormalScalars D'.toSeminormalScalars (by simp) (fun x hx => ?_)
      (fun x hx => ?_) g
    · exact (D.a_eq hq2 hx).trans (D'.a_eq hq2 hx).symm
    · have e1 := D.c_mul x (by omega)
      have e2 := D'.c_mul x (by omega)
      rw [D.a_eq hq2 (by omega), D.a_eq hq2 (by omega)] at e1
      rw [D'.a_eq hq2 (by omega), D'.a_eq hq2 (by omega)] at e2
      unfold pairScale
      rcases le_or_gt 2 x with h | h
      · rw [if_pos h, if_neg (by omega), if_pos (by omega), neg_neg, mul_comm]
      · rw [if_neg (by omega), if_pos (by omega), if_pos (by omega)]
        exact e2.trans e1.symm
  rw [SeminormalBridge.seminormalRepEndOf_eq_conj]
  erw [key]
  rfl

include hq2 in
/-- **Irreducibility, for every coupling and every shape.** The representation is onto the
endomorphisms of the free module on the standard tableaux. -/
theorem seminormalRep_surjective (μ : YoungDiagram) (m : ℕ) :
    Function.Surjective (seminormalRep D μ m) := by
  by_cases hN : μ.cells.card = m + 1
  · intro f
    set E := ((scaleEquiv _ (isUnit_pairScale D hq2)).trans (LinearEquiv.funCongrLeft R R
      (SeminormalBridge.sytEquivFilling hN))).conjAlgEquiv R
    obtain ⟨x, hx⟩ := seminormalRepEndOf_surjective D.q D.qi D.q_mul_qi hq2 m hN (E f)
    rw [seminormalRepEndOf_eq_conj_seminormalRep D hq2 m hN] at hx
    exact ⟨x, E.injective hx⟩
  · have : IsEmpty (SYT μ (m + 1)) := ⟨fun T => hN (by
      have := Fintype.card_of_bijective T.2.bijective
      simpa using this.symm)⟩
    exact fun f => ⟨0, Subsingleton.elim _ _⟩

/-- **Hoefsmit's form is irreducible**: with `c_ρ = q⁻¹ + a_ρ`, every endomorphism of the free
module on the standard tableaux comes from the Hecke algebra. -/
theorem hoefsmitRep_surjective (q : Rˣ) (hq2 : GenericUnits (q : R)) {d : ℤ → R}
    (hd : ∀ x : ℤ, x ≠ 0 → (qpow2 q x - 1) * d x = 1) (μ : YoungDiagram) (m : ℕ) :
    Function.Surjective (hoefsmitRep μ m q hd) :=
  seminormalRep_surjective (hoefsmitData q hd) hq2 μ m

/-- **The character does not depend on the coupling**: it is the character of shape `μ`. -/
theorem trace_seminormalRep (m : ℕ) (hN : μ.cells.card = m + 1) (x : Hecke R D.q D.qi m) :
    LinearMap.trace R _ (seminormalRep D μ m x)
      = LinearMap.trace R _ (seminormalRepEndOf D.q D.qi D.q_mul_qi hq2 m hN x) := by
  rw [seminormalRepEndOf_eq_conj_seminormalRep D hq2 m hN]
  exact (LinearMap.trace_conj' _ _).symm

end Main

/-! ## Over the rational functions -/

/-- Over `ℚ(q)` the parameter `q` is generic. -/
theorem genericUnits_X : GenericUnits (RatFunc.X : RatFunc ℚ) := fun m hm => by
  rw [rzpow_eq_units (isUnit_iff_ne_zero.2 RatFunc.X_ne_zero), Units.val_zpow_eq_zpow_val]
  exact isUnit_iff_ne_zero.2 (sub_ne_zero.2 (SeminormalRationalField.X_zpow_ne_one hm).symm)

/-- **Hoefsmit's representation over `ℚ(q)` is irreducible, for every shape.** -/
theorem ratData_surjective (μ : YoungDiagram) (m : ℕ) :
    Function.Surjective (seminormalRep SeminormalRationalField.ratData μ m) :=
  seminormalRep_surjective _ genericUnits_X μ m

end QOU.BraidKnot.SeminormalGeneral
