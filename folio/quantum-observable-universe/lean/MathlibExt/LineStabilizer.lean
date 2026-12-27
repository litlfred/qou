import MathlibExt.CentralKillSemidirect
import MathlibExt.LineConfiguration

/-!
# The stabiliser of lines

Let `E = Rⁿ ⊕ E'`. The stabiliser in `GL(E)` of the `n` coordinate lines is the semidirect product of
`Hom(E', Rⁿ)` with the group of block diagonal automorphisms `(Rˣ)ⁿ × GL(E')`.

* `LineStabilizer.block`: the homomorphism `(Rˣ)ⁿ × GL(E') → GL(E)`.
* `LineStabilizer.block_bijective`: if `R` has many units, then it is bijective on homology onto the
  stabiliser of the lines, over a ring `k` for which chains split.
-/

open AlternatingChains Submodule Module groupHomology KTheory
open scoped Pointwise

universe u

namespace LineStabilizer

variable {R E' : Type u} [CommRing R] [AddCommGroup E'] [Module R E'] {n : ℕ}

local notation "GL" => LinearMap.GeneralLinearGroup

/-- A unipotent block. -/
def uni : Multiplicative (E' →ₗ[R] (Fin n → R)) →* GL R ((Fin n → R) × E') where
  toFun φ := LinearMap.GeneralLinearGroup.ofLinearEquiv
    { toFun := fun x => (x.1 + φ.toAdd x.2, x.2)
      invFun := fun x => (x.1 - φ.toAdd x.2, x.2)
      map_add' := fun x y => Prod.ext (by
        change x.1 + y.1 + φ.toAdd (x.2 + y.2) = x.1 + φ.toAdd x.2 + (y.1 + φ.toAdd y.2)
        rw [map_add]; abel) rfl
      map_smul' := fun c x => Prod.ext (by
        change c • x.1 + φ.toAdd (c • x.2) = c • (x.1 + φ.toAdd x.2)
        rw [map_smul, smul_add]) rfl
      left_inv := fun x => Prod.ext (add_sub_cancel_right _ _) rfl
      right_inv := fun x => Prod.ext (sub_add_cancel _ _) rfl }
  map_one' := Units.ext (LinearMap.ext fun x => Prod.ext (add_zero _) rfl)
  map_mul' φ ψ := Units.ext (LinearMap.ext fun x => Prod.ext (by
    change x.1 + (φ.toAdd x.2 + ψ.toAdd x.2) = x.1 + ψ.toAdd x.2 + φ.toAdd x.2
    abel) rfl)

theorem uni_smul (φ : Multiplicative (E' →ₗ[R] (Fin n → R))) (x : (Fin n → R) × E') :
    uni φ • x = (x.1 + φ.toAdd x.2, x.2) := rfl

/-- A diagonal block and an automorphism of the complement. -/
def diag : (Fin n → Rˣ) × GL R E' →* GL R ((Fin n → R) × E') where
  toFun l := LinearMap.GeneralLinearGroup.ofLinearEquiv
    { toFun := fun x => (fun i => l.1 i * x.1 i, l.2 • x.2)
      invFun := fun x => (fun i => ((l.1 i)⁻¹ : Rˣ) * x.1 i, l.2⁻¹ • x.2)
      map_add' := fun _ _ => Prod.ext (funext fun _ => mul_add _ _ _) (smul_add _ _ _)
      map_smul' := fun _ _ => Prod.ext (funext fun _ => mul_left_comm _ _ _) (smul_comm _ _ _)
      left_inv := fun _ => Prod.ext (funext fun _ => Units.inv_mul_cancel_left _ _) (inv_smul_smul _ _)
      right_inv := fun _ => Prod.ext (funext fun _ => Units.mul_inv_cancel_left _ _) (smul_inv_smul _ _) }
  map_one' := Units.ext (LinearMap.ext fun _ => Prod.ext (funext fun _ => one_mul _) (one_smul _ _))
  map_mul' _ _ := Units.ext (LinearMap.ext fun _ => Prod.ext (funext fun _ => mul_assoc _ _ _) (mul_smul _ _ _))

