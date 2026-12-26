import BraidKnotOctonion.WenzlPath.OrthogonalForm

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Seminormal representations of the Hecke algebra of type A (Ram 1997, Theorems 3.22 and 3.23)

Let `u` be a unit of a commutative ring `R` with `u^{2x} - 1` a unit for `0 < |x| ≤ m + 1`. For a
Young diagram `λ` let `V^λ` be the free module on the standard tableaux of shape `λ` with `m + 1`
entries. With `CT(b) = u^{2 ct(b)}` and

`(T_i)_{LL} = (u - u⁻¹) / (1 - CT(L(i-1)) / CT(L(i)))`,

the formulas `T_i v_L = (T_i)_{LL} v_L + (u⁻¹ + (T_i)_{LL}) v_{s_i L}`, with `v_{s_i L} = 0` when
`s_i L` is not standard, define an action of `H_{m+1}(u)` on `V^λ` (Theorem 3.22), and the
Jucys–Murphy element `M_k` multiplies `v_L` by `u^{2 ct(L(k))}` (3.20).

The modules `V^λ`, `λ ⊢ m + 1`, are irreducible over a field, pairwise not isomorphic, and complete:
`H_{m+1}(u)` is the product of the algebras `End(V^λ)`. The `v_L` are a seminormal basis (Theorem
3.23): for a removable corner `c` of `λ` the map `v_S ↦ v_{S ∪ c}` is a homomorphism of
`H_m(u)`-modules `V^{λ - c} → V^λ`, and every `v_L` is the image of exactly one `v_S`, for one `c`.

Ram works over `ℂ(q)`, where all hypotheses hold.

Reference: A. Ram, *Seminormal representations of Weyl groups and Iwahori–Hecke algebras*, Proc.
London Math. Soc. 75 (1997) 99–133, arXiv math/9511223.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl
open QOU.SchurWeyl.SemisimpleCriterion

/-! ## Adding a corner to a tableau -/

section Corner

variable {μ : YoungDiagram} {n : ℕ} {c : ℕ × ℕ}

/-- The filling of `μ` that agrees with a filling of `μ - c` and has its last entry in `c`. -/
def snocFill (hc : IsCornerCell μ c) (p : Filling (eraseCorner μ c hc) n) : Filling μ (n + 1) :=
  Fin.snoc (α := fun _ => μ.cells)
    (fun k => ⟨(p k).1, (YoungDiagram.mem_cells _).mpr
      ((mem_eraseCorner μ c hc _).mp ((YoungDiagram.mem_cells _).mp (p k).2)).1⟩)
    ⟨c, (YoungDiagram.mem_cells _).mpr hc.1⟩

@[simp] theorem snocFill_castSucc (hc : IsCornerCell μ c) (p : Filling (eraseCorner μ c hc) n)
    (k : Fin n) : (snocFill hc p k.castSucc).1 = (p k).1 := by simp [snocFill]

@[simp] theorem snocFill_last (hc : IsCornerCell μ c) (p : Filling (eraseCorner μ c hc) n) :
    (snocFill hc p (Fin.last n)).1 = c := by simp [snocFill]

/-- A corner is a maximal cell. -/
theorem eq_of_corner_le (hc : IsCornerCell μ c) {d : ℕ × ℕ} (hd : d ∈ μ) (h1 : c.1 ≤ d.1)
    (h2 : c.2 ≤ d.2) : d = c := by
  by_contra hne
  rcases Nat.lt_or_ge c.1 d.1 with h | h
  · exact hc.2.1 (μ.up_left_mem h h2 hd)
  · have h3 : c.2 ≠ d.2 := fun e => hne (Prod.ext (le_antisymm h h1) e.symm)
    exact hc.2.2 (μ.up_left_mem h1 (by omega : c.2 + 1 ≤ d.2) hd)

