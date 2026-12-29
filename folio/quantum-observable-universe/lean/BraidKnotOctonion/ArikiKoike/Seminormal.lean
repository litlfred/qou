import BraidKnotOctonion.ArikiKoike.StandardTableaux
import BraidKnotOctonion.ArikiKoike.Presentation
import Mathlib.LinearAlgebra.Finsupp.Defs

/-!
# The seminormal modules of the Ariki–Koike algebra

For an `r`-partition `s` with `n + 1` boxes, the free `R`-module on the standard tableaux of shape
`s`, with `τ` and `g_i` acting by Halverson–Ram (2.3):

`τ v_L = ct(L 0) v_L`, `g_i v_L = a v_L + (q⁻¹ + a) v_{L'}`,

where `a = (q - q⁻¹) ct(L (i+1)) / (ct(L (i+1)) - ct(L i))`, `L'` is `L` with the entries `i`, `i+1`
exchanged, and `v_{L'} = 0` if `L'` is not standard. `seminormalGens` proves the relations over
every commutative ring in which the parameters satisfy `Sep`, and `seminormalGens_x` is
Proposition 2.7: `x k` acts on `v_L` by `ct(L k)`.
-/

namespace ArikiKoike

open Polynomial

variable {ι : Type*} [DecidableEq ι] {R : Type*} [CommRing R]

/-- The scalar `(T_{i+2})_{LL}` of (2.2), for the boxes `x = L i`, `y = L (i+1)`. -/
noncomputable def aa (q : Rˣ) (u : ι → Rˣ) (x y : Box ι) : R :=
  ((q : R) - ((q⁻¹ : Rˣ) : R)) * ct q u y * Ring.inverse ((ct q u y : R) - ct q u x)

/-- A coefficient that agrees with `q⁻¹ + a` on incomparable boxes and is `0` when `y` is the
neighbour of `x` to the right or below. -/
noncomputable def cc (q : Rˣ) (u : ι → Rˣ) (x y : Box ι) : R :=
  if x ≤ y then 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * aa q u x y - aa q u x y ^ 2
  else if y ≤ x then 1 else ((q⁻¹ : Rˣ) : R) + aa q u x y

section scalars

variable {q : Rˣ} {u : ι → Rˣ} {x y z : Box ι}

omit [DecidableEq ι] in
theorem aa_mul (h : IsUnit ((ct q u y : R) - ct q u x)) :
    aa q u x y * ((ct q u y : R) - ct q u x) = ((q : R) - ((q⁻¹ : Rˣ) : R)) * ct q u y := by
  rw [aa, mul_assoc, Ring.inverse_mul_cancel _ h, mul_one]

omit [DecidableEq ι] in
theorem aa_add (h : IsUnit ((ct q u y : R) - ct q u x)) :
    aa q u x y + aa q u y x = ((q : R) - ((q⁻¹ : Rˣ) : R)) := by
  have h' : IsUnit ((ct q u x : R) - ct q u y) := by rw [← neg_sub]; exact h.neg
  refine h.mul_right_cancel ?_
  linear_combination aa_mul h - aa_mul h'

omit [DecidableEq ι] in
theorem aa_triple (h1 : IsUnit ((ct q u y : R) - ct q u x))
    (h2 : IsUnit ((ct q u z : R) - ct q u y))
    (h3 : IsUnit ((ct q u z : R) - ct q u x)) :
    aa q u x y * aa q u y z + ((q : R) - ((q⁻¹ : Rˣ) : R)) * aa q u x z
      = aa q u x z * (aa q u x y + aa q u y z) := by
  refine ((h1.mul h2).mul h3).mul_right_cancel ?_
  have e1 := aa_mul h1
  have e2 := aa_mul h2
  have e3 := aa_mul h3
  generalize aa q u x y = a at *
  generalize aa q u y z = b at *
  generalize aa q u x z = e at *
  generalize (ct q u x : R) = X at *
  generalize (ct q u y : R) = Y at *
  generalize (ct q u z : R) = Z at *
  generalize (q : R) - ((q⁻¹ : Rˣ) : R) = δ at *
  linear_combination (b * (Z - Y) * (Z - X) - e * (Z - X) * (Z - Y)) * e1
    + (δ * Y * (Z - X) - e * (Z - X) * (Y - X)) * e2
    + (δ * (Y - X) * (Z - Y) - (Z - Y) * δ * Y - (Y - X) * δ * Z) * e3

