import BraidKnotOctonion.WenzlPath.AlcoveWeights
import BraidKnotOctonion.WenzlPath.MarkovTraceWeights

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Markov trace on alcove paths (Wenzl 1988, Theorem 3.6(b))

Let `u` be a unit with `u^{2x} - 1` a unit for `0 < |x| < e` and `u^{2e} = 1`, and `1 ≤ k < e`. The Hecke
algebra `H_{m+1}` acts on the functions of alcove paths with `m + 1` steps (`alcRep`); this is Wenzl's
`π^{(k,e)}`, the sum of his `π_λ^{(k,e)}`. With `W_λ = [k]^{-n} dim λ / dim ∅` the functional

`tr(x) = ∑_w W_{λ(w)} (π(x) v_w)_w`

is a trace on the tower (`alcTrace`), and it is a Markov trace with
`tr(e_n) = u [k-1] / ((1 + u²) [k]) = a_{-k}(q)` (`alcTrace_isMarkov`).
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeInclusion

variable {R : Type*} [CommRing R] {e k : ℕ}

/-! ## The representation -/

section Rep

variable {D : SeminormalScalars R} (W : Walls D e) (he : 3 ≤ e) (m : ℕ)

/-- `gen` as a linear map. -/
def genL (D : SeminormalScalars R) (i : Fin m) : Module.End R (Path e k (m + 1) → R) where
  toFun := gen D i.castSucc i.succ
  map_add' f g := by
    funext w
    simp only [gen, Pi.add_apply]
    split_ifs <;> ring
  map_smul' r f := by
    funext w
    simp only [gen, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring

/-- **The representation of the Hecke algebra on the alcove paths.** -/
noncomputable def alcRep : Hecke R D.q D.qi m →ₐ[R] Module.End R (Path e k (m + 1) → R) :=
  Hecke.lift R D.q D.qi m (genL m D)
    (fun i => LinearMap.ext fun f => funext fun w => by
      have h := gen_sq (i := i.castSucc) (j := i.succ) W he (by simp) f w
      simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
        Module.End.one_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, W.bounded.q_mul_qi, one_mul]
      exact h)
    (fun i hi => LinearMap.ext fun f =>
      gen_braid (i := i.castSucc) (j := i.succ) (l := (⟨(i : ℕ) + 1, hi⟩ : Fin m).succ) W he
        (by simp) (by simp) f)
    (fun i j hij => LinearMap.ext fun f =>
      (gen_comm (i := j.castSucc) (j := j.succ) (l := i.castSucc) (m := i.succ) W
        (by simp) (by simp) (by simp; omega) f).symm)

theorem alcRep_σ (i : Fin m) :
    alcRep (k := k) W he m (Hecke.σ R D.q D.qi m i) = genL m D i := Hecke.lift_σ ..

/-- Induction on the elements of the Hecke algebra. -/
theorem hecke_induction {q qi : R} {m : ℕ} {P : Hecke R q qi m → Prop} (h1 : P 1)
    (hσ : ∀ i, P (Hecke.σ R q qi m i)) (hm : ∀ x y, P x → P y → P (x * y))
    (ha : ∀ x y, P x → P y → P (x + y)) (hs : ∀ (r : R) x, P x → P (r • x)) (x) : P x := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R (HeckeRel R q qi m) x
  induction y using FreeAlgebra.induction with
  | grade0 r =>
    have e : RingQuot.mkAlgHom R (HeckeRel R q qi m) (algebraMap R _ r)
        = r • (1 : Hecke R q qi m) :=
      (AlgHom.commutes _ r).trans (Algebra.algebraMap_eq_smul_one r)
    rw [e]; exact hs r 1 h1
  | grade1 i => exact hσ i
  | mul a b ha hb => rw [map_mul]; exact hm _ _ ha hb
  | add a b ha' hb => rw [map_add]; exact ha _ _ ha' hb

/-! ## Restriction -/

/-- One more step. -/
def snoc {n : ℕ} (w : Fin n → Fin k) (r : Fin k) : Fin (n + 1) → Fin k := Fin.snoc (α := fun _ => Fin k) w r

theorem pos_snoc {n : ℕ} (w : Fin n → Fin k) (r : Fin k) {j : ℕ} (hj : j ≤ n) :
    pos (snoc w r) j = pos w j := by
  funext s
  unfold pos
  congr 1
  rw [Fin.sum_univ_castSucc]
  have h1 : ¬(((Fin.last n : Fin (n + 1)) : ℕ) < j ∧ snoc w r (Fin.last n) = s) := by
    simp only [Fin.val_last]; omega
  rw [if_neg h1, add_zero]
  refine sum_congr rfl fun i _ => ?_
  simp only [Fin.coe_castSucc, snoc, Fin.snoc_castSucc]

theorem pos_snoc_last {n : ℕ} (w : Fin n → Fin k) (r : Fin k) :
    pos (snoc w r) (n + 1) = add (pos w n) r := by
  funext s
  have h := pos_succ (snoc w r) (Fin.last n) s
  rw [Fin.val_last] at h
  rw [h, pos_snoc w r le_rfl, add]
  simp only [snoc, Fin.snoc_last]

theorem isPath_iff_inside {n : ℕ} (w : Fin n → Fin k) :
    IsPath e w ↔ ∀ m ≤ n, Inside e (pos w m) := by
  constructor
  · exact fun h m _ => h m
  · intro h m
    rcases Nat.lt_or_ge n m with hm | hm
    · intro r s hrs
      rw [pos_of_le w hm.le, pos_of_le w hm.le]
      exact h n le_rfl r s hrs
    · exact h m hm