theorem cell_ne_corner (hc : IsCornerCell μ c) (d : (eraseCorner μ c hc).cells) : d.1 ≠ c :=
  ((mem_eraseCorner μ c hc _).mp ((YoungDiagram.mem_cells _).mp d.2)).2

theorem isStd_snocFill (hc : IsCornerCell μ c) (p : Filling (eraseCorner μ c hc) n) :
    IsStd μ (n + 1) (snocFill hc p) ↔ IsStd (eraseCorner μ c hc) n p := by
  constructor
  · refine fun h => ⟨fun d => ?_, fun k l h1 h2 => ?_⟩
    · obtain ⟨k, hk⟩ := h.1 ⟨d.1, (YoungDiagram.mem_cells _).mpr
        ((mem_eraseCorner μ c hc _).mp ((YoungDiagram.mem_cells _).mp d.2)).1⟩
      have hk' := congrArg Subtype.val hk
      induction k using Fin.lastCases with
      | last => exact absurd (hk'.symm.trans (snocFill_last hc p)) (cell_ne_corner hc d)
      | cast k => exact ⟨k, Subtype.ext ((snocFill_castSucc hc p k).symm.trans hk')⟩
    · have := h.2 k.castSucc l.castSucc (by simpa using h1) (by simpa using h2)
      simpa using this
  · refine fun h => ⟨fun d => ?_, fun k l => ?_⟩
    · by_cases hd : d.1 = c
      · exact ⟨Fin.last n, Subtype.ext ((snocFill_last hc p).trans hd.symm)⟩
      · obtain ⟨k, hk⟩ := h.1 ⟨d.1, (YoungDiagram.mem_cells _).mpr
          ((mem_eraseCorner μ c hc _).mpr ⟨(YoungDiagram.mem_cells _).mp d.2, hd⟩)⟩
        exact ⟨k.castSucc, Subtype.ext ((snocFill_castSucc hc p k).trans (congrArg Subtype.val hk))⟩
    · induction l using Fin.lastCases with
      | last => exact fun _ _ => Fin.le_last k
      | cast l =>
        induction k using Fin.lastCases with
        | last =>
          rw [snocFill_last, snocFill_castSucc]
          exact fun h1 h2 => absurd (eq_of_corner_le hc ((mem_eraseCorner μ c hc _).mp
            ((YoungDiagram.mem_cells _).mp (p l).2)).1 h1 h2) (cell_ne_corner hc _)
        | cast k =>
          rw [snocFill_castSucc, snocFill_castSucc]
          exact fun h1 h2 => Fin.castSucc_le_castSucc_iff.mpr (h.2 k l h1 h2)

/-- `S ↦ S ∪ c`: the last entry goes into the corner `c`. -/
def snocTab (hc : IsCornerCell μ c) (S : SeminormalGeneral.SYT (eraseCorner μ c hc) n) :
    SeminormalGeneral.SYT μ (n + 1) := ⟨snocFill hc S.1, (isStd_snocFill hc S.1).mpr S.2⟩

/-- Every standard tableau of shape `μ` is `S ∪ c` for one corner `c` and one tableau `S`. -/
theorem snocTab_bijective : Function.Bijective
    fun x : Σ c : {c : ℕ × ℕ // IsCornerCell μ c}, SeminormalGeneral.SYT (eraseCorner μ c.1 c.2) n =>
      snocTab x.1.2 x.2 := by
  constructor
  · rintro ⟨⟨c, hc⟩, S⟩ ⟨⟨d, hd⟩, S'⟩ h
    have h' : ∀ k, (snocFill hc S.1 k).1 = (snocFill hd S'.1 k).1 := fun k =>
      congrArg Subtype.val (congrFun (congrArg Subtype.val h) k)
    have hcd : c = d := by simpa using h' (Fin.last n)
    subst hcd
    have : S = S' := Subtype.ext (funext fun k => Subtype.ext (by simpa using h' k.castSucc))
    rw [this]
  · intro T
    have hc : IsCornerCell μ (T.1 (Fin.last n)).1 := by
      refine ⟨(YoungDiagram.mem_cells _).mp (T.1 _).2, fun h => ?_, fun h => ?_⟩ <;>
      · obtain ⟨k, hk⟩ := T.2.1 ⟨_, (YoungDiagram.mem_cells _).mpr h⟩
        have h1 := T.2.2 (Fin.last n) k (by simp [hk]) (by simp [hk])
        rw [Fin.last_le_iff.mp h1] at hk
        have h2 := congrArg Subtype.val hk
        simp [Prod.ext_iff] at h2
    have hmem : ∀ k : Fin n, (T.1 k.castSucc).1 ∈ (eraseCorner μ _ hc).cells := fun k =>
      (YoungDiagram.mem_cells _).mpr ((mem_eraseCorner μ _ hc _).mpr
        ⟨(YoungDiagram.mem_cells _).mp (T.1 _).2, fun e =>
          (Fin.castSucc_lt_last k).ne (T.2.injective (Subtype.ext e))⟩)
    let p : Filling (eraseCorner μ _ hc) n := fun k => ⟨(T.1 k.castSucc).1, hmem k⟩
    have hp : snocFill hc p = T.1 := funext fun k => Subtype.ext (by
      induction k using Fin.lastCases with
      | last => simp
      | cast k => simp [p])
    exact ⟨⟨⟨_, hc⟩, ⟨p, (isStd_snocFill hc p).mp (by rw [hp]; exact T.2)⟩⟩, Subtype.ext hp⟩