theorem cc_mul (hne : x ≠ y) (h : IsUnit ((ct q u y : R) - ct q u x)) :
    cc q u x y * cc q u y x
      = 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * aa q u x y - aa q u x y ^ 2 := by
  have e : aa q u y x = ((q : R) - ((q⁻¹ : Rˣ) : R)) - aa q u x y := by rw [← aa_add h]; ring
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  unfold cc
  by_cases h1 : x ≤ y
  · have h2 : ¬ y ≤ x := fun h2 => hne (le_antisymm h1 h2)
    rw [if_pos h1, if_neg h2, if_pos h1, mul_one]
  · by_cases h2 : y ≤ x
    · rw [if_neg h1, if_pos h2, if_pos h2, e]; ring
    · rw [if_neg h1, if_neg h2, if_neg h2, if_neg h1, e]; linear_combination hq

theorem cc_eq_zero (hc : x.comp = y.comp) (hd : y.diag = x.diag + 1 ∨ y.diag = x.diag - 1)
    (hle : x ≤ y) (h : IsUnit ((ct q u y : R) - ct q u x)) : cc q u x y = 0 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have e1 := aa_mul h
  have hx : IsUnit (ct q u x : R) := Units.isUnit _
  rw [cc, if_pos hle]
  have fac : 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * aa q u x y - aa q u x y ^ 2
      = ((q : R) - aa q u x y) * (((q⁻¹ : Rˣ) : R) + aa q u x y) := by linear_combination -hq
  rw [fac]
  rcases hd with hd | hd
  · have e2 : (ct q u y : R) = (q : R) ^ 2 * ct q u x := by
      have : ct q u y = q ^ 2 * ct q u x := by
        rw [ct, ct, hc, hd, mul_add, mul_one, zpow_add, mul_left_comm (q ^ 2), mul_comm (q ^ 2)]
        rfl
      rw [this]; push_cast; ring
    have : ((q : R) - aa q u x y) * ((ct q u y : R) - ct q u x) = 0 := by
      rw [sub_mul, e1, e2]; linear_combination ((q : R) * ct q u x) * hq
    rw [h.mul_left_eq_zero.1 this, zero_mul]
  · have e2 : (ct q u y : R) = ((q⁻¹ : Rˣ) : R) ^ 2 * ct q u x := by
      have : ct q u y = q⁻¹ ^ 2 * ct q u x := by
        rw [ct, ct, hc, hd, mul_sub, mul_one, zpow_sub, mul_left_comm (q⁻¹ ^ 2),
          mul_comm (q⁻¹ ^ 2), inv_pow]
        rfl
      rw [this]; push_cast; ring
    have : (((q⁻¹ : Rˣ) : R) + aa q u x y) * ((ct q u y : R) - ct q u x) = 0 := by
      rw [add_mul, e1, e2]; linear_combination (((q⁻¹ : Rˣ) : R) * ct q u x) * hq
    rw [h.mul_left_eq_zero.1 this, mul_zero]

end scalars