theorem isPath_snoc {n : ℕ} (w : Fin n → Fin k) (r : Fin k) :
    IsPath e (snoc w r) ↔ IsPath e w ∧ Inside e (add (pos w n) r) := by
  rw [isPath_iff_inside, isPath_iff_inside]
  constructor
  · intro h
    refine ⟨fun m hm => ?_, ?_⟩
    · rw [← pos_snoc w r hm]; exact h m (by omega)
    · rw [← pos_snoc_last]; exact h _ le_rfl
  · rintro ⟨h1, h2⟩ m hm
    rcases Nat.lt_or_ge n m with h | h
    · obtain rfl : m = n + 1 := by omega
      rw [pos_snoc_last]; exact h2
    · rw [pos_snoc w r h]; exact h1 m h

/-- `(res_r F)(w) = F(w r)`, and `0` if `w r` leaves the alcove. -/
def res {n : ℕ} (r : Fin k) (F : Path e k (n + 1) → R) (w : Path e k n) : R :=
  if h : IsPath e (snoc w.1 r) then F ⟨_, h⟩ else 0

theorem snoc_swap {n : ℕ} (w : Fin (n + 1) → Fin k) (r : Fin k) (i : Fin n) :
    snoc w r ∘ Equiv.swap i.castSucc.castSucc i.succ.castSucc
      = snoc (w ∘ Equiv.swap i.castSucc i.succ) r := by
  funext l
  refine Fin.lastCases ?_ (fun l => ?_) l
  · rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne (Fin.castSucc_lt_last _).ne'
      (Fin.castSucc_lt_last _).ne', snoc, snoc, Fin.snoc_last, Fin.snoc_last]
  · rw [Function.comp_apply, snoc, snoc, Fin.snoc_castSucc]
    have h : Equiv.swap i.castSucc.castSucc i.succ.castSucc l.castSucc
        = (Equiv.swap i.castSucc i.succ l).castSucc := by
      rcases eq_or_ne l i.castSucc with rfl | h1
      · rw [Equiv.swap_apply_left, Equiv.swap_apply_left]
      rcases eq_or_ne l i.succ with rfl | h2
      · rw [Equiv.swap_apply_right, Equiv.swap_apply_right]
      · rw [Equiv.swap_apply_of_ne_of_ne h1 h2, Equiv.swap_apply_of_ne_of_ne
          (fun h => h1 (Fin.castSucc_injective _ h)) fun h => h2 (Fin.castSucc_injective _ h)]
    rw [h, Fin.snoc_castSucc]
    rfl

theorem dst_snoc {n : ℕ} (w : Fin n → Fin k) (r : Fin k) (i j : Fin n) :
    dst (snoc w r) i.castSucc j.castSucc = dst w i j := by
  have h : ∀ i : Fin n, cnt (snoc w r) i.castSucc = cnt w i := fun i => by
    rw [cnt, cnt, Fin.coe_castSucc, pos_snoc w r i.isLt.le]
    simp only [snoc, Fin.snoc_castSucc]
  rw [dst, dst, h, h]

theorem res_gen {m : ℕ} (r : Fin k) (i : Fin m) (F : Path e k (m + 2) → R) :
    res r (genL (m + 1) D i.castSucc F) = genL m D i (res r F) := by
  funext w
  have hsw : pos (w.1 ∘ Equiv.swap i.castSucc i.succ) (m + 1) = pos w.1 (m + 1) := by
    funext s; exact pos_swap w.1 (by simp) (by simp; omega) s
  change res r (gen D i.castSucc.castSucc i.castSucc.succ F) w = gen D i.castSucc i.succ (res r F) w
  have hi : i.castSucc.succ = i.succ.castSucc := rfl
  rw [hi]
  by_cases h : IsPath e (snoc w.1 r)
  · have h2 := ((isPath_snoc _ _).1 h).2
    rw [res, dif_pos h, gen, gen, res, dif_pos h, dst_snoc]
    congr 1
    by_cases h3 : IsPath e (w.1 ∘ Equiv.swap i.castSucc i.succ)
    · have h4 : IsPath e (snoc (w.1 ∘ Equiv.swap i.castSucc i.succ) r) :=
        (isPath_snoc _ _).2 ⟨h3, by rw [hsw]; exact h2⟩
      have h5 : IsPath e (snoc w.1 r ∘ Equiv.swap i.castSucc.castSucc i.succ.castSucc) := by
        rw [snoc_swap]; exact h4
      rw [dif_pos h3, dif_pos h5, res, dif_pos h4]
      congr 2
      exact Subtype.ext (snoc_swap _ _ _)
    · have h5 : ¬IsPath e (snoc w.1 r ∘ Equiv.swap i.castSucc.castSucc i.succ.castSucc) := by
        rw [snoc_swap]; exact fun h => h3 ((isPath_snoc _ _).1 h).1
      rw [dif_neg h3, dif_neg h5]
  · rw [res, dif_neg h, gen, res, dif_neg h, mul_zero, zero_add]
    split_ifs with h3
    · have h4 : ¬IsPath e (snoc (w.1 ∘ Equiv.swap i.castSucc i.succ) r) := fun h5 =>
        h ((isPath_snoc _ _).2 ⟨w.2, by have := ((isPath_snoc _ _).1 h5).2; rwa [hsw] at this⟩)
      rw [res, dif_neg h4, mul_zero]
    · rfl