theorem snocFill_swap (hc : IsCornerCell μ c) (p : Filling (eraseCorner μ c hc) n) (i j : Fin n) :
    snocFill hc p ∘ Equiv.swap i.castSucc j.castSucc = snocFill hc (p ∘ Equiv.swap i j) := by
  funext k
  refine Subtype.ext ?_
  induction k using Fin.lastCases with
  | last =>
    rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_lt_last i).ne'
      (Fin.castSucc_lt_last j).ne', snocFill_last, snocFill_last]
  | cast k =>
    rw [Function.comp_apply, snocFill_castSucc, Function.comp_apply]
    rcases eq_or_ne k i with rfl | h1
    · rw [Equiv.swap_apply_left, Equiv.swap_apply_left, snocFill_castSucc]
    rcases eq_or_ne k j with rfl | h2
    · rw [Equiv.swap_apply_right, Equiv.swap_apply_right, snocFill_castSucc]
    rw [Equiv.swap_apply_of_ne_of_ne (by simpa using h1) (by simpa using h2),
      Equiv.swap_apply_of_ne_of_ne h1 h2, snocFill_castSucc]

end Corner

variable {R : Type*} [CommRing R] {u : Rˣ} {m : ℕ} {D : SeminormalScalars R}

section Restriction

variable {μ : YoungDiagram} {n : ℕ} {c : ℕ × ℕ}

variable (R) in
/-- The linear map `V^{μ - c} → V^μ`, `v_S ↦ v_{S ∪ c}`. -/
noncomputable def snocLin (hc : IsCornerCell μ c) :
    (SeminormalGeneral.SYT (eraseCorner μ c hc) n → R) →ₗ[R] (SeminormalGeneral.SYT μ (n + 1) → R) :=
  Fintype.linearCombination R fun S => vec R (snocTab hc S)

theorem vec_eq_single {ν : YoungDiagram} {k : ℕ} (S : SeminormalGeneral.SYT ν k) :
    vec R S = Pi.single S 1 := by
  funext T
  by_cases h : T = S
  · subst h; simp [vec]
  · simp [vec, h]

@[simp] theorem snocLin_vec (hc : IsCornerCell μ c)
    (S : SeminormalGeneral.SYT (eraseCorner μ c hc) n) :
    snocLin R hc (vec R S) = vec R (snocTab hc S) := by
  rw [snocLin, vec_eq_single, Fintype.linearCombination_apply_single, one_smul]

