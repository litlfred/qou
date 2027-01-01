import MathlibExt.LineBaseChange
import MathlibExt.PlaneLines

/-!
# Diagonal matrices and one line in a plane

Let `R` be a commutative ring, `x` the line spanned by `(1, 0)` in `R²`, and `C_n` the alternating chains on `n`
lines in general position in `R²`.

* `PlaneTorus.torus`: the diagonal matrices `Rˣ × Rˣ → GL₂(R)`.
* `PlaneTorus.torusClass`: the map `H_q(Rˣ × Rˣ; k) → H_q(GL₂(R); C_1)`, `1 ↦ x`.
* `PlaneTorus.exists_torusClass`: let `S` be a commutative ring and let `w ∈ H_q(GL₂(S); C_1)`. There is a class
  `t ∈ H_q(Sˣ × Sˣ; k)` such that for each homomorphism `S → R` to a ring with many units the image of `w` in
  `H_q(GL₂(R); C_1)` is the class of the image of `t`.
* `PlaneTorus.torusClass_swap`: the class of `t` and of `t` with the two factors exchanged differ by a boundary.
-/

open CategoryTheory AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration LineStabilizer
  LineHomology LineDetection LineBaseChange
open scoped Pointwise

universe u

namespace PlaneTorus

local notation "GL" => LinearMap.GeneralLinearGroup

variable (R : Type u) [CommRing R]

noncomputable section

/-- The first basis vector. -/
def e₀ : Fin 2 → R := Pi.single 0 1

/-- The second basis vector. -/
def e₁ : Fin 2 → R := Pi.single 1 1

variable {R} in
theorem eq_add (v : Fin 2 → R) : v = v 0 • e₀ R + v 1 • e₁ R := funext fun i => by
  change v i = v 0 * (Pi.single 0 1 : Fin 2 → R) i + v 1 * (Pi.single 1 1 : Fin 2 → R) i
  fin_cases i
  · change v 0 = v 0 * 1 + v 1 * 0
    rw [mul_one, mul_zero, add_zero]
  · change v 1 = v 0 * 0 + v 1 * 1
    rw [mul_one, mul_zero, zero_add]

