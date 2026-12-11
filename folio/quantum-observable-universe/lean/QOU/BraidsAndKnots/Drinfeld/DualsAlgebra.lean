import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.BraidsAndKnots.ZigZagAlgebra

/-!
# The pairing `(V, V)` of `D_ℏ`: projectors, `η`, `ε` and the zigzag matrices

The algebraic half of the duals of `D_ℏ` (bean `qou-zoyv`, stage S4). On `V ⊗ V` the flip `PV`
splits into the projectors `Pp`, `Pm` onto `Sym²V` and `Λ²V`; `η = e₀ ⊗ e₁ − e₁ ⊗ e₀` and the
invariant form `ε` are `sl₂`-equivariant, `Pm = ½ η ε`, and after relabelling the legs of
`(V ⊗ V) ⊗ V` as `Fin 3` the zigzag composites become the `zig`/`zag` matrices of
`ZigZagAlgebra`. Finite matrix algebra with integer entries read in `ℂ`; no limit is taken.
Also the unitor legs and their naturality. Moved out of
`QOU/Transcendental/BraidsAndKnots/Drinfeld/{Monoidal,Assoc,BraidingVV,Duals}.lean` with
names kept. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S4)
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues QOU.KZ.GLnKZ
  QOU.KZ.ZigZag Obj

section Unitors

/-- Legs of `𝟙 ⊗ X`. -/
def leftLegs (X : Obj) : Leaves (tensor unit X) ≃ Leaves X := Equiv.emptySum _ _

/-- Legs of `X ⊗ 𝟙`. -/
def rightLegs (X : Obj) : Leaves (tensor X unit) ≃ Leaves X := Equiv.sumEmpty _ _

theorem equivariant_reidx {X Y : Obj} (e : Leaves X ≃ Leaves Y) :
    Equivariant (X := X) (Y := Y) (reidx e) := by
  intro a _
  rw [ρ_eq_diag, ρ_eq_diag, reidx_diag]

theorem one_unit_apply (x y : Idx unit) : (1 : Matrix (Idx unit) (Idx unit) ℂ) x y = 1 := by
  rw [Matrix.one_apply, if_pos (Subsingleton.elim x y)]

theorem leftUnitor_natural {X Y : Obj} (f : X ⟶ Y) :
    reidx (leftLegs Y) * kron (1 : Matrix (Idx unit) (Idx unit) ℂ) f.1 =
      f.1 * reidx (leftLegs X) := by
  ext y x
  rw [reidx_mul_apply, mul_reidx_apply]
  rw [kron_apply, Matrix.one_apply, if_pos (Subsingleton.elim _ _), one_mul]
  rfl

theorem rightUnitor_natural {X Y : Obj} (f : X ⟶ Y) :
    reidx (rightLegs Y) * kron f.1 (1 : Matrix (Idx unit) (Idx unit) ℂ) =
      f.1 * reidx (rightLegs X) := by
  ext y x
  rw [reidx_mul_apply, mul_reidx_apply]
  rw [kron_apply, Matrix.one_apply, if_pos (Subsingleton.elim _ _), mul_one]
  rfl

theorem commute_smul_tB_diag {L : Type*} [Fintype L] [DecidableEq L] {c : ℂ} (S T : Finset L)
    (a : Matrix (Fin 2) (Fin 2) ℂ) :
    Commute (diag L a) (c • tB ℂ 2 S T) :=
  ((commute_tB_diag S T a).symm).smul_right c

end Unitors

section Hecke

/-- The flip of the two legs of `V ⊗ V`. -/
abbrev PV : EndL (Leaves (tensor V V)) := flipL ℂ 2 (Sum.inl ()) (Sum.inr ())

theorem PV_mul_PV : PV * PV = 1 := by
  rw [PV, flipL, permL_mul, Equiv.swap_mul_self]
  ext y x
  simp [permL, Matrix.one_apply, eq_comm]

theorem reidx_swapLegs_VV : reidx (swapLegs V V) = PV := by
  have key : ∀ x y : Idx (tensor V V),
      (x = y ∘ swapLegs V V) ↔ (x ∘ Equiv.swap (Sum.inl ()) (Sum.inr ()) = y) := by
    intro x y
    constructor
    · rintro rfl; funext k; rcases k with ⟨⟩ | ⟨⟩ <;> simp [swapLegs]
    · rintro rfl; funext k; rcases k with ⟨⟩ | ⟨⟩ <;> simp [swapLegs]
  ext y x
  simp only [reidx, PV, flipL, permL, Matrix.of_apply, key]