/-- **Restriction**: the first `m + 1` steps carry the action of `H_{m+1}`. -/
theorem res_alcRep {m : ℕ} (r : Fin k) (x : Hecke R D.q D.qi m) :
    ∀ F : Path e k (m + 2) → R, res r (alcRep W he (m + 1) (heckeIncl R D.q D.qi m x) F)
      = alcRep W he m x (res r F) := by
  have hadd : ∀ F G : Path e k (m + 2) → R, res r (F + G) = res r F + res r G := fun F G => by
    funext w; simp only [res, Pi.add_apply]; split_ifs <;> simp
  have hsmul : ∀ (a : R) (F : Path e k (m + 2) → R), res r (a • F) = a • res r F := fun a F => by
    funext w; simp only [res, Pi.smul_apply]; split_ifs <;> simp
  induction x using hecke_induction with
  | h1 => intro F; rw [map_one, map_one, map_one]; rfl
  | hσ i =>
    intro F
    rw [heckeIncl_σ, alcRep_σ, alcRep_σ]
    exact res_gen r i F
  | hm x y hx hy =>
    intro F
    rw [map_mul, map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, hx, hy]
  | ha x y hx hy =>
    intro F
    rw [map_add, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, hadd, hx, hy]
  | hs a x hx =>
    intro F
    rw [map_smul, map_smul, map_smul, LinearMap.smul_apply, LinearMap.smul_apply, hsmul, hx]

/-- The path `w r`. -/
def app {n : ℕ} (w : Path e k n) (r : Fin k) (h : IsPath e (snoc w.1 r)) : Path e k (n + 1) := ⟨_, h⟩