/-- Maps that agree on the `v_S` are equal. -/
theorem vec_ext {ν : YoungDiagram} {k : ℕ} {M : Type*} [AddCommMonoid M] [Module R M]
    {f g : (SeminormalGeneral.SYT ν k → R) →ₗ[R] M} (h : ∀ S, f (vec R S) = g (vec R S)) : f = g :=
  LinearMap.pi_ext' fun S => LinearMap.ext_ring (by simpa [vec_eq_single] using h S)

/-- **Restriction**: `v_S ↦ v_{S ∪ c}` commutes with `H_m`. -/
theorem snocLin_intertwines (h : Good u m D) (h' : Good u (m + 1) D) (hc : IsCornerCell μ c)
    (x : Hecke R D.q D.qi m) :
    tabRep h' μ (HeckeInclusion.heckeIncl R D.q D.qi m x) ∘ₗ snocLin R hc
      = snocLin R hc ∘ₗ tabRep h (eraseCorner μ c hc) x := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R D.q D.qi m)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [HeckeInclusion.heckeIncl_σ, tabRep_σ, tabRep_σ]
    refine vec_ext fun S => ?_
    have hij : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
    have hij' : ((i.castSucc.succ : Fin (m + 2)) : ℕ) = (i.castSucc.castSucc : Fin (m + 2)) + 1 := by
      simp
    have hs : (i.castSucc.succ : Fin (m + 2)) = i.succ.castSucc := rfl
    have hr : rho (snocTab hc S).1 i.castSucc.castSucc i.castSucc.succ = rho S.1 i.castSucc i.succ := by
      rw [hs]; simp only [rho, snocTab, snocFill_castSucc]
    have e1 : genLin D μ (m + 1) i.castSucc (vec R (snocTab hc S)) = _ :=
      gen_vec (μ := μ) (D := D) (R := R) hij' (snocTab hc S)
    have e2 : genLin D (eraseCorner μ c hc) m i (vec R S) = _ :=
      gen_vec (μ := eraseCorner μ c hc) (D := D) (R := R) hij S
    rw [LinearMap.comp_apply, LinearMap.comp_apply, snocLin_vec, e1, e2, map_add, map_smul,
      snocLin_vec, hr]
    congr 1
    have hsw : (snocTab hc S).1 ∘ Equiv.swap i.castSucc.castSucc i.castSucc.succ
        = snocFill hc (S.1 ∘ Equiv.swap i.castSucc i.succ) :=
      snocFill_swap hc S.1 i.castSucc i.succ
    by_cases hT : IsStd _ (m + 1) (S.1 ∘ Equiv.swap i.castSucc i.succ)
    · have hT' : IsStd μ (m + 1 + 1)
          ((snocTab hc S).1 ∘ Equiv.swap i.castSucc.castSucc i.castSucc.succ) := by
        rw [hsw]; exact (isStd_snocFill hc _).mpr hT
      rw [dif_pos hT, dif_pos hT', map_smul, snocLin_vec]
      congr 2
      exact Subtype.ext hsw
    · have hT' : ¬ IsStd μ (m + 1 + 1)
          ((snocTab hc S).1 ∘ Equiv.swap i.castSucc.castSucc i.castSucc.succ) := by
        rw [hsw]; exact fun h => hT ((isStd_snocFill hc _).mp h)
      rw [dif_neg hT, dif_neg hT', map_zero]
  | algebraMap r =>
    rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes]
    ext; simp [Module.algebraMap_end_apply]
  | add y z _ _ hy hz =>
    rw [map_add, map_add, map_add, LinearMap.add_comp, LinearMap.comp_add, hy, hz]
  | mul y z _ _ hy hz =>
    rw [map_mul, map_mul, map_mul, Module.End.mul_eq_comp, Module.End.mul_eq_comp,
      LinearMap.comp_assoc, hz, ← LinearMap.comp_assoc, hy, LinearMap.comp_assoc]

end Restriction

/-! ## Hoefsmit's scalars -/

/-- Hoefsmit's scalars, `a(ρ) = (u - u⁻¹) / (1 - u^{-2ρ})` and `c(ρ) = u⁻¹ + a(ρ)`. -/
noncomputable abbrev hScalars (u : Rˣ) : SeminormalScalars R :=
  hoefsmitScalars u fun x => Ring.inverse (qpow2 u x - 1)

theorem good_hScalars (h : SeparatedUpTo u (m + 1)) : Good u m (hScalars u) where
  bounded :=
    have L := h.bounded
    ⟨L.q_mul_qi, fun x hx hb => L.a_add_neg x hx (by omega), L.c_one, L.c_neg_one,
      fun x hx hb => L.c_mul x hx (by omega),
      fun x y hx hy hxy b1 b2 b3 => L.yb x y hx hy hxy (by omega) (by omega) (by omega), L.e_zero,
      fun x y hxy hb => L.a_e x y hxy (by omega)⟩
  weight _ := rfl
  coupling _ h0 h1 h2 hb := isUnit_coupling h h0 h1 h2 hb
  separated := h

/-- `(T_i)_{LL} = (u - u⁻¹) / (1 - CT(L(i-1)) CT(L(i))⁻¹)`; the entries `i - 1`, `i` of Ram's `L` are
here the entries `i.castSucc`, `i.succ` of `T`. -/
noncomputable def ramDiag (u : Rˣ) {μ : YoungDiagram} (T : SeminormalGeneral.SYT μ (m + 1))
    (i : Fin m) : R :=
  ((u : R) - ((u⁻¹ : Rˣ) : R)) * Ring.inverse
    (1 - qpow2 u (cont (T.1 i.castSucc).1) * qpow2 u (-cont (T.1 i.succ).1))

theorem ramDiag_eq (h : SeparatedUpTo u (m + 1)) {μ : YoungDiagram}
    (T : SeminormalGeneral.SYT μ (m + 1)) (i : Fin m) :
    ramDiag u T i = (hScalars u).a (rho T.1 i.castSucc i.succ) := by
  have hij : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
  have hb := T.2.natAbs_rho_le (N := m) le_rfl i.castSucc i.succ
  set x := rho T.1 i.castSucc i.succ with hx
  have h1 := h x (T.2.rho_ne_zero hij) (by omega)
  have e : qpow2 u (cont (T.1 i.castSucc).1) * qpow2 u (-cont (T.1 i.succ).1) = qpow2 u (-x) := by
    rw [← qpow2_add]; congr 1; rw [hx, rho]; ring
  have e2 := qpow2_neg_mul u x
  have h2 : (1 - qpow2 u (-x)) * (qpow2 u x * Ring.inverse (qpow2 u x - 1)) = 1 := by
    linear_combination Ring.mul_inverse_cancel _ h1 - Ring.inverse (qpow2 u x - 1) * e2
  rw [ramDiag, e, GenericParameter.inverse_eq_of_mul_eq_one h2]
  change _ = aR u (fun x => Ring.inverse (qpow2 u x - 1)) x
  rw [aR, mul_assoc]

/-- The entries of a swap that stays standard are not at axial distance one. -/
theorem rho_ne_one_of_swap {μ : YoungDiagram} {T : SeminormalGeneral.SYT μ (m + 1)} {i : Fin m}
    (hT : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ)) :
    rho T.1 i.castSucc i.succ ≠ 1 := by
  intro h
  have hlt : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := i)
  have h1 := hT.2 i.castSucc i.succ
  have h2 := T.2.2 i.succ i.castSucc
  simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right] at h1
  have h3 := hT.2 i.succ i.castSucc
  simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right] at h3
  unfold rho cont at h
  rcases Nat.lt_or_ge (T.1 i.succ).1.1 (T.1 i.castSucc).1.1 with h4 | h4
  · exact absurd (h2 h4.le (by omega)) (not_le.mpr hlt)
  · exact absurd (h3 h4 (by omega)) (not_le.mpr hlt)