theorem bL_VV : bL V V = {Sum.inl ()} := by
  ext k; rcases k with ⟨⟩ | ⟨⟩ <;> simp [bL]

theorem bR_VV : bR V V = {Sum.inr ()} := by
  ext k; rcases k with ⟨⟩ | ⟨⟩ <;> simp [bR]

/-- On `V ⊗ V` the `sl₂` block Casimir is `t = P − ½`. -/
theorem tsl_VV : tsl (bL V V) (bR V V) = PV - (1 / 2 : ℂ) • 1 := by
  have h := tB_eq_tsl (disj_bLR V V)
  rw [bL_VV, bR_VV] at h ⊢
  rw [tB, sum_singleton, sum_singleton, card_singleton] at h
  rw [eq_sub_of_add_eq h.symm, card_singleton]; norm_num

/-- The two spectral projections of the flip. -/
def Pp : EndL (Leaves (tensor V V)) := (1 / 2 : ℂ) • (1 + PV)

def Pm : EndL (Leaves (tensor V V)) := (1 / 2 : ℂ) • (1 - PV)

theorem Pp_mul_PV : Pp * PV = Pp := by
  rw [Pp, Matrix.smul_mul, Matrix.add_mul, PV_mul_PV, Matrix.one_mul, add_comm]

theorem Pm_mul_PV : Pm * PV = -Pm := by
  rw [Pm, Matrix.smul_mul, Matrix.sub_mul, PV_mul_PV, Matrix.one_mul, ← smul_neg, neg_sub]

theorem Pp_add_Pm : Pp + Pm = 1 := by
  rw [Pp, Pm, ← smul_add]; module

theorem PV_eq : PV = Pp - Pm := by
  rw [Pp, Pm]; module

theorem Pp_mul_Pp : Pp * Pp = Pp := by
  show Pp * ((1 / 2 : ℂ) • (1 + PV)) = Pp
  rw [Matrix.mul_smul, Matrix.mul_add, Matrix.mul_one, Pp_mul_PV, ← two_smul ℂ Pp, smul_smul]
  norm_num

theorem Pm_mul_Pm : Pm * Pm = Pm := by
  show Pm * ((1 / 2 : ℂ) • (1 - PV)) = Pm
  rw [Matrix.mul_smul, Matrix.mul_sub, Matrix.mul_one, Pm_mul_PV, sub_neg_eq_add, ← two_smul ℂ Pm,
    smul_smul]
  norm_num

theorem Pp_mul_Pm : Pp * Pm = 0 := by
  conv_lhs => rw [show (Pm : EndL _) = (1 / 2 : ℂ) • (1 - PV) from rfl]
  rw [Matrix.mul_smul, Matrix.mul_sub, Matrix.mul_one, Pp_mul_PV, sub_self, smul_zero]

theorem Pm_mul_Pp : Pm * Pp = 0 := by
  conv_lhs => rw [show (Pp : EndL _) = (1 / 2 : ℂ) • (1 + PV) from rfl]
  rw [Matrix.mul_smul, Matrix.mul_add, Matrix.mul_one, Pm_mul_PV, add_neg_cancel, smul_zero]

theorem Pp_ne_zero : Pp ≠ 0 := by
  intro h
  have := congrFun (congrFun h (fun _ => 0)) (fun _ => 0)
  have hc : (fun _ : Leaves (tensor V V) => (0 : Fin 2)) ∘ ⇑(Equiv.swap (Sum.inl ()) (Sum.inr ()))
      = fun _ => 0 := rfl
  simp [Pp, PV, permL] at this
  rw [if_pos hc] at this
  norm_num at this

theorem Pm_ne_zero : Pm ≠ 0 := by
  intro h
  set y : Idx (tensor V V) := Sum.elim (fun _ => 0) (fun _ => 1)
  have hy : ¬ (y ∘ Equiv.swap (Sum.inl ()) (Sum.inr ()) = y) := by
    intro e
    have := congrFun e (Sum.inl ())
    simp [y] at this
  have := congrFun (congrFun h y) y
  simp [Pm, PV, permL, hy] at this

end Hecke

section Pairing

/-- The legs of `(V ⊗ V) ⊗ V` are `0, 1, 2`. -/
def e3L : Leaves (tensor (tensor V V) V) ≃ Fin 3 where
  toFun
    | Sum.inl (Sum.inl _) => 0
    | Sum.inl (Sum.inr _) => 1
    | Sum.inr _ => 2
  invFun i := if i = 0 then Sum.inl (Sum.inl ()) else if i = 1 then Sum.inl (Sum.inr ())
    else Sum.inr ()
  left_inv k := by rcases k with (k | k) | k <;> rfl
  right_inv i := by fin_cases i <;> rfl