/-- **The diagonal matrices.** -/
def torus : Rˣ × Rˣ →* GL R (Fin 2 → R) := MonoidHom.toHomUnits
  { toFun t :=
      { toFun := fun v => ![t.1 * v 0, t.2 * v 1]
        map_add' := fun v w => funext fun i => by fin_cases i <;> exact mul_add _ _ _
        map_smul' := fun c v => funext fun i => by fin_cases i <;> exact mul_left_comm _ _ _ }
    map_one' := LinearMap.ext fun v => funext fun i => by fin_cases i <;> exact one_mul _
    map_mul' := fun s t => LinearMap.ext fun v => funext fun i => by fin_cases i <;> exact mul_assoc _ _ _ }

variable {R} in
theorem torus_smul (t : Rˣ × Rˣ) (v : Fin 2 → R) : torus R t • v = ![t.1 * v 0, t.2 * v 1] := rfl

/-- The configuration of the line spanned by the first basis vector. -/
def line : Fin 1 → Submodule R (Fin 2 → R) := fun _ => R ∙ e₀ R

/-- A decomposition of the plane. -/
def planeEquiv : ((Fin 1 → R) × R) ≃ₗ[R] (Fin 2 → R) where
  toFun x := ![x.1 0, x.2]
  invFun v := (fun _ => v 0, v 1)
  map_add' x y := funext fun i => by fin_cases i <;> rfl
  map_smul' c x := funext fun i => by fin_cases i <;> rfl
  left_inv x := Prod.ext (funext fun i => by fin_cases i; rfl) rfl
  right_inv v := funext fun i => by fin_cases i <;> rfl

theorem frame_planeEquiv : frame (planeEquiv R) = line R := funext fun i => by
  refine congrArg (R ∙ ·) (funext fun j => ?_)
  fin_cases i; fin_cases j <;> rfl

theorem line_mem : line R ∈ (lines R (Fin 2 → R) 2).S 1 := by
  have h := span_basis_mem (Pi.basisFun R (Fin 2)) (⟨fun _ => 0, fun _ _ _ => Subsingleton.elim _ _⟩ : Fin 1 ↪ Fin 2)
  have e : line R = fun _ => R ∙ (Pi.basisFun R (Fin 2)) 0 := funext fun _ => by rw [Pi.basisFun_apply]; rfl
  rw [e]; exact h

/-- The stabiliser of the line. -/
abbrev Stab : Subgroup (GL R (Fin 2 → R)) := MulAction.stabilizer _ (line R)

variable {R}

theorem smul_e₀ (g : Stab R) : g.1 • e₀ R = (g.1 • e₀ R) 0 • e₀ R := by
  have h : g.1 • e₀ R ∈ R ∙ e₀ R := by
    have h' := congrFun (show g.1 • line R = line R from g.2) 0
    rw [← show g.1 • (R ∙ e₀ R) = R ∙ e₀ R from h']
    exact smul_mem_pointwise_smul _ _ _ (mem_span_singleton_self _)
  obtain ⟨r, hr⟩ := mem_span_singleton.1 h
  rw [← hr]
  refine congrArg (· • e₀ R) ?_
  exact (mul_one r).symm

theorem smul_apply_one (g : Stab R) (v : Fin 2 → R) : (g.1 • v) 1 = (g.1 • e₁ R) 1 * v 1 := by
  conv_lhs => rw [eq_add v, smul_add, smul_comm g.1 (v 0), smul_comm g.1 (v 1), smul_e₀]
  change v 0 * ((g.1 • e₀ R) 0 * 0) + v 1 * (g.1 • e₁ R) 1 = _
  rw [mul_zero, mul_zero, zero_add, mul_comm]

variable (R) in
/-- The diagonal entries of a matrix that fixes the line. -/
def entries : Stab R →* Rˣ × Rˣ :=
  (MonoidHom.toHomUnits
    { toFun := fun g => (g.1 • e₀ R) 0
      map_one' := congrFun (one_smul _ (e₀ R)) 0
      map_mul' := fun g h => by
        change ((g.1 * h.1) • e₀ R) 0 = _
        conv_lhs => rw [mul_smul, smul_e₀ h, smul_comm]
        exact mul_comm ((h.1 • e₀ R) 0) ((g.1 • e₀ R) 0) }).prod
  (MonoidHom.toHomUnits
    { toFun := fun g => (g.1 • e₁ R) 1
      map_one' := congrFun (one_smul _ (e₁ R)) 1
      map_mul' := fun g h => by
        change ((g.1 * h.1) • e₁ R) 1 = _
        rw [mul_smul, smul_apply_one] })

theorem torus_smul_line (t : Rˣ × Rˣ) : torus R t • line R = line R := funext fun i => by
  rw [Pi.smul_apply, line, smul_span_singleton]
  have : torus R t • e₀ R = t.1 • e₀ R := funext fun j => by
    fin_cases j
    · rfl
    · exact (mul_zero _).trans (mul_zero (t.1 : R)).symm
  rw [this]
  exact span_singleton_group_smul_eq R _ _

variable (R) in
/-- The diagonal matrices in the stabiliser. -/
def torusStab : Rˣ × Rˣ →* Stab R := (torus R).codRestrict _ torus_smul_line

theorem entries_torusStab (t : Rˣ × Rˣ) : entries R (torusStab R t) = t :=
  Prod.ext (Units.ext (mul_one (t.1 : R))) (Units.ext (mul_one (t.2 : R)))

variable (k : Type u) [CommRing k] [Algebra ℚ k]

/-- For a ring with many units the homology of the stabiliser is the homology of the diagonal matrices. -/
theorem torusStab_entries [ManyUnits R] [DecidableEq R] [DecidableEq (R →ₗ[R] (Fin 1 → R))] [DecidableEq (GL R R)]
    (q : ℕ) (z : groupHomology (Rep.trivial k (Stab R) k) q) :
    homologyMap k (torusStab R) q (homologyMap k (entries R) q z) = z := by
  have hs : Function.Surjective (homologyMap k (torusStab R) q) := by
    let j : Para R R 1 →* Stab R := ((paraE (planeEquiv R)).codRestrict (Stab R) fun p => by
      change _ • line R = line R
      rw [← frame_planeEquiv]; exact paraE_smul_frame _ p)
    have hj : Function.Bijective j := by
      constructor
      · intro p p' h
        exact para_injective ((LinearMap.GeneralLinearGroup.congrLinearEquiv (planeEquiv R)).injective
          (congrArg Subtype.val h))
      · rintro ⟨g, hg⟩
        obtain ⟨p, hp⟩ := exists_paraE_eq (planeEquiv R) g (by rw [frame_planeEquiv]; exact hg)
        exact ⟨p, Subtype.ext hp⟩
    let i : Rˣ × Rˣ →* (Fin 1 → Rˣ) × GL R R :=
      { toFun := fun t => (fun _ => t.1, scalar R R t.2)
        map_one' := Prod.ext rfl (map_one _)
        map_mul' := fun s t => Prod.ext rfl (map_mul _ _ _) }
    have hi : Function.Bijective i := by
      constructor
      · intro s t h
        refine Prod.ext (congrFun (congrArg Prod.fst h) 0) (Units.ext ?_)
        have h' := congrArg (fun g : GL R R => g • (1 : R)) (congrArg Prod.snd h)
        exact (mul_one _).symm.trans (h'.trans (mul_one _))
      · rintro ⟨a, g⟩
        have key (g : GL R R) (v : R) : g • v = (g • (1 : R)) * v := by
          conv_lhs => rw [← mul_one v, ← smul_eq_mul, smul_comm, smul_eq_mul, mul_comm]
        have h (g : GL R R) : (g • (1 : R)) * (g⁻¹ • (1 : R)) = 1 := by rw [← key, smul_inv_smul]
        refine ⟨(a 0, ⟨_, _, h g, (mul_comm _ _).trans (h g)⟩), Prod.ext (funext fun l => ?_)
          (Units.ext (LinearMap.ext fun v => (key g v).symm))⟩
        exact congrArg a (Subsingleton.elim _ _)
    have e : torusStab R = (j.comp SemidirectProduct.inr).comp i := MonoidHom.ext fun t => Subtype.ext
      (Units.ext (LinearMap.ext fun v => by
        have h := congrArg (fun g : GL R (Fin 2 → R) => g • planeEquiv R ((planeEquiv R).symm v)) (paraE_inr (planeEquiv R) (i t))
        refine Eq.symm (Eq.trans ?_ (h.trans (levi_smul _ _ _)))
        rw [LinearEquiv.apply_symm_apply]
        rfl))
    intro y
    obtain ⟨y, rfl⟩ := (homologyMap_equiv_bijective k (MulEquiv.ofBijective _ hj) q).2 y
    obtain ⟨y, rfl⟩ := (inr_bijective k q).2 y
    obtain ⟨y, rfl⟩ := (homologyMap_equiv_bijective k (MulEquiv.ofBijective _ hi) q).2 y
    exact ⟨y, by rw [e, homologyMap_comp, homologyMap_comp]; rfl⟩
  obtain ⟨t, rfl⟩ := hs z
  rw [← homologyMap_comp k (torusStab R) (entries R), show (entries R).comp (torusStab R) = MonoidHom.id _ from
    MonoidHom.ext entries_torusStab, homologyMap_id']

/-- **The class of the line**, on the homology of the diagonal matrices. -/
def torusClass (q : ℕ) : groupHomology (Rep.trivial k (Rˣ × Rˣ) k) q →ₗ[k]
    groupHomology ((lines R (Fin 2 → R) 2).C k 1) q :=
  classOf k (torus R) q (line_mem R) torus_smul_line

/-- The homomorphism on the units. -/
def unitsMap {S : Type u} [CommRing S] (φ : S →+* R) : Sˣ × Sˣ →* Rˣ × Rˣ :=
  (Units.map φ.toMonoidHom).prodMap (Units.map φ.toMonoidHom)

theorem push_line {S : Type u} [CommRing S] (φ : S →+* R) : push φ ∘ line S = line R := funext fun _ => by
  refine (push_span φ _).trans (congrArg (R ∙ ·) ?_)
  exact vecMap_single φ 0

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **The class of a line comes from the diagonal matrices** after a change of the base ring. -/
theorem exists_torusClass {S : Type u} [CommRing S] [DecidableEq (GL S (Fin 2 → S))] (q : ℕ)
    (w : groupHomology ((lines S (Fin 2 → S) 2).C k 1) q) : ∃ t : groupHomology (Rep.trivial k (Sˣ × Sˣ) k) q,
      ∀ {R : Type u} [CommRing R] [ManyUnits R] [DecidableEq R] [DecidableEq (R →ₗ[R] (Fin 1 → R))]
        [DecidableEq (GL R R)] (φ : S →+* R),
        (groupHomology.map (linesMap φ 2).hom ((linesMap φ 2).C k 1) q).hom w =
          torusClass k q (homologyMap k (unitsMap φ) q t) := by
  obtain ⟨z, rfl⟩ := classOf_surjective k (Stab S).subtype q (PlaneLines.isUnit_natCast (Nat.factorial_ne_zero _))
    (line_mem S) (fun s => s.2) (fun y hy => exists_smul_eq (by norm_num) (line_mem S) hy) (fun H hH hH' => by
      have hb : Function.Bijective ((Stab S).subtype.codRestrict H hH) :=
        ⟨fun a b h => Subtype.ext (congrArg (fun x : H => (x : GL S (Fin 2 → S))) h), fun g => ⟨⟨g.1, (hH' _).1 g.2⟩, rfl⟩⟩
      exact (homologyMap_equiv_bijective k (MulEquiv.ofBijective _ hb) q).2) w
  refine ⟨homologyMap k (entries S) q z, fun {R} _ _ _ _ _ φ => ?_⟩
  have hs (s : Stab S) : ((linesMap φ 2).hom.comp (Stab S).subtype) s • line R = line R := by
    have h := (linesMap φ 2).pt_smul s.1 (line S 0)
    funext i
    rw [← push_line φ]
    exact h.symm.trans (congrArg (push φ) (congrFun s.2 0))
  let m : Stab S →* Stab R := ((linesMap φ 2).hom.comp (Stab S).subtype).codRestrict _ hs
  have hm : (entries R).comp m = (unitsMap φ).comp (entries S) := by
    have hv (g : GL S (Fin 2 → S)) (i : Fin 2) : mapGL φ 2 g • (Pi.single i 1 : Fin 2 → R) =
        vecMap φ (g • (Pi.single i 1 : Fin 2 → S)) := by rw [← mapGL_smul, vecMap_single]
    exact MonoidHom.ext fun s => Prod.ext (Units.ext (congrFun (hv s.1 0) 0)) (Units.ext (congrFun (hv s.1 1) 1))
  have hs' (s : Stab S) : ((linesMap φ 2).hom.comp (Stab S).subtype) s • (push φ ∘ line S) = push φ ∘ line S := by
    rw [push_line]; exact hs s
  refine (Map.chains_classOf k (linesMap φ 2) (Stab S).subtype q (line_mem S) (fun s => s.2) hs' z).trans ?_
  refine (classOf_congr k q rfl (push_line φ) _ hs' z).trans ?_
  have e₁ := classOf_comp k (Stab R).subtype q m (line_mem R) (fun s => s.2) z
  refine e₁.symm.trans ?_
  rw [← torusStab_entries k q (homologyMap k m q z), ← homologyMap_comp k m (entries R), hm, homologyMap_comp, classOf_comp]
  rfl

section Swap

variable (R)

/-- The exchange of the two coordinates. -/
def swapGL : GL R (Fin 2 → R) :=
  LinearMap.GeneralLinearGroup.ofLinearEquiv (LinearEquiv.funCongrLeft R R (Equiv.swap 0 1))

/-- The two coordinate lines. -/
def twoLines : Fin 2 → Submodule R (Fin 2 → R) := fun i => R ∙ (Pi.single i 1 : Fin 2 → R)

theorem twoLines_mem : twoLines R ∈ (lines R (Fin 2 → R) 2).S 2 := by
  have h := span_basis_mem (Pi.basisFun R (Fin 2)) (Function.Embedding.refl (Fin 2))
  have e : twoLines R = fun i => R ∙ (Pi.basisFun R (Fin 2)) i := funext fun _ => by rw [Pi.basisFun_apply]; rfl
  rw [e]; exact h

variable {R}

theorem torus_smul_twoLines (t : Rˣ × Rˣ) : torus R t • twoLines R = twoLines R := funext fun i => by
  rw [Pi.smul_apply, twoLines, smul_span_singleton]
  have : torus R t • (Pi.single i 1 : Fin 2 → R) = (![t.1, t.2] i) • (Pi.single i 1 : Fin 2 → R) := funext fun j => by
    fin_cases i <;> fin_cases j
    · rfl
    · exact (mul_zero _).trans (mul_zero _).symm
    · exact (mul_zero _).trans (mul_zero _).symm
    · rfl
  rw [this]
  exact span_singleton_group_smul_eq R _ _

omit [Algebra ℚ k] in
/-- **The exchange of the factors** changes the class of a line by a boundary. -/
theorem torusClass_swap [DecidableEq (GL R (Fin 2 → R))] (q : ℕ) (z : groupHomology (Rep.trivial k (Rˣ × Rˣ) k) q) :
    torusClass k q (homologyMap k (MulEquiv.prodComm (M := Rˣ) (N := Rˣ)).toMonoidHom q z) - torusClass k q z =
      hmap ((lines R (Fin 2 → R) 2).toZ k 1 ≫ (lines R (Fin 2 → R) 2).incl k 1) q
        (classOf k (torus R) q (twoLines_mem R) torus_smul_twoLines z) := by
  have hf (i : Fin 2) (t) : torus R t • (twoLines R ∘ i.succAbove) = twoLines R ∘ i.succAbove := by
    conv_rhs => rw [← torus_smul_twoLines t]
    rfl
  have h₁ : twoLines R ∘ (1 : Fin 2).succAbove = line R := funext fun i => by fin_cases i; rfl
  have h₀ : twoLines R ∘ (0 : Fin 2).succAbove = swapGL R • line R := funext fun i => by
    rw [Pi.smul_apply, line, smul_span_singleton]
    refine congrArg (R ∙ ·) (funext fun j => ?_)
    fin_cases i; fin_cases j <;> rfl
  have hc : (MulAut.conj (swapGL R)).toMonoidHom.comp ((torus R).comp (MulEquiv.prodComm (M := Rˣ) (N := Rˣ)).toMonoidHom) =
      torus R := MonoidHom.ext fun t => by
    change swapGL R * torus R (t.2, t.1) * (swapGL R)⁻¹ = torus R t
    rw [mul_inv_eq_iff_eq_mul]
    exact Units.ext (LinearMap.ext fun v => funext fun j => by fin_cases j <;> rfl)
  rw [bd_classOf k (torus R) q (twoLines_mem R) torus_smul_twoLines hf, Fin.sum_univ_two, Fin.val_zero, Fin.val_one,
    pow_zero, pow_one, one_smul, neg_smul, one_smul, ← sub_eq_add_neg, torusClass, classOf_comp]
  have hx (t) : ((torus R).comp (MulEquiv.prodComm (M := Rˣ) (N := Rˣ)).toMonoidHom) t • line R = line R :=
    torus_smul_line _
  have h' (t) : ((MulAut.conj (swapGL R)).toMonoidHom.comp ((torus R).comp
      (MulEquiv.prodComm (M := Rˣ) (N := Rˣ)).toMonoidHom)) t • swapGL R • line R = swapGL R • line R := by
    rw [hc, ← h₀]; exact hf 0 t
  refine congrArg₂ (· - ·) ?_ (classOf_congr k q rfl h₁ _ _ z).symm
  refine (classOf_smul k _ q (swapGL R) (line_mem R) hx h' z).symm.trans ?_
  exact (classOf_congr k q hc h₀.symm _ h' z)

end Swap

end

end PlaneTorus