/-- Standard tableaux with boxes in the finite set `s`. For `s` with `n + 1` boxes these are the
standard tableaux of shape `s` (`Tab.shape_eq`). -/
def Tab (s : Finset (Box ι)) (n : ℕ) : Type _ :=
  {L : Fin (n + 1) → s // Std fun i => (L i : Box ι)}

namespace Tab

variable {s : Finset (Box ι)} {n : ℕ}

instance : Fintype (Tab s n) := inferInstanceAs (Fintype {_L : Fin (n + 1) → s // _})
instance : DecidableEq (Tab s n) := inferInstanceAs (DecidableEq {_L : Fin (n + 1) → s // _})

/-- The word of boxes. -/
def wd (L : Tab s n) : Fin (n + 1) → Box ι := fun i => L.1 i

omit [DecidableEq ι] in
theorem std (L : Tab s n) : Std L.wd := L.2

omit [DecidableEq ι] in
theorem wd_injective : Function.Injective (wd : Tab s n → _) := fun _ _ h =>
  Subtype.ext (funext fun i => Subtype.ext (congrFun h i))

omit [DecidableEq ι] in
theorem mem (L : Tab s n) (i : Fin (n + 1)) : L.wd i ∈ s := (L.1 i).2

theorem shape_eq (hs : s.card = n + 1) (L : Tab s n) : shape L.wd = s :=
  Finset.eq_of_subset_of_card_le (fun b hb => by
    obtain ⟨j, rfl⟩ := mem_shape.1 hb; exact L.mem j) (by rw [L.std.card_shape, hs])

/-- The tableau with the entries at `i`, `j` exchanged, if that is standard. -/
def sw (L : Tab s n) (i j : Fin (n + 1)) (h : Std (swp L.wd i j)) : Tab s n := ⟨swp L.1 i j, h⟩

omit [DecidableEq ι] in
theorem wd_sw (L : Tab s n) (i j : Fin (n + 1)) (h) : (L.sw i j h).wd = swp L.wd i j := rfl

end Tab

variable (q : Rˣ) (u : ι → Rˣ) (s : Finset (Box ι)) (n : ℕ)

/-- `τ v_L = ct(L 0) v_L`. -/
noncomputable def actτ : (Tab s n →₀ R) →ₗ[R] (Tab s n →₀ R) :=
  Finsupp.linearCombination R fun L => (ct q u (L.wd 0) : R) • Finsupp.single L 1

/-- `g_i v_L = a v_L + (q⁻¹ + a) v_{L'}`, formula (2.3). -/
noncomputable def actg (i : Fin n) : (Tab s n →₀ R) →ₗ[R] (Tab s n →₀ R) :=
  Finsupp.linearCombination R fun L =>
    aa q u (L.wd i.castSucc) (L.wd i.succ) • Finsupp.single L 1 +
      (((q⁻¹ : Rˣ) : R) + aa q u (L.wd i.castSucc) (L.wd i.succ)) •
        (if h : Std (swp L.wd i.castSucc i.succ) then Finsupp.single (L.sw _ _ h) 1 else 0)

/-- The inclusion of the standard tableaux into all words. -/
noncomputable def incl : (Tab s n →₀ R) →ₗ[R] ((Fin (n + 1) → Box ι) →₀ R) :=
  Finsupp.lmapDomain R R Tab.wd

variable {q u s n}

omit [DecidableEq ι] in
theorem incl_injective : Function.Injective (incl s n : (Tab s n →₀ R) →ₗ[R] _) :=
  Finsupp.mapDomain_injective Tab.wd_injective

omit [DecidableEq ι] in
theorem incl_single (L : Tab s n) :
    incl s n (Finsupp.single L (1 : R)) = Finsupp.single L.wd 1 := by simp [incl]

omit [DecidableEq ι] in
theorem actτ_single (L : Tab s n) :
    actτ q u s n (Finsupp.single L (1 : R)) = (ct q u (L.wd 0) : R) • Finsupp.single L 1 := by
  simp [actτ]

omit [DecidableEq ι] in
theorem incl_actτ (v : Tab s n →₀ R) :
    incl s n (actτ q u s n v) = dia (fun L => (ct q u (L 0) : R)) (incl s n v) := by
  revert v
  refine LinearMap.congr_fun (f := (incl s n) ∘ₗ actτ q u s n) (g := dia _ ∘ₗ incl s n)
    (Finsupp.lhom_ext' fun L => LinearMap.ext_ring ?_)
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, actτ_single, map_smul, incl_single,
    dia_single]

variable (S : Sep q u n)
include S

theorem incl_actg (i : Fin n) (v : Tab s n →₀ R) :
    incl s n (actg q u s n i v) = op (aa q u) (cc q u) i.castSucc i.succ (incl s n v) := by
  revert v
  refine LinearMap.congr_fun (f := (incl s n) ∘ₗ actg q u s n i) (g := op _ _ _ _ ∘ₗ incl s n)
    (Finsupp.lhom_ext' fun L => LinearMap.ext_ring ?_)
  have hij : ((i.succ : Fin (n + 1)) : ℕ) = (i.castSucc : Fin (n + 1)) + 1 := by simp
  have hlt : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := _)
  have hu := L.std.unit_near S le_rfl hlt (by omega)
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, incl_single, op_single]
  simp only [actg, Finsupp.linearCombination_single, one_smul, map_add, map_smul, incl_single]
  congr 1
  by_cases h : Std (swp L.wd i.castSucc i.succ)
  · have h1 := (L.std.swp_iff hij).1 h
    have h2 := L.std.not_le hlt
    rw [dif_pos h, incl_single, cc, if_neg h1, if_neg h2, Tab.wd_sw]
  · have h1 : L.wd i.castSucc ≤ L.wd i.succ := by
      by_contra h1; exact h ((L.std.swp_iff hij).2 h1)
    have h2 := L.std.diag_of_le hij h1
    rw [dif_neg h, map_zero, smul_zero, cc_eq_zero h2.1 h2.2 h1 hu, zero_smul]

omit S in
omit [DecidableEq ι] in
/-- To compare two operators on the tableaux, compare them on words. -/
theorem end_ext {F G : Module.End R (Tab s n →₀ R)}
    (h : ∀ L : Tab s n, incl s n (F (Finsupp.single L 1)) = incl s n (G (Finsupp.single L 1))) :
    F = G :=
  Finsupp.lhom_ext' fun L => LinearMap.ext_ring (incl_injective (h L))

theorem actg_quad (i : Fin n) : actg q u s n i * actg q u s n i
    = 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • actg q u s n i := by
  refine end_ext fun L => ?_
  have hlt : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := _)
  have hu := L.std.unit_near S le_rfl hlt (by simp)
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
    map_add, map_smul, incl_actg S, incl_single]
  exact op_quad _ (aa_add hu) (cc_mul (fun e => hlt.ne (L.std.inj e)) hu)

theorem actg_far {i j : Fin n} (h : (i : ℕ) + 1 < j) :
    actg q u s n i * actg q u s n j = actg q u s n j * actg q u s n i := by
  refine end_ext fun L => ?_
  simp only [Module.End.mul_apply, incl_actg S, incl_single]
  refine op_far _ ?_ ?_ ?_ ?_ <;>
    · simp only [ne_eq, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]; omega

theorem actg_braid {i j : Fin n} (h : (j : ℕ) = i + 1) :
    actg q u s n i * actg q u s n j * actg q u s n i
      = actg q u s n j * actg q u s n i * actg q u s n j := by
  refine end_ext fun L => ?_
  have e : j.castSucc = i.succ := Fin.ext (by simp [h])
  have h1 : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := _)
  have h2 : i.succ < j.succ := by rw [Fin.lt_def]; simp [h]
  have u1 := L.std.unit_near S le_rfl h1 (by simp)
  have u2 := L.std.unit_near S le_rfl h2 (by simp [h])
  have u3 := L.std.unit_near S le_rfl (h1.trans h2) (by simp [h])
  simp only [Module.End.mul_apply, incl_actg S, incl_single, e]
  exact op_braid _ h1.ne h2.ne (h1.trans h2).ne (aa_add u1) (aa_add u2)
    (cc_mul (fun e => h1.ne (L.std.inj e)) u1) (cc_mul (fun e => h2.ne (L.std.inj e)) u2)
    (aa_triple u1 u2 u3)

theorem actτ_far (i : Fin n) (h : 0 < (i : ℕ)) :
    actτ q u s n * actg q u s n i = actg q u s n i * actτ q u s n := by
  refine end_ext fun L => ?_
  have h1 : (0 : Fin (n + 1)) ≠ i.castSucc := by
    simp only [ne_eq, Fin.ext_iff, Fin.coe_castSucc, Fin.val_zero]; omega
  have h2 : (0 : Fin (n + 1)) ≠ i.succ := (Fin.succ_ne_zero i).symm
  simp only [Module.End.mul_apply, incl_actτ, incl_actg S, incl_single, op_single, dia_single,
    map_add, map_smul, swp_other _ h1 h2]
  module

/-- `g_i` conjugates the content of the box at `i` to the content of the box at `i + 1`. -/
theorem actg_conj (i : Fin n) (D : Module.End R (Tab s n →₀ R))
    (hD : ∀ L, D (Finsupp.single L 1) = (ct q u (L.wd i.castSucc) : R) • Finsupp.single L 1)
    (L : Tab s n) : (actg q u s n i * D * actg q u s n i) (Finsupp.single L 1)
      = (ct q u (L.wd i.succ) : R) • Finsupp.single L 1 := by
  have hlt : i.castSucc < i.succ := Fin.castSucc_lt_succ (i := _)
  have hu := L.std.unit_near S le_rfl hlt (by simp)
  have hD' : ∀ v, incl s n (D v) = dia (fun L => (ct q u (L i.castSucc) : R)) (incl s n v) := by
    refine LinearMap.congr_fun (f := (incl s n) ∘ₗ D) (g := dia _ ∘ₗ incl s n)
      (Finsupp.lhom_ext' fun L => LinearMap.ext_ring ?_)
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, hD, map_smul, incl_single, dia_single]
  apply incl_injective
  simp only [Module.End.mul_apply, incl_actg S, incl_single, hD', map_smul]
  exact op_dia_op (fun b => (ct q u b : R)) _ (aa_add hu)
    (cc_mul (fun e => hlt.ne (L.std.inj e)) hu) (aa_mul hu)

theorem actτ_braid (i : Fin n) (h : (i : ℕ) = 0) :
    actτ q u s n * actg q u s n i * actτ q u s n * actg q u s n i
      = actg q u s n i * actτ q u s n * actg q u s n i * actτ q u s n := by
  have e : i.castSucc = 0 := Fin.ext (by simp [h])
  have key := actg_conj S i (actτ q u s n) (fun L => by rw [e]; exact actτ_single L)
  have h1 : actτ q u s n * actg q u s n i * actτ q u s n * actg q u s n i
      = actτ q u s n * (actg q u s n i * actτ q u s n * actg q u s n i) := by
    simp only [mul_assoc]
  rw [h1]
  refine Finsupp.lhom_ext' fun L => LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply]
  rw [Module.End.mul_apply, Module.End.mul_apply (f := _ * _ * _), key, actτ_single, map_smul,
    map_smul, key, actτ_single, smul_comm]

omit S in
theorem actτ_cyclotomic [Fintype ι] :
    aeval (actτ q u s n) (∏ c, (X - C (u c : R))) = 0 := by
  refine Finsupp.lhom_ext' fun L => LinearMap.ext_ring ?_
  have hv : (actτ q u s n - algebraMap R _ (u (L.wd 0).comp : R)) (Finsupp.single L 1) = 0 := by
    have h0 := L.std.zero_box
    have : (ct q u (L.wd 0) : R) = u (L.wd 0).comp := by simp [ct, Box.diag, h0]
    rw [LinearMap.sub_apply, actτ_single, this, Module.algebraMap_end_apply, sub_self]
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply]
  rw [← Finset.prod_erase_mul _ _ (Finset.mem_univ (L.wd 0).comp), map_mul,
    Module.End.mul_apply, map_sub, aeval_X, aeval_C, hv, map_zero]
  rfl

/-- **Halverson–Ram (2.3)**: the relations of the Ariki–Koike algebra on the standard tableaux of
an `r`-partition. -/
noncomputable def seminormalGens [Fintype ι] :
    Gens q (∏ c, (X - C (u c : R))) n (Module.End R (Tab s n →₀ R)) where
  τ := actτ q u s n
  g i := if h : i < n then actg q u s n ⟨i, h⟩ else 0
  cyclotomic := actτ_cyclotomic
  quad i h := by rw [dif_pos h]; exact actg_quad S _
  braid i h := by
    rw [dif_pos h, dif_pos (show i < n by omega)]; exact actg_braid S rfl
  far i j h hj := by
    rw [dif_pos hj, dif_pos (show i < n by omega)]; exact actg_far S h
  τ_far i h hi := by rw [dif_pos hi]; exact actτ_far S _ h
  τ_braid h := by rw [dif_pos h]; exact actτ_braid S _ rfl

/-- **Proposition 2.7**: `x k` acts on `v_L` by the content of the box `L k`. -/
theorem seminormalGens_x [Fintype ι] (k : Fin (n + 1)) (L : Tab s n) :
    (seminormalGens (s := s) S).x k (Finsupp.single L 1)
      = (ct q u (L.wd k) : R) • Finsupp.single L 1 := by
  obtain ⟨k, hk⟩ := k
  induction k generalizing L with
  | zero => exact actτ_single L
  | succ k ih =>
    have hk' : k < n := by omega
    have : (seminormalGens (s := s) S).g k = actg q u s n ⟨k, hk'⟩ := dif_pos hk'
    rw [Gens.x_succ, this]
    exact actg_conj S ⟨k, hk'⟩ _ (fun M => ih M _) L

end ArikiKoike
