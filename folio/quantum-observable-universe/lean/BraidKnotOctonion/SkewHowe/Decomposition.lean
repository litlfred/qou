import BraidKnotOctonion.SkewHowe.Factors

/-!
# The decomposition of the quantum exterior algebra

`degDecomp`: the part of degree `m + 1` of `QExt q n n'` is `⨁_λ V_n(λ) ⊗ V_{n'}(λ')`, the sum over
the partitions `λ` of `m + 1`, with `λ'` the transposed partition. `V_n(λ)` is the part
`tabPart` of `(R^n)^{⊗(m+1)}` of a standard tableau of shape `λ`, and the second factor is that of the
transposed tableau. The decomposition carries the operators of `U_q(sl_n)` to operators of the first
factor (`degDecomp_row`, `degDecomp_rowK`) and those of `U_q(gl_{n'})` to operators of the second
(`degDecomp_col`, `degDecomp_colK`).

**Base ring (§7c).** Every commutative ring in which `q + q⁻¹` and every `1 - q^k`, `k ≠ 0`, are
units.

-- Ref: [cautis-kamnitzer-morrison2014] Theorem 4.2.2 (3).
-/

namespace QOU.SkewHowe

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing MathlibExt.QuantumExterior GenericParameter
open scoped TensorProduct
open MulOpposite QOU.BraidKnot.CentralIdempotentInvolution