/-! ## The theorems -/

section Theorems

variable (h : SeparatedUpTo u (m + 1))

/-- The module `V^μ`. -/
noncomputable def ramRep (μ : YoungDiagram) :
    Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m →ₐ[R]
      Module.End R (SeminormalGeneral.SYT μ (m + 1) → R) :=
  tabRep (good_hScalars h) μ

theorem ramRep_σ (μ : YoungDiagram) (i : Fin m) (T : SeminormalGeneral.SYT μ (m + 1)) :
    ramRep h μ (Hecke.σ R (u : R) ((u⁻¹ : Rˣ) : R) m i) (vec R T)
      = ramDiag u T i • vec R T +
        if hT : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
          (((u⁻¹ : Rˣ) : R) + ramDiag u T i) • vec R (⟨_, hT⟩ : SeminormalGeneral.SYT μ (m + 1))
        else 0 := by
  have hij : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
  refine ((LinearMap.congr_fun (tabRep_σ (good_hScalars h) μ i) _).trans (gen_vec _ hij T)).trans ?_
  rw [ramDiag_eq h]
  congr 1
  split_ifs with hT
  · congr 1
    exact if_neg (rho_ne_one_of_swap hT)
  · rfl

/-- Ram's (3.20). -/
theorem ramRep_qJM (μ : YoungDiagram) (k : ℕ) (hk : k < m + 1)
    (T : SeminormalGeneral.SYT μ (m + 1)) :
    ramRep h μ (qJM R (u : R) ((u⁻¹ : Rˣ) : R) m k) (vec R T)
      = qpow2 u (cont (T.1 ⟨k, hk⟩).1) • vec R T := by
  funext S
  refine (tabRep_qJM (good_hScalars h) μ k hk _ S).trans ?_
  rw [Pi.smul_apply, smul_eq_mul, vec]
  split_ifs with e
  · rw [e]
  · rw [mul_zero, mul_zero]