theorem diag_smul (l : (Fin n → Rˣ) × GL R E') (x : (Fin n → R) × E') :
    diag l • x = (fun i => l.1 i * x.1 i, l.2 • x.2) := rfl

/-- The action of the diagonal blocks on the unipotent blocks. -/
def act : (Fin n → Rˣ) × GL R E' →* MulAut (Multiplicative (E' →ₗ[R] (Fin n → R))) where
  toFun l :=
    { toFun := fun φ => .ofAdd (LinearMap.pi fun i => (l.1 i : R) •
        (LinearMap.proj i ∘ₗ φ.toAdd ∘ₗ (l.2⁻¹ : GL R E').val))
      invFun := fun φ => .ofAdd (LinearMap.pi fun i => ((l.1 i)⁻¹ : Rˣ).val •
        (LinearMap.proj i ∘ₗ φ.toAdd ∘ₗ l.2.val))
      left_inv := fun φ => LinearMap.ext fun x => funext fun i => by
        change ((l.1 i)⁻¹ : Rˣ).val * ((l.1 i).val * φ.toAdd (l.2⁻¹ • l.2 • x) i) = φ.toAdd x i
        rw [Units.inv_mul_cancel_left, inv_smul_smul]
      right_inv := fun φ => LinearMap.ext fun x => funext fun i => by
        change (l.1 i).val * (((l.1 i)⁻¹ : Rˣ).val * φ.toAdd (l.2 • l.2⁻¹ • x) i) = φ.toAdd x i
        rw [Units.mul_inv_cancel_left, smul_inv_smul]
      map_mul' := fun _ _ => LinearMap.ext fun _ => funext fun _ => mul_add _ _ _ }
  map_one' := MulEquiv.ext fun φ => LinearMap.ext fun x => funext fun i => by
    change (1 : R) * φ.toAdd ((1 : GL R E')⁻¹ • x) i = φ.toAdd x i
    rw [one_mul, inv_one, one_smul]
  map_mul' l m := MulEquiv.ext fun φ => LinearMap.ext fun x => funext fun i => by
    change (l.1 i * m.1 i : Rˣ).val * φ.toAdd ((l.2 * m.2)⁻¹ • x) i =
      (l.1 i).val * ((m.1 i).val * φ.toAdd (m.2⁻¹ • l.2⁻¹ • x) i)
    rw [Units.val_mul, mul_assoc, mul_inv_rev, mul_smul]

theorem act_apply (l : (Fin n → Rˣ) × GL R E') (φ : Multiplicative (E' →ₗ[R] (Fin n → R))) (x : E') (i : Fin n) :
    (act l φ).toAdd x i = l.1 i * φ.toAdd (l.2⁻¹ • x) i := rfl

/-- The stabiliser of the coordinate lines, as a group of block matrices. -/
abbrev Para (R E' : Type u) [CommRing R] [AddCommGroup E'] [Module R E'] (n : ℕ) : Type u :=
  Multiplicative (E' →ₗ[R] (Fin n → R)) ⋊[act] ((Fin n → Rˣ) × GL R E')

/-- The block matrices in `GL(Rⁿ ⊕ E')`. -/
def para : Para R E' n →* GL R ((Fin n → R) × E') :=
  SemidirectProduct.lift uni diag fun l => MonoidHom.ext fun φ => Units.ext (LinearMap.ext fun x => by
    change uni (act l φ) • x = diag l • uni φ • diag l⁻¹ • x
    rw [diag_smul, uni_smul, uni_smul, diag_smul]
    refine Prod.ext (funext fun i => ?_) (smul_inv_smul _ _).symm
    change x.1 i + l.1 i * φ.toAdd (l.2⁻¹ • x.2) i =
      l.1 i * (((l.1 i)⁻¹ : Rˣ).val * x.1 i + φ.toAdd (l.2⁻¹ • x.2) i)
    rw [mul_add, Units.mul_inv_cancel_left])

theorem para_smul (p : Para R E' n) (x : (Fin n → R) × E') :
    para p • x = (fun i => p.right.1 i * x.1 i + p.left.toAdd (p.right.2 • x.2) i, p.right.2 • x.2) := rfl

/-- The coordinate line `i`. -/
def coordLine (R E' : Type u) [CommRing R] [AddCommGroup E'] [Module R E'] {n : ℕ} (i : Fin n) :
    Submodule R ((Fin n → R) × E') := R ∙ (Pi.single i 1, 0)

theorem para_smul_coordLine (p : Para R E' n) (i : Fin n) : para p • coordLine R E' i = coordLine R E' i := by
  rw [coordLine, LineConfiguration.smul_span_singleton]
  have : para p • ((Pi.single i 1, 0) : (Fin n → R) × E') = p.right.1 i • (Pi.single i 1, 0) := by
    rw [para_smul]
    refine Prod.ext (funext fun j => ?_) ((smul_zero _).trans (smul_zero _).symm)
    change p.right.1 j * (Pi.single i 1 : Fin n → R) j + p.left.toAdd (p.right.2 • (0 : E')) j =
      p.right.1 i * (Pi.single i 1 : Fin n → R) j
    rw [smul_zero, map_zero, Pi.zero_apply, add_zero]
    by_cases h : j = i
    · rw [h]
    · rw [Pi.single_eq_of_ne h, mul_zero, mul_zero]
  rw [this]
  exact span_singleton_group_smul_eq R _ _

theorem para_injective : Function.Injective (para : Para R E' n →* _) := by
  refine (injective_iff_map_eq_one _).2 fun p hp => ?_
  have h (x : (Fin n → R) × E') : para p • x = x := by rw [hp, one_smul]
  have h₂ : p.right.2 = 1 := Units.ext (LinearMap.ext fun w => congrArg Prod.snd (h (0, w)))
  have h₁ : p.right.1 = 1 := funext fun i => Units.ext (by
    have := congrFun (congrArg Prod.fst (h (Pi.single i 1, 0))) i
    rw [para_smul] at this
    change p.right.1 i * (Pi.single i 1 : Fin n → R) i + p.left.toAdd (p.right.2 • (0 : E')) i =
      (Pi.single i 1 : Fin n → R) i at this
    rwa [smul_zero, map_zero, Pi.zero_apply, add_zero, Pi.single_eq_same, mul_one] at this)
  refine SemidirectProduct.ext (LinearMap.ext fun w => funext fun i => ?_) (Prod.ext h₁ h₂)
  have := congrFun (congrArg Prod.fst (h (0, w))) i
  rw [para_smul] at this
  change p.right.1 i * 0 + p.left.toAdd (p.right.2 • w) i = 0 at this
  rwa [h₂, one_smul, mul_zero, zero_add] at this

variable (R E') in
/-- The coordinate vector `i`. -/
def vec (i : Fin n) : (Fin n → R) × E' := (Pi.single i 1, 0)

theorem exists_smul_vec {g : GL R ((Fin n → R) × E')} {i : Fin n}
    (hg : g • coordLine R E' i = coordLine R E' i) : ∃ r : R, g • vec R E' i = r • vec R E' i := by
  have h : g • vec R E' i ∈ g • coordLine R E' i := smul_mem_pointwise_smul _ _ _ (mem_span_singleton_self _)
  rw [hg] at h
  obtain ⟨r, hr⟩ := mem_span_singleton.1 h
  exact ⟨r, hr.symm⟩

theorem smul_vec_apply (r : R) (i : Fin n) : (r • vec R E' i).1 i = r := by
  change r * (Pi.single i 1 : Fin n → R) i = r
  rw [Pi.single_eq_same, mul_one]

theorem mul_eq_one_of_smul_vec {g : GL R ((Fin n → R) × E')} {i : Fin n} {c d : R}
    (hc : g • vec R E' i = c • vec R E' i) (hd : g⁻¹ • vec R E' i = d • vec R E' i) : c * d = 1 := by
  have h := smul_inv_smul g (vec R E' i)
  rw [hd, smul_comm, hc, smul_smul] at h
  have h' := congrArg (fun x : (Fin n → R) × E' => x.1 i) h
  have h₁ := smul_vec_apply (E' := E') (1 : R) i
  rw [one_smul] at h₁
  change ((d * c) • vec R E' i).1 i = (vec R E' i).1 i at h'
  rw [smul_vec_apply, h₁] at h'
  rwa [mul_comm]

theorem eq_sum_vec (v : Fin n → R) : ((v, 0) : (Fin n → R) × E') = ∑ i, v i • vec R E' i := by
  refine Prod.ext ?_ ?_
  · rw [Prod.fst_sum]
    funext j
    rw [Finset.sum_apply, Finset.sum_eq_single j]
    · exact (smul_vec_apply (E' := E') (v j) j).symm
    · intro i _ hij
      change v i * (Pi.single i 1 : Fin n → R) j = 0
      rw [Pi.single_eq_of_ne hij.symm, mul_zero]
    · exact fun h => absurd (Finset.mem_univ j) h
  · rw [Prod.snd_sum]
    exact (Finset.sum_eq_zero fun i _ => smul_zero _).symm

theorem smul_inl {g : GL R ((Fin n → R) × E')} {c : Fin n → R} (hc : ∀ i, g • vec R E' i = c i • vec R E' i)
    (v : Fin n → R) : g • ((v, 0) : (Fin n → R) × E') = (fun i => c i * v i, 0) := by
  rw [eq_sum_vec, Finset.smul_sum, eq_sum_vec]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [smul_comm, hc, smul_smul, mul_comm]

theorem smul_eq_add {g : GL R ((Fin n → R) × E')} {c : Fin n → R} (hc : ∀ i, g • vec R E' i = c i • vec R E' i)
    (x : (Fin n → R) × E') :
    g • x = (fun i => c i * x.1 i, 0) + g • ((0, x.2) : (Fin n → R) × E') := by
  rw [← smul_inl hc, ← smul_add]
  exact congrArg (g • ·) (Prod.ext (add_zero _).symm (zero_add _).symm)

theorem smul_snd {g : GL R ((Fin n → R) × E')} {c : Fin n → R} (hc : ∀ i, g • vec R E' i = c i • vec R E' i)
    (x : (Fin n → R) × E') : (g • x).2 = (g • ((0, x.2) : (Fin n → R) × E')).2 := by
  rw [smul_eq_add hc]
  exact zero_add _

/-- The lower right block. -/
def lower (g : GL R ((Fin n → R) × E')) : E' →ₗ[R] E' := LinearMap.snd R _ _ ∘ₗ g.val ∘ₗ LinearMap.inr R _ _

theorem lower_apply (g : GL R ((Fin n → R) × E')) (w : E') :
    lower g w = (g • ((0, w) : (Fin n → R) × E')).2 := rfl

theorem lower_comp {g : GL R ((Fin n → R) × E')} {c : Fin n → R} (hc : ∀ i, g • vec R E' i = c i • vec R E' i) :
    lower g ∘ₗ lower g⁻¹ = LinearMap.id := LinearMap.ext fun w => by
  rw [LinearMap.comp_apply, lower_apply, lower_apply, ← smul_snd hc, smul_inv_smul]; rfl

/-- An automorphism that fixes the coordinate lines is a block matrix. -/
theorem exists_para_eq (g : GL R ((Fin n → R) × E')) (hg : ∀ i : Fin n, g • coordLine R E' i = coordLine R E' i) :
    ∃ p : Para R E' n, para p = g := by
  have hg' (i : Fin n) : g⁻¹ • coordLine R E' i = coordLine R E' i := inv_smul_eq_iff.2 (hg i).symm
  choose a ha using fun i => exists_smul_vec (hg i)
  choose b hb using fun i => exists_smul_vec (hg' i)
  have hab (i) : a i * b i = 1 := mul_eq_one_of_smul_vec (ha i) (hb i)
  have hba := lower_comp (g := g⁻¹) hb
  rw [inv_inv] at hba
  let h : GL R E' := ⟨lower g, lower g⁻¹, lower_comp ha, hba⟩
  let u (i : Fin n) : Rˣ := ⟨a i, b i, hab i, (mul_comm _ _).trans (hab i)⟩
  let φ : E' →ₗ[R] (Fin n → R) := LinearMap.fst R _ _ ∘ₗ g.val ∘ₗ LinearMap.inr R _ _ ∘ₗ lower g⁻¹
  refine ⟨⟨.ofAdd φ, (u, h)⟩, Units.ext (LinearMap.ext fun x => ?_)⟩
  have e : φ (h • x.2) = (g • ((0, x.2) : (Fin n → R) × E')).1 := by
    change (g • ((0, h⁻¹ • h • x.2) : (Fin n → R) × E')).1 = _
    rw [inv_smul_smul]
  refine ((para_smul _ x).trans ?_).trans (smul_eq_add ha x).symm
  refine Prod.ext (funext fun i => ?_) (zero_add _).symm
  exact congrArg (a i * x.1 i + ·) (congrFun e i)

/-! ### Homology -/

section Homology

variable (k : Type u) [CommRing k] [SSet.SplitChains k]

/-- **The homology of the group of block matrices** is the homology of the diagonal blocks. -/
theorem inr_bijective [ManyUnits R] [DecidableEq R] [DecidableEq (E' →ₗ[R] (Fin n → R))] [DecidableEq (GL R E')]
    (q : ℕ) :
    Function.Bijective (homologyMap k (SemidirectProduct.inr : _ →* Para R E' n) q) := by
  have : DecidableEq (Multiplicative (E' →ₗ[R] (Fin n → R))) := inferInstanceAs (DecidableEq (E' →ₗ[R] (Fin n → R)))
  obtain ⟨a, ha⟩ := ManyUnits.exists_units R (q + 1)
  let V := E' →ₗ[R] (Fin n → R)
  let f (i : Fin (q + 1)) : Multiplicative V →* Multiplicative V :=
    AddMonoidHom.toMultiplicative (DistribMulAction.toAddMonoidHom V (a i))
  let l (ε : Fin (q + 1) → Bool) : (Fin n → Rˣ) × GL R E' :=
    if h : ∃ i, ε i = true then (fun _ => (ha ε h).unit, 1) else 1
  have hl (ε) (h : ∃ i, ε i = true) : l ε = (fun _ => (ha ε h).unit, 1) := dif_pos h
  have hb := CentralKill.semidirect_bijective k (act (R := R) (E' := E') (n := n)) f l (fun ε h x => by
      rw [hl ε h]
      exact Prod.ext (funext fun i => mul_comm _ _) ((one_mul _).trans (mul_one _).symm))
    (fun ε h φ => LinearMap.ext fun x => funext fun i => by
      rw [hl ε h]
      have e : powProd f ε φ = .ofAdd ((∑ i, if ε i then a i else 0) • φ.toAdd) := by
        rw [powProd, MonoidHom.finset_prod_apply, Finset.sum_smul, ofAdd_sum]
        refine Finset.prod_congr rfl fun i _ => ?_
        split_ifs with hi
        · rfl
        · rw [zero_smul]; rfl
      rw [e]
      change (∑ i, if ε i then a i else 0) * φ.toAdd ((1 : GL R E')⁻¹ • x) i = _
      rw [inv_one, one_smul]; rfl) (Nat.lt_succ_self q)
  have hs : (homologyMap k (SemidirectProduct.rightHom (φ := act (R := R) (E' := E') (n := n))) q) ∘
      homologyMap k SemidirectProduct.inr q = id := funext fun x => by
    rw [Function.comp_apply, ← homologyMap_comp, SemidirectProduct.rightHom_comp_inr, homologyMap_id]; rfl
  refine ⟨Function.LeftInverse.injective (congrFun hs), fun y => ⟨_, hb.1 (congrFun hs _)⟩⟩

end Homology

end LineStabilizer
