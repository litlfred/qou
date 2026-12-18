import QOU.FluidDynamics.AetherTLCellStates
import HeckeTemperleyLieb.TemperleyLiebAlgebra
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.StdBasis

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The link-state representation of `TLFin` and its cell characters

Over any commutative ring `K` with loop value `δ`:

Every operator is an endomorphism of the free module `LS L → K`, read through its entries
`ent f a b` (the `a`-coordinate of `f` applied to the `b`-th basis vector); no coordinate matrix
type is used.

* `gen δ x y`: the endomorphism given by the cup-cap at adjacent points on the link states
  (monomial: each link state goes to `coef · act`). `gen_sq`, `gen_adj₁`, `gen_adj₂`, `gen_far` are the
  Temperley–Lieb relations `e² = δe`, `e_i e_{i±1} e_i = e_i`, and far commutation.
* `rep δ n : TLFin K δ n →ₐ[K] Module.End K (LS (n + 1) → K)`, built with `lift`, with
  `e_i ↦` the cup-cap at points `i, i + 1`.
* `rep_block`: the representation preserves the number of defects `nd`, so the span of the link
  states with `j` defects is a submodule. `cellRep δ n j` is the cell (standard) module
  `W_{n+1, j}` as an algebra map to `Module.End K (Cell n j → K)`.
* `cellChar δ n x j`: the cell character, `LinearMap.trace` of `x` on `W_{n+1, j}`; `cellChar_eq_zero`
  for `j > n + 1`.

The branching rule and the tower are in `QOU.FluidDynamics.AetherTLCellTower`.
-/

namespace QOU.FluidDynamics.AetherTLCell

open Finset QOU.MathlibExt.TemperleyLieb

variable {L : ℕ}

instance : DecidablePred (IsLS (L := L)) := fun p => by
  unfold IsLS Inv NoFix Pl; exact instDecidableAnd