variable {R : Type*} [CommRing R] (q : Rˣ) {n n' m : ℕ}

/-! ## The generators commute with the braids -/

theorem moveEnd_mem (μ : Move n) : moveEnd q μ (m + 1) ∈ braidComm q n m := by
  rw [mem_braidComm]
  intro h
  unfold moveEnd
  split_ifs
  · exact (rhoGL_commute_raise _ _ q.inv_mul m μ.succ h).symm
  · exact (rhoGL_commute_lower _ _ q.inv_mul m μ.succ h).symm

theorem cartanEnd_mem (c : Fin n → R) : cartanEnd (n := m + 1) c ∈ braidComm q n m := by
  rw [mem_braidComm]
  exact fun h => (rhoGL_commute_cartan _ _ q.inv_mul m c h).symm

/-! ## Operators on a factor -/

/-- The operator that `g` gives on the part of a tableau. -/
noncomputable def onPart (g : braidComm q n m) {lam : Nat.Partition (m + 1)} (T : Tab lam) :
    Module.End R (tabPart (rhoInv q n m) T) :=
  g.1.restrict fun x hx => by
    obtain ⟨w, rfl⟩ := hx
    exact ⟨g.1 w, (LinearMap.congr_fun ((mem_braidComm q).1 g.2 _) w).symm⟩

theorem partInclusion_onPart (g : braidComm q n m) (g' : braidComm q n' m)
    {lam mu : Nat.Partition (m + 1)} (T : Tab lam) (T' : Tab mu) (x) :
    partInclusion (rhoInv q n m) (rhoInv q n' m) T T'
        (TensorProduct.map (onPart q g T) (onPart q g' T') x)
      = TensorProduct.map g.1 g'.1 (partInclusion (rhoInv q n m) (rhoInv q n' m) T T' x) := by
  rw [partInclusion, ← LinearMap.comp_apply, ← LinearMap.comp_apply, ← TensorProduct.map_comp,
    ← TensorProduct.map_comp]
  rfl

theorem partInclusion_injective {lam mu : Nat.Partition (m + 1)}
    (hq : GenericUnits ((q⁻¹ : Rˣ) : R)) (T : Tab lam) (T' : Tab mu) :
    Function.Injective (partInclusion (rhoInv q n m) (rhoInv q n' m) T T') := by
  have hid : ∀ {d : ℕ} {nu : Nat.Partition (m + 1)} (S : Tab nu),
      (rhoInv q d m (tabIdem _ _ m S)).rangeRestrict ∘ₗ (tabPart (rhoInv q d m) S).subtype
        = LinearMap.id := by
    intro d nu S
    refine LinearMap.ext ?_
    rintro ⟨_, w, rfl⟩
    refine Subtype.ext ?_
    have h : tabIdem ((q⁻¹ : Rˣ) : R) q m S * tabIdem _ _ m S = tabIdem _ _ m S := by
      refine (heckeBlocks _ _ q.inv_mul hq m).injective ?_
      rw [map_mul, heckeBlocks_tabIdem, ← Pi.single_mul, coordUnit_mul]
    change rhoInv q d m _ (rhoInv q d m _ w) = rhoInv q d m _ w
    rw [← Module.End.mul_apply, ← map_mul, h]
  refine Function.LeftInverse.injective
    (g := TensorProduct.map (rhoInv q n m (tabIdem _ _ m T)).rangeRestrict
      (rhoInv q n' m (tabIdem _ _ m T')).rangeRestrict) fun x => ?_
  rw [partInclusion, ← LinearMap.comp_apply, ← TensorProduct.map_comp, hid, hid,
    TensorProduct.map_id]
  rfl

/-! ## The decomposition -/

variable (n n') in
/-- **`Λ_q^{m+1}(R^n ⊗ R^{n'}) ≃ ⨁_λ V_n(λ) ⊗ V_{n'}(λ')`.** -/
noncomputable def degDecomp (hq : GenericUnits ((q⁻¹ : Rˣ) : R))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (T : ∀ lam : Nat.Partition (m + 1), Tab lam) :
    degPart q n n' (m + 1) ≃ₗ[R] ∀ lam,
      tabPart (rhoInv q n m) (T lam) ⊗[R] tabPart (rhoInv q n' m) (tr m (T lam)) :=
  (degEquiv q n n' m h2).symm.trans <|
    (coinvEquiv (rhoInv q n m) (rhoRight q n' m) (heckeSplit q.inv_mul hq T)).trans <|
      LinearEquiv.piCongrRight fun lam => TensorProduct.congr
        (LinearEquiv.ofEq _ _ (by rw [leftPart, heckeSplit_e]))
        (LinearEquiv.ofEq _ _ (by
          rw [rightPart, heckeSplit_e, unop_flavourRight, twist_tabIdem _ _ q.inv_mul m hq, unop_op]))

variable (hq : GenericUnits ((q⁻¹ : Rˣ) : R)) (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)))
  (T : ∀ lam : Nat.Partition (m + 1), Tab lam)

theorem degDecomp_apply (w) (lam : Nat.Partition (m + 1)) :
    partInclusion (rhoInv q n m) (rhoInv q n' m) (T lam) (tr m (T lam))
        (degDecomp q n n' hq h2 T ⟨_, prodMap_mem q w⟩ lam)
      = ofPart (rhoInv q n m) (rhoRight q n' m) (heckeSplit q.inv_mul hq T) lam
          (coPart (rhoInv q n m) (rhoRight q n' m) (heckeSplit q.inv_mul hq T) lam w) := by
  have h : (degEquiv q n n' m h2).symm ⟨_, prodMap_mem q w⟩ = (cobalanced _ _).mkQ w :=
    (LinearEquiv.symm_apply_eq _).2 (Subtype.ext (degEquiv_cl q h2 w).symm)
  rw [ofPart, partInclusion, degDecomp]
  simp only [LinearEquiv.trans_apply, LinearEquiv.piCongrRight_apply, h, coinvEquiv_mk]
  exact map_subtype_congr_ofEq _ _ _

/-- **The decomposition respects operators of the two tensor powers.** -/
theorem degDecomp_map (g : braidComm q n m) (g' : braidComm q n' m) (w)
    (lam : Nat.Partition (m + 1)) :
    degDecomp q n n' hq h2 T ⟨_, prodMap_mem q (TensorProduct.map g.1 g'.1 w)⟩ lam
      = TensorProduct.map (onPart q g (T lam)) (onPart q g' (tr m (T lam)))
          (degDecomp q n n' hq h2 T ⟨_, prodMap_mem q w⟩ lam) := by
  refine partInclusion_injective q hq _ _ ?_
  rw [partInclusion_onPart, degDecomp_apply, degDecomp_apply]
  exact ofPart_coPart_map _ _ _ _ _ _ _ ((mem_braidComm q).1 g.2) ((mem_braidComm_right q).1 g'.2)

theorem onPart_one {lam : Nat.Partition (m + 1)} (T : Tab lam) :
    onPart q (1 : braidComm q n m) T = 1 := rfl

section Generators

variable (a b : degPart q n n' (m + 1)) (lam : Nat.Partition (m + 1))

theorem degDecomp_left (g : braidComm q n m)
    (h : ∀ w, prodMap q n n' (m + 1) w = a →
      prodMap q n n' (m + 1) (TensorProduct.map g.1 1 w) = b) :
    degDecomp q n n' hq h2 T b lam
      = TensorProduct.map (onPart q g (T lam)) 1 (degDecomp q n n' hq h2 T a lam) := by
  obtain ⟨a, w, rfl⟩ := a
  have e : b = ⟨_, prodMap_mem q (TensorProduct.map g.1 (1 : braidComm q n' m).1 w)⟩ :=
    Subtype.ext (h w rfl).symm
  rw [e, degDecomp_map, onPart_one]

theorem degDecomp_right (g : braidComm q n' m)
    (h : ∀ w, prodMap q n n' (m + 1) w = a →
      prodMap q n n' (m + 1) (TensorProduct.map 1 g.1 w) = b) :
    degDecomp q n n' hq h2 T b lam
      = TensorProduct.map 1 (onPart q g (tr m (T lam))) (degDecomp q n n' hq h2 T a lam) := by
  obtain ⟨a, w, rfl⟩ := a
  have e : b = ⟨_, prodMap_mem q (TensorProduct.map (1 : braidComm q n m).1 g.1 w)⟩ :=
    Subtype.ext (h w rfl).symm
  rw [e, degDecomp_map, onPart_one]

/-- `E_i` and `F_i` of `U_q(sl_n)` act on the first factor. -/
theorem degDecomp_row (μ : Move n) (h : (b : QExt q n n') = rowOp μ (a : QExt q n n')) :
    degDecomp q n n' hq h2 T b lam = TensorProduct.map (onPart q ⟨_, moveEnd_mem q μ⟩ (T lam)) 1
      (degDecomp q n n' hq h2 T a lam) :=
  degDecomp_left q hq h2 T a b lam _ fun w hw => by rw [prodMap_move, hw, h]

/-- So do its Cartan operators. -/
theorem degDecomp_rowK (c : Fin n → R) (h : (b : QExt q n n') = rowK c (a : QExt q n n')) :
    degDecomp q n n' hq h2 T b lam = TensorProduct.map (onPart q ⟨_, cartanEnd_mem q c⟩ (T lam)) 1
      (degDecomp q n n' hq h2 T a lam) :=
  degDecomp_left q hq h2 T a b lam _ fun w hw => by rw [prodMap_cartan, hw, h]

/-- `E_p` and `F_p` of `U_q(gl_{n'})` act on the second factor. -/
theorem degDecomp_col (μ : Move n') (h : (b : QExt q n n') = colOp q μ (a : QExt q n n')) :
    degDecomp q n n' hq h2 T b lam
      = TensorProduct.map 1 (onPart q ⟨_, moveEnd_mem q μ⟩ (tr m (T lam)))
          (degDecomp q n n' hq h2 T a lam) :=
  degDecomp_right q hq h2 T a b lam _ fun w hw => by rw [prodMap_move', hw, h]

/-- So do its Cartan operators. -/
theorem degDecomp_colK (c : Fin n' → R) (h : (b : QExt q n n') = colK q c (a : QExt q n n')) :
    degDecomp q n n' hq h2 T b lam
      = TensorProduct.map 1 (onPart q ⟨_, cartanEnd_mem q c⟩ (tr m (T lam)))
          (degDecomp q n n' hq h2 T a lam) :=
  degDecomp_right q hq h2 T a b lam _ fun w hw => by rw [prodMap_cartan', hw, h]

end Generators

end QOU.SkewHowe