/-- A sum over the paths with one more step. -/
theorem sum_paths {n : ℕ} (F : Path e k (n + 1) → R) :
    ∑ w, F w = ∑ w : Path e k n, ∑ r, if h : IsPath e (snoc w.1 r) then F ⟨_, h⟩ else 0 := by
  rw [← sum_product']
  symm
  refine sum_of_injOn_aux F
where
  sum_of_injOn_aux (F : Path e k (n + 1) → R) :
      ∑ x : Path e k n × Fin k, (if h : IsPath e (snoc x.1.1 x.2) then F ⟨_, h⟩ else 0) = ∑ w, F w := by
    have h1 : ∀ w : Path e k (n + 1), IsPath e (fun i : Fin n => w.1 i.castSucc) ∧
        snoc (fun i : Fin n => w.1 i.castSucc) (w.1 (Fin.last n)) = w.1 := fun w => by
      have h2 : snoc (fun i : Fin n => w.1 i.castSucc) (w.1 (Fin.last n)) = w.1 := by
        funext l
        refine Fin.lastCases ?_ (fun l => ?_) l
        · simp only [snoc, Fin.snoc_last]
        · simp only [snoc, Fin.snoc_castSucc]
      exact ⟨((isPath_snoc _ _).1 (by rw [h2]; exact w.2)).1, h2⟩
    symm
    refine sum_of_injOn (fun w => (⟨_, (h1 w).1⟩, w.1 (Fin.last n))) ?_ ?_ ?_ ?_
    · intro w _ w' _ h
      apply Subtype.ext
      rw [← (h1 w).2, ← (h1 w').2]
      have h3 := congrArg (fun x : Path e k n × Fin k => x.1.1) h
      have h4 := congrArg Prod.snd h
      simp only at h3 h4
      rw [h3, h4]
    · exact fun _ _ => mem_coe.2 (mem_univ _)
    · rintro ⟨w, r⟩ _ h
      refine dif_neg fun h2 => h ⟨⟨_, h2⟩, mem_coe.2 (mem_univ _), ?_⟩
      refine Prod.ext (Subtype.ext ?_) ?_
      · funext i; simp only [snoc, Fin.snoc_castSucc]
      · simp only [snoc, Fin.snoc_last]
    · intro w _
      have h3 : IsPath e (snoc (fun i : Fin n => w.1 i.castSucc) (w.1 (Fin.last n))) := by
        rw [(h1 w).2]; exact w.2
      rw [dif_pos h3]
      exact congrArg F (Subtype.ext (h1 w).2.symm)

end Rep

/-! ## Wenzl's form of the scalars -/

section Scalars

variable {u : Rˣ}

/-- Hoefsmit's diagonal entry of `σ_i` in terms of Wenzl's `a_d`, in the range `|x| ≤ N`. -/
theorem aR_eq_coeff_of_le {N : ℕ} (h : SeparatedUpTo u N) (hN : 2 ≤ N) {x : ℤ} (hx : x ≠ 0)
    (hb : x.natAbs ≤ N) : aR u (fun x => Ring.inverse (qpow2 u x - 1)) x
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

/-- The parameter is a root of unity of order `e`, and the units that are needed. -/
structure Root (u : Rˣ) (e : ℕ) : Prop where
  three_le : 3 ≤ e
  sep : SeparatedUpTo u (e - 1)
  root : qpow2 u e = 1

theorem coeff_neg_one (q qi : R) : coeff q qi (-1) = 0 := by
  rw [coeff, neg_add_cancel, num_zero, zero_mul, mul_zero]

theorem Root.isUnit_sub_inv (h : Root u e) : IsUnit ((u : R) - ((u⁻¹ : Rˣ) : R)) := by
  have h1 := isUnit_br h.sep one_ne_zero (by have := h.three_le; simp; omega)
  simpa [br] using h1

theorem Root.coeff_wall (h : Root u e) : coeff (u : R) ((u⁻¹ : Rˣ) : R) (e - 1) = 0 := by
  have h1 := sub_mul_num u (e : ℤ)
  change _ = qpow2 u e - 1 at h1
  rw [h.root, sub_self] at h1
  rw [coeff, sub_add_cancel, (h.isUnit_sub_inv.mul_right_eq_zero).1 h1, zero_mul, mul_zero]

/-- The off-diagonal coefficients: `s(d) s(-d) = a_d a_{-d}`, and zero on the walls. -/
structure AlcCouplings (u : Rˣ) (e : ℕ) (s : ℤ → R) : Prop where
  one : s 1 = 0
  neg_one : s (-1) = 0
  wall : s (e - 1) = 0
  neg_wall : s (-(e - 1)) = 0
  mul : ∀ d : ℤ, d ≠ 0 → d.natAbs ≤ e - 1 →
    s d * s (-d) = coeff (u : R) ((u⁻¹ : Rˣ) : R) d * coeff (u : R) ((u⁻¹ : Rˣ) : R) (-d)

theorem walls_wenzlScalars (h : Root u e) {s : ℤ → R} (hs : AlcCouplings u e s) :
    Walls (wenzlScalars u s) e := by
  have h3 := h.three_le
  have L : (hoefsmitScalars u fun x => Ring.inverse (qpow2 u x - 1)).Bounded (e - 1) :=
    hoefsmitScalars_bounded u (by omega) fun x hx hb => Ring.mul_inverse_cancel _ (h.sep x hx hb)
  have hq : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv u
  refine ⟨⟨hq, L.a_add_neg, ?_, ?_, fun x hx hb => ?_, L.yb, L.e_zero, L.a_e⟩, ?_, ?_⟩
  · change -((u + ((u⁻¹ : Rˣ) : R)) * s (-1)) = 0
    rw [hs.neg_one, mul_zero, neg_zero]
  · change -((u + ((u⁻¹ : Rˣ) : R)) * s (- -1)) = 0
    rw [neg_neg, hs.one, mul_zero, neg_zero]
  · have e1 := hs.mul x hx hb
    have e2 := L.a_add_neg x hx hb
    change aR u (fun x => Ring.inverse (qpow2 u x - 1)) x
      + aR u (fun x => Ring.inverse (qpow2 u x - 1)) (-x) = (u : R) - ((u⁻¹ : Rˣ) : R) at e2
    change -((u + ((u⁻¹ : Rˣ) : R)) * s (-x)) * -((u + ((u⁻¹ : Rˣ) : R)) * s (- -x))
      = aR u (fun x => Ring.inverse (qpow2 u x - 1)) x
        * aR u (fun x => Ring.inverse (qpow2 u x - 1)) (-x) + 1
    rw [aR_eq_coeff_of_le h.sep (by omega) hx hb,
      aR_eq_coeff_of_le h.sep (by omega) (by omega : -x ≠ 0) (by omega), neg_neg] at e2 ⊢
    linear_combination (u + ((u⁻¹ : Rˣ) : R)) ^ 2 * e1 - (u : R) * e2 + hq
  · change -((u + ((u⁻¹ : Rˣ) : R)) * s (-(e - 1))) = 0
    rw [hs.neg_wall, mul_zero, neg_zero]
  · change -((u + ((u⁻¹ : Rˣ) : R)) * s (- -(e - 1))) = 0
    rw [neg_neg, hs.wall, mul_zero, neg_zero]

variable (h : Root u e) {s : ℤ → R} (hs : AlcCouplings u e s) (m : ℕ)

variable (k) in
/-- **The representation `π^{(k,e)}`** of `H_{m+1}`. -/
noncomputable def piRep : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m →ₐ[R]
    Module.End R (Path e k (m + 1) → R) := alcRep (walls_wenzlScalars h hs) h.three_le m

/-- The action of the projections. -/
theorem piRep_projGen (i : Fin m) (F : Path e k (m + 1) → R) (w : Path e k (m + 1)) :
    piRep k h hs m (projGen (u : R) ((u⁻¹ : Rˣ) : R) i) F w
      = coeff (u : R) ((u⁻¹ : Rˣ) : R) (-dst w.1 i.castSucc i.succ) * F w
        + if hw : IsPath e (w.1 ∘ Equiv.swap i.castSucc i.succ) then
          s (dst w.1 i.castSucc i.succ) * F ⟨_, hw⟩ else 0 := by
  have h3 := h.three_le
  have h2 : IsUnit (1 + (u : R) ^ 2) := by
    simpa [Finset.sum_range_succ] using SeparatedUpTo.regular h.sep 2 (by omega) (by omega)
  have e1 := Ring.mul_inverse_cancel _ h2
  have hq : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv u
  have hd := dst_ne w.2 (i := i.castSucc) (j := i.succ) (by simp) h3
  have hσ : piRep k h hs m (Hecke.σ R (u : R) ((u⁻¹ : Rˣ) : R) m i)
      = genL m (wenzlScalars u s) i := alcRep_σ (walls_wenzlScalars h hs) h.three_le m i
  rw [projGen, map_smul, map_sub, map_smul, map_smul, map_one, hσ]
  simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.one_apply, Pi.smul_apply,
    Pi.sub_apply, smul_eq_mul]
  change Ring.inverse (1 + (u : R) ^ 2) * ((u : R) ^ 2 * F w - u *
    (aR u (fun x => Ring.inverse (qpow2 u x - 1)) (dst w.1 i.castSucc i.succ) * F w + if hw : _ then
      -((u + ((u⁻¹ : Rˣ) : R)) * s (- -dst w.1 i.castSucc i.succ)) * F ⟨_, hw⟩ else 0)) = _
  rw [aR_eq_coeff_of_le h.sep (by omega) hd.1 hd.2, neg_neg]
  split_ifs with hw
  · linear_combination (coeff (u : R) ((u⁻¹ : Rˣ) : R) (-dst w.1 i.castSucc i.succ) * F w
      + s (dst w.1 i.castSucc i.succ) * F ⟨_, hw⟩) * (e1 + Ring.inverse (1 + (u : R) ^ 2) * hq)
  · linear_combination (coeff (u : R) ((u⁻¹ : Rˣ) : R) (-dst w.1 i.castSucc i.succ) * F w)
      * (e1 + Ring.inverse (1 + (u : R) ^ 2) * hq)

/-! ## The trace -/

variable (u e k) in
/-- `W = [k]^{-n} dim λ / dim ∅`. -/
noncomputable def wt {n : ℕ} (w : Path e k n) : R :=
  (br u 1 * Ring.inverse (br u k)) ^ n * (Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ)))
    * dim u (pos w.1 n)