/-- The link states on `L` points. -/
def LS (L : ℕ) := {p : Conf L // IsLS p}

noncomputable instance : Fintype (LS L) := Subtype.fintype _

instance : DecidableEq (LS L) := inferInstanceAs (DecidableEq {p : Conf L // IsLS p})

theorem LS.ext {w w' : LS L} (h : w.1 = w'.1) : w = w' := Subtype.ext h

/-! ## Endomorphisms of a free module of finite rank, through their entries -/

section Ent

variable {K : Type*} [CommRing K] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The `(a, b)` entry of an endomorphism `f` of `ι → K`: the `a`-coordinate of `f` applied to
the `b`-th standard basis vector. -/
def ent (f : Module.End K (ι → K)) (a b : ι) : K := f (Pi.single b 1) a

theorem single_eq_smul (g : ι → K) (b : ι) :
    (Pi.single b (g b) : ι → K) = g b • (Pi.single b (1 : K) : ι → K) := by
  ext c
  by_cases h : c = b
  · subst h; simp
  · simp [Pi.single_apply, h]

theorem apply_eq_sum (f : Module.End K (ι → K)) (g : ι → K) (a : ι) :
    f g a = ∑ b, ent f a b * g b := by
  conv_lhs => rw [← Finset.univ_sum_single g]
  rw [map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [single_eq_smul, map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]
  rfl

theorem ent_mul (f g : Module.End K (ι → K)) (a b : ι) :
    ent (f * g) a b = ∑ c, ent f a c * ent g c b :=
  apply_eq_sum f _ a

@[simp] theorem ent_add (f g : Module.End K (ι → K)) (a b : ι) :
    ent (f + g) a b = ent f a b + ent g a b := rfl

@[simp] theorem ent_zero (a b : ι) : ent (0 : Module.End K (ι → K)) a b = 0 := rfl

theorem ent_smul (r : K) (f : Module.End K (ι → K)) (a b : ι) :
    ent (r • f) a b = r * ent f a b := rfl

theorem ent_one (a b : ι) : ent (1 : Module.End K (ι → K)) a b = if a = b then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_one_self (a : ι) : ent (1 : Module.End K (ι → K)) a a = 1 := by
  rw [ent_one, if_pos rfl]

theorem ent_algebraMap (r : K) (a b : ι) :
    ent (algebraMap K (Module.End K (ι → K)) r) a b = if a = b then r else 0 := by
  rw [Algebra.algebraMap_eq_smul_one, ent_smul, ent_one]
  split_ifs <;> simp

theorem ent_ext {f g : Module.End K (ι → K)} (h : ∀ a b, ent f a b = ent g a b) : f = g := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [apply_eq_sum, apply_eq_sum]
  exact Finset.sum_congr rfl fun b _ => by rw [h]

/-- The endomorphism of `ι → K` with prescribed entries. -/
def ofEnt (m : ι → ι → K) : Module.End K (ι → K) where
  toFun g a := ∑ b, m a b * g b
  map_add' g h := funext fun a => by simp [mul_add, Finset.sum_add_distrib]
  map_smul' r g := funext fun a => by
    simp [Finset.mul_sum, mul_left_comm]

@[simp] theorem ent_ofEnt (m : ι → ι → K) (a b : ι) : ent (ofEnt m) a b = m a b := by
  simp [ent, ofEnt, Pi.single_apply]

/-- **The trace of an endomorphism is the sum of its diagonal entries.** -/
theorem trace_eq_sum_ent (f : Module.End K (ι → K)) :
    LinearMap.trace K (ι → K) f = ∑ a, ent f a a := by
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K ι)]
  refine Finset.sum_congr rfl fun a _ => ?_
  show (LinearMap.toMatrix (Pi.basisFun K ι) (Pi.basisFun K ι)) f a a = _
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]
  rfl

end Ent

/-! ## Monomial endomorphisms -/

section Mono

variable {K : Type*} [CommRing K]

/-- The endomorphism sending the basis vector `p` to `c p • f p`. Every generator acts this
way. -/
noncomputable def mono (f : Conf L → Conf L) (c : Conf L → K) : Module.End K (LS L → K) :=
  ofEnt fun w' w => if w'.1 = f w.1 then c w.1 else 0

@[simp] theorem ent_mono (f : Conf L → Conf L) (c : Conf L → K) (w' w : LS L) :
    ent (mono f c) w' w = if w'.1 = f w.1 then c w.1 else 0 := ent_ofEnt _ _ _

theorem mono_mul (f g : Conf L → Conf L) (c d : Conf L → K)
    (hg : ∀ p, IsLS p → IsLS (g p)) :
    mono f c * mono g d = mono (f ∘ g) (fun p => c (g p) * d p) := by
  refine ent_ext fun w'' w => ?_
  rw [ent_mul]
  let v : LS L := ⟨g w.1, hg _ w.2⟩
  rw [Finset.sum_eq_single v]
  · simp only [ent_mono, v, if_true, Function.comp]
    split_ifs <;> simp
  · intro b _ hb
    have : b.1 ≠ g w.1 := fun h => hb (LS.ext h)
    simp [ent_mono, this]
  · simp

theorem mono_ext {f f' : Conf L → Conf L} {c c' : Conf L → K}
    (h : ∀ p, IsLS p → c p = c' p ∧ (c p ≠ 0 → f p = f' p)) : mono f c = mono f' c' := by
  refine ent_ext fun w' w => ?_
  obtain ⟨h1, h2⟩ := h w.1 w.2
  simp only [ent_mono]
  by_cases hc : c w.1 = 0
  · rw [← h1, hc]; split_ifs <;> rfl
  · rw [h2 hc, h1]

theorem algebraMap_mul_mono (r : K) (f : Conf L → Conf L) (c : Conf L → K) :
    algebraMap K (Module.End K (LS L → K)) r * mono f c = mono f (fun p => r * c p) := by
  refine ent_ext fun w' w => ?_
  rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, ent_smul]
  simp only [ent_mono]
  split_ifs <;> simp

end Mono

/-! ## The generators and the Temperley–Lieb relations -/

section Gen

variable {K : Type*} [CommRing K] (δ : K)

/-- The endomorphism given by the cup-cap at the adjacent points `x, y` on the link states. -/
noncomputable def gen (x y : Fin L) : Module.End K (LS L → K) := mono (act x y) (coef δ x y)

