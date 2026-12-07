import QOU.Core.HeckeGoldmanIwahori
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra

/-!
# The Goldman–Iwahori presentation is the two-parameter presentation at `q·q' = 1`

Consolidation map for beans `qou-img9` / `qou-csgy` (several Hecke presentations coexist).
`QOU.GoldmanIwahori.Hecke R m q q'` (`QOU/Core/HeckeGoldmanIwahori.lean`) presents
`H_{m+1}(q)` by `σ_i² = (q − q')σ_i + 1`, far commutation and the braid relation;
`QOU.SchurWeyl.Hecke R q qi m` (`HeckeTemperleyLieb/SchurWeyl/HeckeAlgebra.lean`) by
`σ_i² = (q − qi)σ_i + (q·qi)·1` and the same braid / far relations (far commutation written with
the indices the other way round). At `qi = q'` with `q·q' = 1` the quadratic relations coincide,
so the two are the same algebra, with generators matched one to one and no rescaling.

`goldmanIwahoriEquiv` proves it from the two universal properties; neither presentation is
privileged. Through `QOU.BraidsAndKnots.HeckeModelsBridge` and
`QOU.Hecke.HeckeCarrierEquiv` this connects the Goldman–Iwahori file to the `T`-form
`QOU.Hecke.IwahoriHecke R (q²) m` and hence to the `T_w` basis.

Base ring (§7c): `[CommRing R]`, `q · q' = 1` a named hypothesis.

-- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9 (§4.2: presentations of `H_n(q)`)
-/

set_option autoImplicit false

namespace QOU.GoldmanIwahori

variable (R : Type*) [CommRing R] (m : ℕ) {q q' : R}

/-- Goldman–Iwahori generators satisfy the two-parameter relations. -/
noncomputable def toSchurWeyl (hqq : q * q' = 1) :
    Hecke R m q q' →ₐ[R] QOU.SchurWeyl.Hecke R q q' m :=
  lift (fun i => QOU.SchurWeyl.Hecke.σ R q q' m i)
    (fun i => by
      rw [QOU.SchurWeyl.Hecke.σ_quadratic R q q' m i, hqq, one_smul])
    (fun i j hij => (QOU.SchurWeyl.Hecke.σ_commute R q q' m j i hij).symm)
    (fun i j hij => by
      have hlt : (i : ℕ) + 1 < m := hij ▸ j.isLt
      have hj : j = ⟨(i : ℕ) + 1, hlt⟩ := Fin.ext hij.symm
      rw [hj]
      exact QOU.SchurWeyl.Hecke.σ_braid R q q' m i hlt)

/-- Two-parameter generators satisfy the Goldman–Iwahori relations. -/
noncomputable def ofSchurWeyl (hqq : q * q' = 1) :
    QOU.SchurWeyl.Hecke R q q' m →ₐ[R] Hecke R m q q' :=
  QOU.SchurWeyl.Hecke.lift R q q' m (fun i => gen (q := q) (q' := q') i)
    (fun i => by rw [gen_sq, hqq, one_smul])
    (fun i hi => gen_braid i _ rfl)
    (fun i j hij => (gen_far j i hij).symm)

@[simp] theorem toSchurWeyl_gen (hqq : q * q' = 1) (i : Fin m) :
    toSchurWeyl R m hqq (gen i) = QOU.SchurWeyl.Hecke.σ R q q' m i := by
  simp [toSchurWeyl]

@[simp] theorem ofSchurWeyl_σ (hqq : q * q' = 1) (i : Fin m) :
    ofSchurWeyl R m hqq (QOU.SchurWeyl.Hecke.σ R q q' m i) = gen i := by
  simp [ofSchurWeyl]

/-- **`Hecke R m q q' ≃ₐ[R] QOU.SchurWeyl.Hecke R q q' m`** when `q · q' = 1`, `σ_i ↦ σ_i`. -/
noncomputable def goldmanIwahoriEquiv (hqq : q * q' = 1) :
    Hecke R m q q' ≃ₐ[R] QOU.SchurWeyl.Hecke R q q' m :=
  AlgEquiv.ofAlgHom (toSchurWeyl R m hqq) (ofSchurWeyl R m hqq)
    (QOU.SchurWeyl.Hecke.hom_ext R q q' m fun i => by simp)
    (hom_ext fun i => by simp)

@[simp] theorem goldmanIwahoriEquiv_gen (hqq : q * q' = 1) (i : Fin m) :
    goldmanIwahoriEquiv R m hqq (gen i) = QOU.SchurWeyl.Hecke.σ R q q' m i :=
  toSchurWeyl_gen R m hqq i

end QOU.GoldmanIwahori