variable (k) in
/-- The trace of `H_{m+1}`. -/
noncomputable def alcTr : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m →ₗ[R] R :=
  ∑ w : Path e k (m + 1), wt e k u w • (LinearMap.proj w ∘ₗ
    (LinearMap.applyₗ (Pi.single w 1)) ∘ₗ (piRep k h hs m).toLinearMap)

theorem alcTr_apply (x) : alcTr k h hs m x
    = ∑ w : Path e k (m + 1), wt e k u w * piRep k h hs m x (Pi.single w 1) w := by
  simp only [alcTr, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
  rfl

theorem alcTr_mul_comm (x y) : alcTr k h hs m (x * y) = alcTr k h hs m (y * x) := by
  let W : Module.End R (Path e k (m + 1) → R) := LinearMap.pi fun w => wt e k u w • LinearMap.proj w
  have hW : ∀ (F : Path e k (m + 1) → R) w, W F w = wt e k u w * F w := fun _ _ => rfl
  have ht : ∀ x, alcTr k h hs m x = LinearMap.trace R _ (W * piRep k h hs m x) := fun x => by
    rw [alcTr_apply, trace_eq_sum_apply]
    rfl
  have hc : ∀ x, W * piRep k h hs m x = piRep k h hs m x * W := fun x => by
    induction x using hecke_induction with
    | h1 => rw [map_one, mul_one, one_mul]
    | hσ i =>
      have hσ : piRep k h hs m (Hecke.σ R (u : R) ((u⁻¹ : Rˣ) : R) m i)
          = genL m (wenzlScalars u s) i := alcRep_σ (walls_wenzlScalars h hs) h.three_le m i
      rw [hσ]
      refine LinearMap.ext fun F => funext fun w => ?_
      change wt e k u w * gen _ _ _ F w = gen _ _ _ (W F) w
      simp only [gen, hW]
      have h1 : ∀ hw, wt e k u (⟨w.1 ∘ Equiv.swap i.castSucc i.succ, hw⟩ : Path e k (m + 1))
          = wt e k u w := fun hw => by
        rw [wt, wt]
        congr 2
        funext r
        exact pos_swap w.1 (by simp) (by simp; omega) r
      split_ifs with hw
      · rw [h1]; ring
      · ring
    | hm x y hx hy => rw [map_mul, ← mul_assoc, hx, mul_assoc, hy, mul_assoc]
    | ha x y hx hy => rw [map_add, mul_add, add_mul, hx, hy]
    | hs a x hx => rw [map_smul, mul_smul_comm, smul_mul_assoc, hx]
  have e1 : W * piRep k h hs m (x * y) = piRep k h hs m x * (W * piRep k h hs m y) := by
    rw [map_mul (piRep k h hs m), ← mul_assoc, hc, mul_assoc]
  have e2 : W * piRep k h hs m (y * x) = W * piRep k h hs m y * piRep k h hs m x := by
    rw [map_mul (piRep k h hs m), mul_assoc]
  rw [ht, ht, e1, e2]
  exact LinearMap.trace_mul_comm R _ _

variable (hk : 1 ≤ k) (hke : k < e)

include h hk hke in
theorem isUnit_br_k : IsUnit (br u (k : ℤ)) := isUnit_br h.sep (by omega) (by simp; omega)

theorem pos_path_zero (w : Fin 0 → Fin k) : pos w 0 = fun r : Fin k => -((r : ℕ) : ℤ) :=
  funext fun r => pos_zero w r

include h hk hke in
/-- The weights of the extensions of a path add up to its weight. -/
theorem sum_wt {n : ℕ} (w : Path e k n) :
    (∑ r, if hr : IsPath e (snoc w.1 r) then wt e k u ⟨_, hr⟩ else 0) = wt e k u w := by
  have hin := (isPath_iff_inside _).1 w.2 n le_rfl
  have h1 : ∀ r, (if hr : IsPath e (snoc w.1 r) then wt e k u ⟨_, hr⟩ else 0)
      = (br u 1 * Ring.inverse (br u k)) ^ (n + 1)
        * (Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ))) * dim u (add (pos w.1 n) r) := by
    intro r
    split_ifs with hr
    · rw [wt, pos_snoc_last]
    · rw [dim_add_eq_zero h.root hin fun h4 => hr ((isPath_snoc _ _).2 ⟨w.2, h4⟩), mul_zero]
  rw [sum_congr rfl fun r _ => h1 r, ← mul_sum, wt]
  have h2 := sum_dim h.sep hin
  have h3 := Ring.mul_inverse_cancel _ (isUnit_br_k h hk hke)
  rw [pow_succ]
  linear_combination ((br u 1 * Ring.inverse (br u k)) ^ n
    * (Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ)))) * (Ring.inverse (br u k) * h2
      + dim u (pos w.1 n) * h3)