theorem gen_sq {x y : Fin L} (hxy : y.val = x.val + 1) :
    gen δ x y * gen δ x y = algebraMap K _ δ * gen δ x y := by
  unfold gen
  rw [mono_mul _ _ _ _ (fun p hp => act_isLS hxy hp), algebraMap_mul_mono]
  refine mono_ext fun p hp => ?_
  have hi : Inv (act x y p) := (act_isLS hxy hp).1
  have hx : act x y p x = some y := act_x _ _ _
  exact ⟨by rw [coef_of_joined δ hx], fun _ => by
    simp only [Function.comp]; exact act_self hi hx⟩

theorem gen_adj₁ {x y z : Fin L} (hxy : y.val = x.val + 1) (hyz : z.val = y.val + 1) :
    gen δ x y * gen δ y z * gen δ x y = gen δ x y := by
  have hne1 : x ≠ y := by intro h; rw [h] at hxy; omega
  have hne2 : x ≠ z := by intro h; rw [h] at hxy; omega
  have hne3 : y ≠ z := by intro h; rw [h] at hyz; omega
  unfold gen
  rw [mono_mul _ _ _ _ (fun p hp => act_isLS hyz hp),
    mono_mul _ _ _ _ (fun p hp => act_isLS hxy hp)]
  refine mono_ext fun p hp => ?_
  have hq := act_isLS hxy hp
  have hx : act x y p x = some y := act_x _ _ _
  simp only [Function.comp]
  rw [coef_one_of_joined' δ hne1 hne2 hne3 hq.1 hq.2.1 hx, coef_one_of_joined δ hne2 hq.1 hx]
  exact ⟨by ring, fun _ => act_act_of_joined hne1 hne2 hne3 hq.1 hx⟩

theorem gen_adj₂ {x y z : Fin L} (hxy : y.val = x.val + 1) (hyz : z.val = y.val + 1) :
    gen δ y z * gen δ x y * gen δ y z = gen δ y z := by
  have hne1 : x ≠ y := by intro h; rw [h] at hxy; omega
  have hne2 : x ≠ z := by intro h; rw [h] at hxy; omega
  have hne3 : y ≠ z := by intro h; rw [h] at hyz; omega
  unfold gen
  rw [mono_mul _ _ _ _ (fun p hp => act_isLS hxy hp),
    mono_mul _ _ _ _ (fun p hp => act_isLS hyz hp)]
  refine mono_ext fun p hp => ?_
  have hq := act_isLS hyz hp
  have hz : act y z p z = some y := act_y hne3 _
  simp only [Function.comp]
  have e1 := act_act_of_joined (Ne.symm hne3) (Ne.symm hne2) (Ne.symm hne1) hq.1 hz
  have c1 := coef_one_of_joined' δ (Ne.symm hne3) (Ne.symm hne2) (Ne.symm hne1) hq.1 hq.2.1 hz
  have c2 := coef_one_of_joined δ (Ne.symm hne2) hq.1 hz
  rw [act_comm (Ne.symm hne3), act_comm (Ne.symm hne1)] at e1
  rw [act_comm (Ne.symm hne1), coef_comm δ (act_inv hne1 hq.1 hq.2.1)] at c1
  rw [coef_comm δ hq.1] at c2
  rw [c1, c2]
  exact ⟨by ring, fun _ => e1⟩

theorem gen_far {x y u v : Fin L} (hxy : y.val = x.val + 1) (huv : v.val = u.val + 1)
    (hxu : x ≠ u) (hxv : x ≠ v) (hyu : y ≠ u) (hyv : y ≠ v) :
    gen δ x y * gen δ u v = gen δ u v * gen δ x y := by
  have hne1 : x ≠ y := by intro h; rw [h] at hxy; omega
  have hne2 : u ≠ v := by intro h; rw [h] at huv; omega
  unfold gen
  rw [mono_mul _ _ _ _ (fun p hp => act_isLS huv hp),
    mono_mul _ _ _ _ (fun p hp => act_isLS hxy hp)]
  refine mono_ext fun p hp => ⟨?_, fun _ => ?_⟩
  · exact coef_far δ hne1 hxu hxv hyu hyv hne2 hp.1 hp.2.1
  · exact act_far hne1 hxu hxv hyu hyv hne2 hp.1 hp.2.1

end Gen

/-! ## The representation of `TLFin K δ n` on link states of `n + 1` points -/

section Rep

variable {K : Type*} [CommRing K] (δ : K)

theorem succ_val_eq {n : ℕ} (i : Fin n) : (i.succ : Fin (n + 1)).val = i.castSucc.val + 1 := by
  simp

/-- **The link-state representation.** `e_i ↦` the cup-cap at points `i, i + 1`. -/
noncomputable def rep (n : ℕ) : TLFin K δ n →ₐ[K] Module.End K (LS (n + 1) → K) :=
  lift K δ adjFin (fun i => gen δ i.castSucc i.succ)
    (fun i => gen_sq δ (succ_val_eq i))
    (fun i j h => by
      rcases h with h | h
      · show gen δ i.castSucc i.succ * gen δ j.castSucc j.succ * gen δ i.castSucc i.succ
          = gen δ i.castSucc i.succ
        have hij : j.castSucc = i.succ := Fin.ext (by simp; omega)
        rw [hij]
        exact gen_adj₁ δ (succ_val_eq i) (by simp; omega)
      · show gen δ i.castSucc i.succ * gen δ j.castSucc j.succ * gen δ i.castSucc i.succ
          = gen δ i.castSucc i.succ
        have hij : i.castSucc = j.succ := Fin.ext (by simp; omega)
        rw [hij]
        exact gen_adj₂ δ (succ_val_eq j) (by simp; omega))
    (fun i j h => by
      by_cases hij : i = j
      · subst hij; rfl
      · show gen δ i.castSucc i.succ * gen δ j.castSucc j.succ
          = gen δ j.castSucc j.succ * gen δ i.castSucc i.succ
        have h' : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val := by
          simp only [adjFin] at h; have := Fin.val_ne_of_ne hij; omega
        refine gen_far δ (succ_val_eq i) (succ_val_eq j) ?_ ?_ ?_ ?_ <;>
          · intro h''; rw [Fin.ext_iff] at h''; simp at h''; omega)

@[simp] theorem rep_e (n : ℕ) (i : Fin n) :
    rep δ n (e K δ adjFin i) = gen δ i.castSucc i.succ :=
  lift_e K δ _ _ _ _ _ i

end Rep

/-! ## Induction over `TLFin` -/

section Induction

variable {K : Type*} [CommRing K] (δ : K)

/-- A property of `TLFin K δ n` closed under `+`, `*`, holding on the scalars and on every
generator, holds everywhere. -/
theorem tl_induction {n : ℕ} {P : TLFin K δ n → Prop}
    (h0 : ∀ r, P (algebraMap K _ r)) (h1 : ∀ i, P (e K δ adjFin i))
    (hadd : ∀ a b, P a → P b → P (a + b)) (hmul : ∀ a b, P a → P b → P (a * b))
    (x : TLFin K δ n) : P x := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective K (Rel K δ (adjFin (n := n))) x
  induction y using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact h0 r
  | grade1 i => exact h1 i
  | mul a b ha hb => rw [map_mul]; exact hmul _ _ ha hb
  | add a b ha hb => rw [map_add]; exact hadd _ _ ha hb

end Induction

/-! ## The number of defects is preserved: the cell modules -/

/-- The number of defects (through strands) of a configuration. -/
def nd (p : Conf L) : ℕ := ∑ k, if p k = none then 1 else 0

theorem nd_le (p : Conf L) : nd p ≤ L := by
  calc nd p ≤ ∑ _k : Fin L, 1 := sum_le_sum fun k _ => by split_ifs <;> simp
    _ = L := by simp

theorem nd_eq_of_shift {p q : Conf L} (s t : Fin L)
    (h : ∀ k, (if q k = none then 1 else 0) + (if k = s then 1 else 0)
      = (if p k = none then 1 else 0) + (if k = t then 1 else 0)) : nd q = nd p := by
  have := Finset.sum_congr rfl (fun k (_ : k ∈ (univ : Finset (Fin L))) => h k)
  simp only [sum_add_distrib, sum_ite_eq', mem_univ, if_true] at this
  unfold nd; omega

theorem nd_act {x y : Fin L} (hxy : y.val = x.val + 1) {p : Conf L} (hp : IsLS p)
    (hl : ¬(p x = none ∧ p y = none)) : nd (act x y p) = nd p := by
  have hne : x ≠ y := by intro h; rw [h] at hxy; omega
  obtain ⟨hi, hf, -⟩ := hp
  by_cases hj : p x = some y
  · rw [act_self hi hj]
  rcases hpx : p x with _ | a <;> rcases hpy : p y with _ | b
  · exact absurd ⟨hpx, hpy⟩ hl
  · have hpb : p b = some y := hi _ _ hpy
    have hbx : b ≠ x := by rintro rfl; rw [hpx] at hpb; cases hpb
    have hby : b ≠ y := by rintro rfl; exact hf _ hpy
    refine nd_eq_of_shift x b fun k => ?_
    by_cases hkx : k = x
    · subst hkx; simp [act_x, hpx, Ne.symm hbx]
    by_cases hky : k = y
    · subst hky; simp [act_y hne, hpy, hkx, Ne.symm hby]
    by_cases hkb : k = b
    · subst hkb; rw [act_of_y hne hkx hky hpb, hpx]; simp [hkx, hpb]
    rw [act_eq_self_at hkx hky]
    · simp [hkx, hkb]
    · intro h; have := hi _ _ h; rw [hpx] at this; cases this
    · intro h; have := hi _ _ h; rw [hpy] at this; cases this; exact hkb rfl
  · have hpa : p a = some x := hi _ _ hpx
    have hax : a ≠ x := by rintro rfl; exact hf _ hpx
    have hay : a ≠ y := by rintro rfl; rw [hpy] at hpa; cases hpa
    refine nd_eq_of_shift y a fun k => ?_
    by_cases hkx : k = x
    · subst hkx; simp [act_x, hpx, hne, Ne.symm hax]
    by_cases hky : k = y
    · subst hky; simp [act_y hne, hpy, Ne.symm hay]
    by_cases hka : k = a
    · subst hka; rw [act_of_x hkx hky hpa, hpy]; simp [hky, hpa]
    rw [act_eq_self_at hkx hky]
    · simp [hky, hka]
    · intro h; have := hi _ _ h; rw [hpx] at this; cases this; exact hka rfl
    · intro h; have := hi _ _ h; rw [hpy] at this; cases this
  · refine nd_eq_of_shift x x fun k => ?_
    congr 1
    by_cases hkx : k = x
    · subst hkx; simp [act_x, hpx]
    by_cases hky : k = y
    · subst hky; simp [act_y hne, hpy]
    rcases hpk : p k with _ | m
    · rw [act_of_none hkx hky hpk]
    by_cases hmx : m = x
    · subst hmx; rw [act_of_x hkx hky hpk, hpy]; simp
    by_cases hmy : m = y
    · subst hmy; rw [act_of_y hne hkx hky hpk, hpx]; simp
    rw [act_of_some hkx hky hpk hmx hmy]

section Block

variable {K : Type*} [CommRing K] (δ : K)

theorem gen_block {x y : Fin L} (hxy : y.val = x.val + 1) (w' w : LS L)
    (h : nd w'.1 ≠ nd w.1) : ent (gen δ x y) w' w = 0 := by
  simp only [gen, ent_mono]
  split_ifs with he
  · by_cases hl : w.1 x = none ∧ w.1 y = none
    · exact coef_of_none δ hl.1 hl.2
    · exact absurd (he ▸ nd_act hxy w.2 hl) h
  · rfl

/-- **The representation is block diagonal in the number of defects.** So the span of the link
states with `j` defects, the cell module `W_{n+1, j}`, is a `TLFin`-submodule. -/
theorem rep_block (n : ℕ) (x : TLFin K δ n) :
    ∀ w' w : LS (n + 1), nd w'.1 ≠ nd w.1 → ent (rep δ n x) w' w = 0 := by
  refine tl_induction δ (P := fun x => ∀ w' w : LS (n + 1), nd w'.1 ≠ nd w.1 →
    ent (rep δ n x) w' w = 0) ?_ ?_ ?_ ?_ x
  · intro r w' w h
    rw [AlgHom.commutes, ent_algebraMap, if_neg (fun e => h (by rw [e]))]
  · intro i w' w h
    rw [rep_e]; exact gen_block δ (succ_val_eq i) w' w h
  · intro a b ha hb w' w h
    rw [map_add, ent_add, ha _ _ h, hb _ _ h, add_zero]
  · intro a b ha hb w' w h
    rw [map_mul, ent_mul]
    refine sum_eq_zero fun v _ => ?_
    by_cases hv : nd w'.1 = nd v.1
    · rw [hb v w (hv ▸ h), mul_zero]
    · rw [ha w' v hv, zero_mul]

/-- The basis of the cell module `W_{n+1, j}`: link states on `n + 1` points with `j`
defects. -/
def Cell (n j : ℕ) := {w : LS (n + 1) // nd w.1 = j}

noncomputable instance (n j : ℕ) : Fintype (Cell n j) := Subtype.fintype _

instance (n j : ℕ) : DecidableEq (Cell n j) :=
  inferInstanceAs (DecidableEq {w : LS (n + 1) // nd w.1 = j})

theorem sum_cell {n j : ℕ} (f : LS (n + 1) → K) (hf : ∀ v, nd v.1 ≠ j → f v = 0) :
    ∑ c : Cell n j, f c.1 = ∑ v, f v := by
  rw [← Finset.sum_filter_of_ne (p := fun v : LS (n + 1) => nd v.1 = j)
    (fun v _ h => by by_contra h'; exact h (hf v h'))]
  exact (Finset.sum_subtype (univ.filter fun v : LS (n + 1) => nd v.1 = j)
    (fun v => by simp) f).symm

/-- **The cell module `W_{n+1, j}` of `TLFin K δ n`** (`n + 1` strands, `j` through strands),
as an algebra map to the endomorphisms of the free module on its link-state basis. -/
noncomputable def cellRep (n j : ℕ) : TLFin K δ n →ₐ[K] Module.End K (Cell n j → K) where
  toFun x := ofEnt fun a b => ent (rep δ n x) a.1 b.1
  map_one' := by
    refine ent_ext fun a b => ?_
    simp only [map_one, ent_ofEnt, ent_one]
    by_cases h : a = b
    · subst h; simp
    · rw [if_neg (fun h' => h (Subtype.ext h')), if_neg h]
  map_mul' x y := by
    refine ent_ext fun a b => ?_
    simp only [map_mul, ent_ofEnt, ent_mul]
    refine (sum_cell (fun v => ent (rep δ n x) a.1 v * ent (rep δ n y) v b.1)
      fun v hv => ?_).symm
    show ent (rep δ n x) a.1 v * ent (rep δ n y) v b.1 = 0
    rw [rep_block δ n x a.1 v (by rw [a.2]; exact Ne.symm hv), zero_mul]
  map_zero' := ent_ext fun a b => by simp
  map_add' x y := ent_ext fun a b => by simp
  commutes' r := by
    refine ent_ext fun a b => ?_
    simp only [AlgHom.commutes, ent_ofEnt, ent_algebraMap]
    by_cases h : a = b
    · subst h; simp
    · rw [if_neg (fun h' => h (Subtype.ext h')), if_neg h]

@[simp] theorem ent_cellRep (n j : ℕ) (x : TLFin K δ n) (a b : Cell n j) :
    ent (cellRep δ n j x) a b = ent (rep δ n x) a.1 b.1 := ent_ofEnt _ _ _

/-- **The cell character** `χ_{n+1, j}(x)`: the trace of `x` on the cell module `W_{n+1, j}`. -/
noncomputable def cellChar (n : ℕ) (x : TLFin K δ n) (j : ℕ) : K :=
  LinearMap.trace K (Cell n j → K) (cellRep δ n j x)

theorem cellChar_eq_sum (n : ℕ) (x : TLFin K δ n) (j : ℕ) :
    cellChar δ n x j
      = ∑ w ∈ univ.filter (fun w : LS (n + 1) => nd w.1 = j), ent (rep δ n x) w w := by
  rw [cellChar, trace_eq_sum_ent]
  simp only [ent_cellRep]
  exact (Finset.sum_subtype (univ.filter fun v : LS (n + 1) => nd v.1 = j)
    (fun v => by simp) (fun w => ent (rep δ n x) w w)).symm

theorem cellChar_eq_zero (n : ℕ) (x : TLFin K δ n) (j : ℕ) (hj : n + 1 < j) :
    cellChar δ n x j = 0 := by
  rw [cellChar_eq_sum]
  refine sum_eq_zero fun w hw => ?_
  simp only [mem_filter] at hw
  have := nd_le w.1
  omega

end Block

end QOU.FluidDynamics.AetherTLCell