theorem tB_single (i j : Fin 3) : tB ℂ 2 {i} {j} = P 2 i j := by
  simp [tB]; rfl

theorem e3_blkX : (blkX V V V).map e3L.toEmbedding = {0} := by
  ext i; fin_cases i <;> simp [blkX, e3L]

theorem e3_blkY : (blkY V V V).map e3L.toEmbedding = {1} := by
  ext i; fin_cases i <;> simp [blkY, e3L]

theorem e3_blkZ : (blkZ V V V).map e3L.toEmbedding = {2} := by
  ext i; fin_cases i <;> simp [blkZ, e3L]

/-- `r · ε : V ⊗ V → 𝟙`. -/
def epsL (r : ℂ) : Matrix (Idx unit) (Idx (tensor V V)) ℂ :=
  Matrix.of fun _ x => r * eps (x (Sum.inl ())) (x (Sum.inr ()))

/-- `η : 𝟙 → V ⊗ V`. -/
def etaL : Matrix (Idx (tensor V V)) (Idx unit) ℂ :=
  Matrix.of fun y _ => eps (y (Sum.inl ())) (y (Sum.inr ()))

/-- `V ⊗ 𝟙 ≅ ℂ²`. -/
def Uout : Matrix (Idx (tensor V unit)) (Fin 2) ℂ :=
  Matrix.of fun y a => if y (Sum.inl ()) = a then 1 else 0

/-- `ℂ² ≅ 𝟙 ⊗ V`. -/
def Uin : Matrix (Fin 2) (Idx (tensor unit V)) ℂ :=
  Matrix.of fun b x => if x (Sum.inr ()) = b then 1 else 0

theorem zig_left (r : ℂ) :
    kron (1 : EndL (Leaves V)) (epsL r) * reidx (assocLegs V V V) * reidx e3L.symm =
      r • (Uout * E1) := by
  rw [Matrix.mul_assoc, reidx_mul]
  ext y x
  rw [mul_reidx_apply, kron_apply]
  simp [Matrix.mul_apply, Uout, E1, epsL, Matrix.one_apply, e3L, assocLegs, funext_iff,
    Unique.forall_iff]

theorem zig_right :
    reidx e3L * kron etaL (1 : EndL (Leaves V)) = E2 * Uin := by
  ext x w
  rw [reidx_mul_apply, kron_apply]
  simp [Matrix.mul_apply, Uin, E2, etaL, Matrix.one_apply, e3L, funext_iff, Unique.forall_iff]

theorem Uout_mul_Uin :
    Uout * Uin = reidx (rightLegs V).symm * reidx (leftLegs V) := by
  rw [reidx_mul]
  ext y x
  simp [Matrix.mul_apply, Uout, Uin, reidx, funext_iff, Unique.forall_iff, leftLegs, rightLegs]
  exact if_congr eq_comm rfl rfl

/-- `ℂ² ≅ 𝟙 ⊗ V` read on the right. -/
def Uin' : Matrix (Idx (tensor unit V)) (Fin 2) ℂ :=
  Matrix.of fun y a => if y (Sum.inr ()) = a then 1 else 0

/-- `V ⊗ 𝟙 ≅ ℂ²` read on the left. -/
def Uout' : Matrix (Fin 2) (Idx (tensor V unit)) ℂ :=
  Matrix.of fun b x => if x (Sum.inl ()) = b then 1 else 0

theorem zag_left (r : ℂ) :
    kron (epsL r) (1 : EndL (Leaves V)) * reidx e3L.symm = r • (Uin' * E1') := by
  ext y x
  rw [mul_reidx_apply, kron_apply]
  simp [Matrix.mul_apply, Uin', E1', epsL, Matrix.one_apply, e3L, funext_iff, Unique.forall_iff]

theorem zag_right :
    reidx e3L * reidx (assocLegs V V V).symm * kron (1 : EndL (Leaves V)) etaL = E2' * Uout' := by
  rw [reidx_mul]
  ext x w
  rw [reidx_mul_apply, kron_apply]
  simp [Matrix.mul_apply, Uout', E2', etaL, Matrix.one_apply, e3L, assocLegs, funext_iff,
    Unique.forall_iff]

theorem Uin'_mul_Uout' :
    Uin' * Uout' = reidx (leftLegs V).symm * reidx (rightLegs V) := by
  rw [reidx_mul]
  ext y x
  simp [Matrix.mul_apply, Uout', Uin', reidx, funext_iff, Unique.forall_iff, leftLegs, rightLegs]
  exact if_congr eq_comm rfl rfl