include hke in
theorem isPath_empty (w : Fin 0 → Fin k) : IsPath e w := by
  rw [isPath_iff_inside]
  intro m hm r s hrs
  obtain rfl : m = 0 := by omega
  rw [pos_zero, pos_zero]
  have := s.isLt
  have : (r : ℕ) < s := hrs
  omega

include h hk hke in
theorem sum_wt_eq_one : ∀ n, ∑ w : Path e k n, wt e k u w = 1
  | 0 => by
    let w0 : Path e k 0 := ⟨fun i => i.elim0, isPath_empty hke _⟩
    have h1 : ∀ w : Path e k 0, w = w0 := fun w => Subtype.ext (funext fun i => i.elim0)
    rw [sum_eq_single w0 (fun w _ hw => absurd (h1 w) hw) fun h => absurd (mem_univ _) h, wt,
      pow_zero, one_mul, pos_path_zero]
    refine Ring.inverse_mul_cancel _ ?_
    have h2 := (isPath_iff_inside _).1 w0.2 0 le_rfl
    rw [pos_path_zero] at h2
    exact isUnit_dim h.sep h2
  | n + 1 => by
    rw [sum_paths, sum_congr rfl fun w _ => sum_wt h hk hke w]
    exact sum_wt_eq_one n

/-- The diagonal entries of an element of `H_{m+1}` do not see the last step. -/
theorem piRep_incl_apply (x : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m) (w : Path e k (m + 1)) (r : Fin k)
    (hr : IsPath e (snoc w.1 r)) (F : Path e k (m + 2) → R) :
    piRep k h hs (m + 1) (heckeIncl R (u : R) ((u⁻¹ : Rˣ) : R) m x) F ⟨_, hr⟩
      = piRep k h hs m x (res r F) w := by
  have h1 := congrFun (res_alcRep (walls_wenzlScalars h hs) h.three_le r x F) w
  rw [res, dif_pos hr] at h1
  exact h1

theorem snoc_injective {n : ℕ} {w v : Path e k n} {r : Fin k} (h : snoc v.1 r = snoc w.1 r) :
    v = w := Subtype.ext (funext fun i => by
  have := congrFun h i.castSucc
  simpa only [snoc, Fin.snoc_castSucc] using this)

theorem res_single {n : ℕ} (w : Path e k n) (r : Fin k) (hr : IsPath e (snoc w.1 r)) :
    res r (Pi.single (⟨_, hr⟩ : Path e k (n + 1)) (1 : R)) = Pi.single w 1 := by
  funext v
  by_cases hv : v = w
  · subst hv; rw [res, dif_pos hr, Pi.single_eq_same, Pi.single_eq_same]
  · rw [Pi.single_eq_of_ne hv, res]
    split_ifs with h
    · exact Pi.single_eq_of_ne (fun h1 => hv (snoc_injective (congrArg Subtype.val h1))) _
    · rfl

include hk hke in
theorem alcTr_incl (x : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m) :
    alcTr k h hs (m + 1) (heckeIncl R (u : R) ((u⁻¹ : Rˣ) : R) m x) = alcTr k h hs m x := by
  rw [alcTr_apply, alcTr_apply, sum_paths]
  refine sum_congr rfl fun w _ => ?_
  rw [← sum_wt h hk hke w, sum_mul]
  refine sum_congr rfl fun r _ => ?_
  split_ifs with hr
  · rw [piRep_incl_apply, res_single]
  · rw [zero_mul]

variable (k) in
/-- **The trace on the tower** with the weights `W`. -/
noncomputable def alcTrace : TraceTower (u : R) ((u⁻¹ : Rˣ) : R) where
  tr := alcTr k h hs
  tr_one m := by
    rw [alcTr_apply, map_one]
    simp only [Module.End.one_apply, Pi.single_eq_same, mul_one]
    exact sum_wt_eq_one h hk hke (m + 1)
  tr_cyclic := alcTr_mul_comm h hs
  tr_incl m := alcTr_incl h hs m hk hke

/-- `a_d = u [d+1] / ((1 + u²) [d])`. -/
theorem coeff_mul_br (h : Root u e) {d : ℤ} (hd : d ≠ 0) (hb : d.natAbs ≤ e - 1) :
    (1 + (u : R) ^ 2) * br u d * coeff (u : R) ((u⁻¹ : Rˣ) : R) d = u * br u (d + 1) := by
  have h3 := h.three_le
  have h2 : IsUnit (1 + (u : R) ^ 2) := by
    simpa [Finset.sum_range_succ] using SeparatedUpTo.regular h.sep 2 (by omega) (by omega)
  have hn : IsUnit (num (u : R) ((u⁻¹ : Rˣ) : R) d) :=
    isUnit_num u.mul_inv (SeparatedUpTo.regular h.sep) hd hb
  have e1 := Ring.mul_inverse_cancel _ h2
  have e2 := Ring.mul_inverse_cancel _ hn
  have b1 : ((u ^ d : Rˣ) : R) * br u d = ((u : R) - ((u⁻¹ : Rˣ) : R))
      * num (u : R) ((u⁻¹ : Rˣ) : R) d := by
    rw [sub_mul_num, br, mul_sub, ← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add,
      add_neg_cancel, zpow_zero, Units.val_one, show d + d = 2 * d by ring]
  have b2 : ((u ^ d : Rˣ) : R) * (u * br u (d + 1)) = ((u : R) - ((u⁻¹ : Rˣ) : R))
      * num (u : R) ((u⁻¹ : Rˣ) : R) (d + 1) := by
    have e3 : ((u ^ d : Rˣ) : R) * (u : R) = ((u ^ (d + 1) : Rˣ) : R) := by
      rw [zpow_add_one, Units.val_mul]
    rw [sub_mul_num, ← mul_assoc, e3, br, mul_sub, ← Units.val_mul, ← Units.val_mul, ← zpow_add,
      ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one, show d + 1 + (d + 1) = 2 * (d + 1) by ring]
  apply (Units.isUnit (u ^ d)).mul_left_cancel
  rw [b2, coeff]
  linear_combination ((1 + (u : R) ^ 2) * Ring.inverse (1 + (u : R) ^ 2)
      * num (u : R) ((u⁻¹ : Rˣ) : R) (d + 1) * Ring.inverse (num (u : R) ((u⁻¹ : Rˣ) : R) d)) * b1
    + ((u : R) - ((u⁻¹ : Rˣ) : R)) * num (u : R) ((u⁻¹ : Rˣ) : R) (d + 1) * (e1
      + (1 + (u : R) ^ 2) * Ring.inverse (1 + (u : R) ^ 2) * e2)