include h

/-- **Ram 1997, Theorem 3.22** (Hoefsmit), with (3.20): over a commutative ring in which
`u^{2x} - 1` is a unit for `0 < |x| ≤ m + 1`, there is exactly one action of `H_{m+1}(u)` on `V^μ`
with `T_i v_L = (T_i)_{LL} v_L + (u⁻¹ + (T_i)_{LL}) v_{s_i L}`, where `v_{s_i L} = 0` if `s_i L` is
not standard. For it the Jucys–Murphy element `M_k` multiplies `v_L` by `u^{2 ct(L(k))}`.

Cited result: arxiv-math-9511223v1#theorem:3.22 -/
theorem ram_theorem_3_22 (μ : YoungDiagram) :
    ∃ π : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m →ₐ[R]
        Module.End R (SeminormalGeneral.SYT μ (m + 1) → R),
      (∀ π' : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m →ₐ[R]
          Module.End R (SeminormalGeneral.SYT μ (m + 1) → R),
        (∀ (i : Fin m) (T : SeminormalGeneral.SYT μ (m + 1)),
          π' (Hecke.σ R (u : R) ((u⁻¹ : Rˣ) : R) m i) (vec R T)
            = ramDiag u T i • vec R T +
              if hT : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
                (((u⁻¹ : Rˣ) : R) + ramDiag u T i) •
                  vec R (⟨_, hT⟩ : SeminormalGeneral.SYT μ (m + 1))
              else 0) ↔ π' = π) ∧
      ∀ (k : ℕ) (hk : k < m + 1) (T : SeminormalGeneral.SYT μ (m + 1)),
        π (qJM R (u : R) ((u⁻¹ : Rˣ) : R) m k) (vec R T)
          = qpow2 u (cont (T.1 ⟨k, hk⟩).1) • vec R T := by
  refine ⟨ramRep h μ, fun π' => ⟨fun hπ => ?_, ?_⟩, ramRep_qJM h μ⟩
  · refine AlgHom.ext_of_adjoin_eq_top
      (HeckeInclusion.adjoin_range_σ_eq_top R (u : R) ((u⁻¹ : Rˣ) : R) m) ?_
    rintro _ ⟨i, rfl⟩
    exact vec_ext fun T => (hπ i T).trans (ramRep_σ h μ i T).symm
  · rintro rfl
    exact ramRep_σ h μ

/-- **Ram 1997, Theorem 3.23** (Hoefsmit), over a commutative ring in which `u^{2x} - 1` is a unit
for `0 < |x| ≤ m + 1`. For the modules `V^λ` of Theorem 3.22 (`ramRep`):

1. `V^λ` is irreducible if the ring is a field, and `H_{m+1}(u) → End(V^λ)` is onto in general;
2. `V^λ` and `V^μ` are not isomorphic for `λ ≠ μ`;
3. they are complete: `H_{m+1}(u) → ∏_{λ ⊢ m+1} End(V^λ)` is an isomorphism;
4. the `v_L` are a seminormal basis: `L = S ∪ c` with `c` a removable corner of `λ` and `S` a
   standard tableau of shape `λ - c` is a bijection, and `v_S ↦ v_{S ∪ c}` is a homomorphism
   `V^{λ - c} → V^λ` of modules over the subalgebra on one strand less.

Cited result: arxiv-math-9511223v1#theorem:3.23 -/
theorem ram_theorem_3_23 :
    ((∀ lam : Nat.Partition (m + 1), Function.Surjective (ramRep h (partitionShape lam))) ∧
      (IsField R → ∀ (lam : Nat.Partition (m + 1))
        (W : Submodule R (SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R)),
        (∀ x, ∀ w ∈ W, ramRep h (partitionShape lam) x w ∈ W) → W = ⊥ ∨ W = ⊤)) ∧
    (Nontrivial R → ∀ lam mu : Nat.Partition (m + 1), lam ≠ mu →
      ¬ ∃ e : (SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R) ≃ₗ[R]
          (SeminormalGeneral.SYT (partitionShape mu) (m + 1) → R),
        ∀ x v, e (ramRep h (partitionShape lam) x v) = ramRep h (partitionShape mu) x (e v)) ∧
    Function.Bijective (fun x (lam : Nat.Partition (m + 1)) => ramRep h (partitionShape lam) x) ∧
    ∀ (n : ℕ) (hn : n + 1 = m) (μ : YoungDiagram),
      Function.Bijective (fun x : Σ c : {c : ℕ × ℕ // IsCornerCell μ c},
        SeminormalGeneral.SYT (eraseCorner μ c.1 c.2) (n + 1) => snocTab x.1.2 x.2) ∧
      ∀ (c : ℕ × ℕ) (hc : IsCornerCell μ c) (x : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) n),
        ramRep (m := n + 1) (hn ▸ h) μ (HeckeInclusion.heckeIncl R (u : R) ((u⁻¹ : Rˣ) : R) n x)
            ∘ₗ snocLin R hc
          = snocLin R hc ∘ₗ ramRep (m := n) (fun k h0 hk => h k h0 (by omega))
              (eraseCorner μ c hc) x := by
  have G := good_hScalars h
  refine ⟨⟨tabRep_surjective G, fun hR => tabRep_irreducible G hR⟩,
    fun _ lam mu hne => tabRep_not_iso G hne, tabRepAll_bijective G, ?_⟩
  rintro n rfl μ
  exact ⟨snocTab_bijective, fun c hc x => snocLin_intertwines
    (good_hScalars fun k h0 hk => h k h0 (by omega)) G hc x⟩

end Theorems

end QOU.WenzlPath