theorem sum_idxV {M : Type*} [AddCommMonoid M] (F : (Unit → Fin 2) → M) :
    ∑ u, F u = F (fun _ => 0) + F (fun _ => 1) := by
  rw [← (Equiv.funUnique Unit (Fin 2)).symm.sum_comp, Fin.sum_univ_two]
  rfl

theorem equivariant_etaL : Equivariant (X := unit) (Y := tensor V V) etaL := by
  intro a ha
  rw [Matrix.trace_fin_two] at ha
  ext y w
  simp [Matrix.mul_apply, kron_apply, ρ, etaL, sum_sumArrow, sum_idxV, Matrix.one_apply,
    funext_iff, Unique.forall_iff]
  generalize y (Sum.inl ()) = i
  generalize y (Sum.inr ()) = j
  fin_cases i <;> fin_cases j <;> simp [eps]
  all_goals first | exact ha | (rw [← neg_add, ha, neg_zero])

theorem equivariant_epsL (r : ℂ) : Equivariant (X := tensor V V) (Y := unit) (epsL r) := by
  intro a ha
  rw [Matrix.trace_fin_two] at ha
  ext w x
  simp [Matrix.mul_apply, kron_apply, ρ, epsL, sum_sumArrow, sum_idxV, Matrix.one_apply,
    funext_iff, Unique.forall_iff]
  generalize x (Sum.inl ()) = i
  generalize x (Sum.inr ()) = j
  fin_cases i <;> fin_cases j <;> simp [eps]
  all_goals first | exact Or.inr ha | exact Or.inr (by rw [add_comm]; exact ha)

theorem PV_mul_etaL : PV * etaL = -etaL := by
  ext y u
  rw [← reidx_swapLegs_VV, reidx_mul_apply]
  simp only [etaL, Matrix.of_apply, Matrix.neg_apply, swapLegs, Function.comp_apply,
    Equiv.sumComm_apply, Sum.swap_inl, Sum.swap_inr]
  generalize y (Sum.inl ()) = i
  generalize y (Sum.inr ()) = j
  fin_cases i <;> fin_cases j <;> simp [eps]

theorem Pm_mul_etaL : Pm * etaL = etaL := by
  rw [Pm, Matrix.smul_mul, Matrix.sub_mul, PV_mul_etaL, Matrix.one_mul, sub_neg_eq_add]
  module

/-- `P₋ = ½ η ε`. -/
theorem Pm_eq_etaL_epsL : Pm = (1 / 2 : ℂ) • (etaL * epsL 1) := by
  rw [Pm, ← reidx_swapLegs_VV]
  ext y x
  simp only [Matrix.smul_apply, Matrix.sub_apply, Matrix.mul_apply, etaL, epsL, reidx,
    Matrix.of_apply, Matrix.one_apply, smul_eq_mul, Finset.univ_unique, Finset.sum_singleton,
    one_mul]
  have e1 : (y = x) ↔ (y (Sum.inl ()) = x (Sum.inl ()) ∧ y (Sum.inr ()) = x (Sum.inr ())) := by
    constructor
    · rintro rfl; exact ⟨rfl, rfl⟩
    · rintro ⟨h1, h2⟩; funext k; rcases k with ⟨⟩ | ⟨⟩ <;> assumption
  have e2 : (x = y ∘ swapLegs V V) ↔
      (x (Sum.inl ()) = y (Sum.inr ()) ∧ x (Sum.inr ()) = y (Sum.inl ())) := by
    constructor
    · rintro rfl; exact ⟨rfl, rfl⟩
    · rintro ⟨h1, h2⟩; funext k; rcases k with ⟨⟩ | ⟨⟩ <;> assumption
  simp only [e1, e2]
  generalize y (Sum.inl ()) = i
  generalize y (Sum.inr ()) = j
  generalize x (Sum.inl ()) = k
  generalize x (Sum.inr ()) = l
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp [eps]

theorem kron_sub_right {α β α' β' : Type*} (f : Matrix (α → Fin 2) (β → Fin 2) ℂ)
    (g g' : Matrix (α' → Fin 2) (β' → Fin 2) ℂ) : kron f (g - g') = kron f g - kron f g' := by
  ext y x; simp [kron_apply, mul_sub]

theorem etaL_ne_zero_kron : kron etaL (1 : EndL (Leaves V)) ≠ 0 := by
  intro h
  have := congrFun (congrFun h (Sum.elim (Sum.elim (fun _ => 0) (fun _ => 1)) (fun _ => 0)))
    (fun _ => 0)
  simp [kron_apply, Matrix.one_apply, etaL, eps, Function.comp_def] at this

end Pairing

end QOU.KZ.Drinfeld

end