include hk in
/-- `a_{-k}(q) = u [k-1] / ((1 + u²) [k])`. -/
theorem coeff_neg_k (h : Root u e) (hke : k < e) :
    (1 + (u : R) ^ 2) * br u k * coeff (u : R) ((u⁻¹ : Rˣ) : R) (-k) = u * br u (k - 1) := by
  have h1 := coeff_mul_br h (d := -k) (by omega) (by omega)
  rw [br_neg, show (-(k : ℤ) + 1) = -(k - 1) by ring, br_neg] at h1
  linear_combination -h1

/-- The axial distance of the last two boxes. -/
theorem dst_snoc_last {m : ℕ} (w : Fin (m + 1) → Fin k) (r : Fin k) :
    -dst (snoc w r) (Fin.last m).castSucc (Fin.last m).succ
      = pos w (m + 1) (w (Fin.last m)) - 1 - pos w (m + 1) r := by
  let t := w (Fin.last m)
  have hx : pos w (m + 1) = add (pos w m) t := by
    funext r
    have := pos_succ w (Fin.last m) r
    rw [Fin.val_last] at this
    rw [this, add]
  have h4 : cnt (snoc w r) (Fin.last m).castSucc = pos w (m + 1) t - 1 := by
    rw [cnt, Fin.coe_castSucc, Fin.val_last, pos_snoc w r (Nat.le_succ m), hx]
    simp only [snoc, Fin.snoc_castSucc, add, if_true, t]
    ring
  have h5 : cnt (snoc w r) (Fin.last m).succ = pos w (m + 1) r := by
    rw [Fin.succ_last, cnt, Fin.val_last, pos_snoc w r le_rfl]
    simp only [snoc, Fin.snoc_last]
  rw [dst, h4, h5]; ring

/-- The diagonal entries of `π(x e_{m+1})` for `x ∈ H_{m+1}(q)`, summed over the extensions of a path with a
weight that depends only on the end point. -/
theorem sum_ext_projGen (V : (Fin k → ℤ) → R) (m : ℕ) (x : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m)
    (w : Path e k (m + 1)) :
    (∑ r, if hr : IsPath e (snoc w.1 r) then V (pos (snoc w.1 r) (m + 2))
        * piRep k h hs (m + 1) (heckeIncl R (u : R) ((u⁻¹ : Rˣ) : R) m x
          * projGen (u : R) ((u⁻¹ : Rˣ) : R) (Fin.last m)) (Pi.single ⟨_, hr⟩ 1) ⟨_, hr⟩ else 0)
      = piRep k h hs m x (Pi.single w 1) w
        * ∑ r, if Inside e (add (pos w.1 (m + 1)) r) then
            coeff (u : R) ((u⁻¹ : Rˣ) : R)
              (pos w.1 (m + 1) (w.1 (Fin.last m)) - 1 - pos w.1 (m + 1) r)
              * V (add (pos w.1 (m + 1)) r) else 0 := by
  rw [mul_sum]
  refine sum_congr rfl fun r _ => ?_
  by_cases hr : IsPath e (snoc w.1 r)
  · rw [dif_pos hr, if_pos ((isPath_snoc _ _).1 hr).2, map_mul, Module.End.mul_apply,
      piRep_incl_apply]
    have h6 : res r (piRep k h hs (m + 1) (projGen (u : R) ((u⁻¹ : Rˣ) : R) (Fin.last m))
        (Pi.single ⟨_, hr⟩ 1))
        = coeff (u : R) ((u⁻¹ : Rˣ) : R) (pos w.1 (m + 1) (w.1 (Fin.last m)) - 1 - pos w.1 (m + 1) r)
          • Pi.single w (1 : R) := by
      funext v
      rw [res, Pi.smul_apply, smul_eq_mul]
      by_cases hv : IsPath e (snoc v.1 r)
      · rw [dif_pos hv, piRep_projGen]
        have h7 : (if hw : IsPath e (snoc v.1 r ∘ Equiv.swap (Fin.last m).castSucc (Fin.last m).succ)
            then s (dst (snoc v.1 r) (Fin.last m).castSucc (Fin.last m).succ)
              * (Pi.single (⟨_, hr⟩ : Path e k (m + 2)) (1 : R) : _ → R) ⟨_, hw⟩ else 0) = 0 := by
          split_ifs with hw
          · by_cases h8 : (⟨_, hw⟩ : Path e k (m + 2)) = ⟨_, hr⟩
            · have h9 := congrFun (congrArg Subtype.val h8) (Fin.last (m + 1))
              simp only [Function.comp_apply] at h9
              rw [← Fin.succ_last, Equiv.swap_apply_right] at h9
              have h10 : dst (snoc v.1 r) (Fin.last m).castSucc (Fin.last m).succ = 1 := by
                rw [dst_eq (by simp), if_pos]
                rw [h9, Fin.succ_last]
                simp only [snoc, Fin.snoc_last]
              rw [h10, hs.one, zero_mul]
            · rw [Pi.single_eq_of_ne h8, mul_zero]
          · rfl
        rw [h7, add_zero]
        by_cases hvw : v = w
        · subst hvw; rw [Pi.single_eq_same, Pi.single_eq_same, dst_snoc_last]
        · rw [Pi.single_eq_of_ne hvw, Pi.single_eq_of_ne
            (fun h1 => hvw (snoc_injective (congrArg Subtype.val h1))), mul_zero, mul_zero]
      · have hvw : v ≠ w := fun h1 => hv (h1 ▸ hr)
        rw [dif_neg hv, Pi.single_eq_of_ne hvw, mul_zero]
    rw [h6, map_smul, Pi.smul_apply, smul_eq_mul, pos_snoc_last]
    ring
  · rw [dif_neg hr, if_neg fun h4 => hr ((isPath_snoc _ _).2 ⟨w.2, h4⟩), mul_zero]

include hk hke in
/-- **`alcTrace` is a Markov trace with `tr(e_n) = a_{-k}(q)`.** -/
theorem alcTrace_isMarkov : (alcTrace k h hs hk hke).IsMarkov
    (coeff (u : R) ((u⁻¹ : Rˣ) : R) (-k)) := by
  intro m x
  change alcTr k h hs (m + 1) _ = _ * alcTr k h hs m x
  rw [alcTr_apply, alcTr_apply, sum_paths, mul_sum]
  refine sum_congr rfl fun w _ => ?_
  have h3 := h.three_le
  have h2 : IsUnit (1 + (u : R) ^ 2) := by
    simpa [Finset.sum_range_succ] using SeparatedUpTo.regular h.sep 2 (by omega) (by omega)
  let t := w.1 (Fin.last m)
  have hin := (isPath_iff_inside _).1 w.2
  have hx : pos w.1 (m + 1) = add (pos w.1 m) t := by
    funext r
    have := pos_succ w.1 (Fin.last m) r
    rw [Fin.val_last] at this
    rw [this, add]
  have key := sum_ext_projGen h hs (fun x => (br u 1 * Ring.inverse (br u k)) ^ (m + 2)
    * (Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ))) * dim u x) m x w
  refine (sum_congr rfl fun r _ => ?_).trans (key.trans ?_)
  · split_ifs
    · rw [wt]
    · rfl
  have e1 : (∑ r, if Inside e (add (pos w.1 (m + 1)) r) then
        coeff (u : R) ((u⁻¹ : Rˣ) : R) (pos w.1 (m + 1) t - 1 - pos w.1 (m + 1) r)
          * ((br u 1 * Ring.inverse (br u k)) ^ (m + 2)
            * (Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ))) * dim u (add (pos w.1 (m + 1)) r)) else 0)
      = (br u 1 * Ring.inverse (br u k)) ^ (m + 2)
        * (Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ)))
        * ∑ r, if Inside e (add (pos w.1 (m + 1)) r) then
            coeff (u : R) ((u⁻¹ : Rˣ) : R) (pos w.1 (m + 1) t - 1 - pos w.1 (m + 1) r)
              * dim u (add (pos w.1 (m + 1)) r) else 0 := by
    rw [mul_sum]
    exact sum_congr rfl fun r _ => by split_ifs <;> ring
  rw [e1, wt]
  have h4 := sum_coeff_dim h.sep h2 h.root h3 (hin (m + 1) le_rfl) t (hin m (Nat.le_succ m)) hx
  have h5 := coeff_neg_k hk h hke
  have h6 := Ring.mul_inverse_cancel _ (isUnit_br_k h hk hke)
  have h7 := Ring.mul_inverse_cancel _ h2
  set S := ∑ r, (if Inside e (add (pos w.1 (m + 1)) r) then
            coeff (u : R) ((u⁻¹ : Rˣ) : R) (pos w.1 (m + 1) t - 1 - pos w.1 (m + 1) r)
              * dim u (add (pos w.1 (m + 1)) r) else 0)
  set A := (br u 1 * Ring.inverse (br u k)) ^ (m + 1)
  set B := Ring.inverse (dim u fun r : Fin k => -((r : ℕ) : ℤ))
  set P := piRep k h hs m x (Pi.single w 1) w
  set d := dim u (pos w.1 (m + 1))
  set c := coeff (u : R) ((u⁻¹ : Rˣ) : R) (-k)
  have h8 : br u 1 * Ring.inverse (br u k) * S = c * d := by
    set V := Ring.inverse (1 + (u : R) ^ 2)
    linear_combination (V * Ring.inverse (br u k)) * h4 - (V * Ring.inverse (br u k) * d) * h5
      - (br u 1 * Ring.inverse (br u k) * S) * h7 + (c * d) * h6
      + (c * d * br u k * Ring.inverse (br u k)) * h7
  rw [pow_succ]
  linear_combination (A * B * P) * h8

end Scalars

end QOU.WenzlPath.Alcove
