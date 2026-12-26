import MathlibExt.Electrical.LayerPeel
import MathlibExt.Electrical.ElectricalResponse

/-!
# The values of the layered elements of the electrical orbit

On the boundary voltages and currents of a network with the boundary vertices `0, …, n` let
`Y_{2k} = c_k` (a current) and `Y_{2k+1} = v_k - v_{k+1}` (a voltage difference). The operation `vᵢ(t)`
(adjoining a spike or an edge) is the transvection `1 + t aᵢ ⊗ Yᵢ`.

`state t ℓ` is the element of the exterior algebra that arises from the empty network by the layers
`v_j(t_j) ⋯ v_{2j-1}(t_{2j-1})`, `j = ℓ, …, 1`. `lev_state` computes the functionals `lev` of these
elements: they are products of parameters, up to signs that do not depend on the parameters
(`lev_state_mul_pos`).
-/

namespace MathlibExt.Electrical.Response

open ExteriorAlgebra Contraction

variable (R : Type*) [CommRing R] (n : ℕ)

/-- The voltage of the vertex `k`, zero if `k > n`. -/
def vol (k : ℕ) : Module.Dual R (State R (Fin (n + 1))) :=
  if h : k < n + 1 then LinearMap.proj (⟨k, h⟩ : Fin (n + 1)) ∘ₗ LinearMap.fst R _ _ else 0

/-- The current of the vertex `k`, zero if `k > n`. -/
def cur (k : ℕ) : Module.Dual R (State R (Fin (n + 1))) :=
  if h : k < n + 1 then LinearMap.proj (⟨k, h⟩ : Fin (n + 1)) ∘ₗ LinearMap.snd R _ _ else 0

/-- The forms `c₀, v₀ - v₁, c₁, v₁ - v₂, …`. -/
def Yf (j : ℕ) : Module.Dual R (State R (Fin (n + 1))) :=
  if j % 2 = 0 then cur R n (j / 2) else vol R n (j / 2) - vol R n (j / 2 + 1)

/-- The unit vector of the vertex `k`, zero if `k > n`. -/
def dl (k : ℕ) : Fin (n + 1) → R := fun j => if (j : ℕ) = k then 1 else 0

/-- The vectors `(δ₀, 0), (0, δ₀ - δ₁), (δ₁, 0), …`. -/
def av (i : ℕ) : State R (Fin (n + 1)) :=
  if i % 2 = 0 then (dl R n (i / 2), 0) else (0, dl R n (i / 2) - dl R n (i / 2 + 1))

/-- The signs of the chain. -/
def es (i : ℕ) : R := if i % 2 = 0 then -1 else 1

variable {R n}

theorem vol_apply {k : ℕ} (h : k < n + 1) (p : State R (Fin (n + 1))) : vol R n k p = p.1 ⟨k, h⟩ := by
  rw [vol, dif_pos h]; rfl

theorem cur_apply {k : ℕ} (h : k < n + 1) (p : State R (Fin (n + 1))) : cur R n k p = p.2 ⟨k, h⟩ := by
  rw [cur, dif_pos h]; rfl

theorem vol_dl (k l : ℕ) (c : Fin (n + 1) → R) :
    vol R n k (dl R n l, c) = if k = l ∧ k < n + 1 then 1 else 0 := by
  by_cases h : k < n + 1
  · rw [vol_apply h]; simp [dl, h]
  · rw [vol, dif_neg h, if_neg fun h' => h h'.2]; rfl

theorem cur_dl (k l : ℕ) (c : Fin (n + 1) → R) :
    cur R n k (c, dl R n l) = if k = l ∧ k < n + 1 then 1 else 0 := by
  by_cases h : k < n + 1
  · rw [cur_apply h]; simp [dl, h]
  · rw [cur, dif_neg h, if_neg fun h' => h h'.2]; rfl

theorem vol_zero_left (k : ℕ) (c : Fin (n + 1) → R) : vol R n k (0, c) = 0 := by
  rw [vol]; split_ifs <;> rfl

theorem cur_zero_right (k : ℕ) (c : Fin (n + 1) → R) : cur R n k (c, 0) = 0 := by
  rw [cur]; split_ifs <;> rfl

theorem cur_dl_sub (k l l' : ℕ) :
    cur R n k (0, dl R n l - dl R n l')
      = (if k = l ∧ k < n + 1 then 1 else 0) - if k = l' ∧ k < n + 1 then 1 else 0 := by
  rw [← cur_dl k l 0, ← cur_dl k l' 0, ← map_sub, Prod.mk_sub_mk, sub_zero]

theorem Yf_av (j i : ℕ) (hi : i < 2 * n + 1) :
    Yf R n j (av R n i) = if j + 1 = i then es R i else if j = i + 1 then -es R i else 0 := by
  rw [Yf, av, es]
  rcases Nat.mod_two_eq_zero_or_one i with h | h <;> rcases Nat.mod_two_eq_zero_or_one j with h' | h'
  · rw [if_pos h, if_pos h', cur_zero_right, if_neg (by omega), if_neg (by omega)]
  · rw [if_pos h, if_neg (by omega), if_pos h, LinearMap.sub_apply, vol_dl, vol_dl]
    split_ifs <;> first | omega | simp
  · have h1 : ¬ i % 2 = 0 := by omega
    rw [if_pos h', if_neg h1, if_neg h1, cur_dl_sub]
    split_ifs <;> first | omega | simp
  · rw [if_neg (by omega), if_neg (by omega), LinearMap.sub_apply, vol_zero_left, vol_zero_left,
      if_neg (by omega), if_neg (by omega), sub_zero]

theorem isChain (n : ℕ) : IsChain (vol R n 0) (Yf R n) (av R n) (es R) (2 * n + 1) where
  base i h1 h2 := by
    rw [av]
    split_ifs with h
    · rw [vol_dl, if_neg (by omega)]
    · exact vol_zero_left _ _
  pred j hj := by rw [Yf_av _ _ hj, if_pos rfl]
  succ i _ h := by rw [Yf_av _ _ h, if_neg (by omega), if_pos rfl]
  other i j _ h h1 h2 := by rw [Yf_av _ _ h, if_neg h1, if_neg h2]

theorem vOp_eq_trans (i : Fin (2 * n + 1)) (t : R) :
    vOp i t = trans (av R n i) (Yf R n i) t := by
  have hd : ∀ (k : ℕ) (h : k < n + 1), dl R n k = unitVec R (⟨k, h⟩ : Fin (n + 1)) := fun k h => by
    funext j; simp [dl, unitVec, Pi.single_apply, Fin.ext_iff]
  refine LinearMap.ext fun p => ?_
  rw [trans_apply, vOp, Yf, av]
  rcases Nat.mod_two_eq_zero_or_one (i : ℕ) with h | h
  · rw [dif_pos h, if_pos h, if_pos h, spikeOp_apply, cur_apply (by omega), hd _ (by omega)]
    refine Prod.ext ?_ ?_ <;> simp [smul_smul]
  · rw [dif_neg (by omega), if_neg (by omega), if_neg (by omega), edgeOp_apply, LinearMap.sub_apply,
      vol_apply (by omega), vol_apply (by omega), hd _ (by omega), hd _ (by omega)]
    refine Prod.ext ?_ ?_ <;> simp [smul_smul]

/-! ## Products of vectors -/

/-- The product of a list of vectors. -/
def wedge {M : Type*} [AddCommGroup M] [Module R M] (l : List M) : ExteriorAlgebra R M :=
  (l.map (ι R)).prod

section Wedge

variable {M : Type*} [AddCommGroup M] [Module R M]

theorem wedge_cons (m : M) (l : List M) : wedge (R := R) (m :: l) = ι R m * wedge l := by
  rw [wedge, List.map_cons, List.prod_cons, wedge]

theorem ι_mul_wedge {m : M} : ∀ {l : List M}, m ∈ l → ι R m * wedge l = 0
  | [], h => absurd h List.not_mem_nil
  | m' :: l, h => by
    rw [wedge_cons]
    rcases List.mem_cons.mp h with rfl | h
    · rw [← mul_assoc, ι_sq_zero, zero_mul]
    · rw [ι_mul_ι_mul, ι_mul_wedge h, mul_zero, neg_zero]

theorem map_wedge {M' : Type*} [AddCommGroup M'] [Module R M'] (g : M →ₗ[R] M') (l : List M) :
    map g (wedge l) = wedge (R := R) (l.map g) := by
  rw [wedge, map_list_prod, List.map_map, wedge, List.map_map]
  congr 2
  funext m; exact map_apply_ι g m

theorem ctr_wedge_append {φ : Module.Dual R M} (m : M) : ∀ {l : List M}, (∀ x ∈ l, φ x = 0) →
    ctr φ (wedge (l ++ [m])) = ((-1) ^ l.length * φ m) • wedge (R := R) l
  | [], _ => by
    rw [List.nil_append, wedge_cons, ctr_ι_mul, wedge, List.map_nil, List.prod_nil, ctr_one]
    simp
  | x :: l, h => by
    rw [List.cons_append, wedge_cons, ctr_ι_mul, h x List.mem_cons_self, zero_smul, zero_sub,
      ctr_wedge_append m fun y hy => h y (List.mem_cons_of_mem _ hy), mul_smul_comm, ← neg_smul,
      wedge_cons, List.length_cons, pow_succ]
    congr 1; ring

end Wedge

variable (R n)

/-- The voltages `δ₀, …, δ_{k-1}`. -/
def volList (k : ℕ) : List (State R (Fin (n + 1))) := (List.range k).map fun j => (dl R n j, 0)

/-- The element of the empty network. -/
def base : ExteriorAlgebra R (State R (Fin (n + 1))) := wedge (volList R n (n + 1))

/-- The contractions with `Y_{2ℓ+1}, Y_{2ℓ+3}, …`, `m` factors. -/
def evs : ℕ → ℕ → Module.End R (ExteriorAlgebra R (State R (Fin (n + 1))))
  | _, 0 => 1
  | l, m + 1 => ctr (Yf R n (2 * l + 1)) * evs (l + 1) m

/-- The functional of level `ℓ`. -/
def lev (l k r c : ℕ) : ExteriorAlgebra R (State R (Fin (n + 1))) →ₗ[R] R :=
  val (vol R n 0) (Yf R n) k r c ∘ₗ evs R n l (n - l)

/-- The element with the layers `ℓ, …, 1` and the parameters `t`. -/
def state (t : ℕ → ℕ → R) : ℕ → ExteriorAlgebra R (State R (Fin (n + 1)))
  | 0 => base R n
  | l + 1 => map (ops (Yf R n) (av R n) (t (l + 1)) (l + 1) (l + 1)) (state t l)

variable {R n}

theorem ι_mul_base (v : Fin (n + 1) → R) : ι R ((v, 0) : State R (Fin (n + 1))) * base R n = 0 := by
  have : ((v, 0) : State R (Fin (n + 1))) = ∑ j : Fin (n + 1), v j • (dl R n j, 0) := by
    refine Prod.ext ?_ ?_
    · funext i; simp [Prod.fst_sum, dl, Finset.sum_apply, Finset.sum_ite_eq, ← Fin.ext_iff]
    · simp [Prod.snd_sum]
  rw [this, map_sum, Finset.sum_mul]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [map_smul, smul_mul_assoc, base, ι_mul_wedge, smul_zero]
  exact List.mem_map.mpr ⟨j, List.mem_range.mpr j.2, rfl⟩

/-- The product `v₀ ⌋ ⋯ v_k ⌋`. -/
def volCtr (R : Type*) [CommRing R] (n : ℕ) : ℕ → Module.End R (ExteriorAlgebra R (State R (Fin (n + 1))))
  | 0 => ctr (vol R n 0)
  | k + 1 => volCtr R n k * ctr (vol R n (k + 1))

theorem volCtr_mul_self : ∀ k, volCtr R n k * ctr (vol R n k) = 0
  | 0 => ctr_mul_self _
  | k + 1 => by rw [volCtr, mul_assoc, ctr_mul_self, mul_zero]

theorem volCtr_mul_evs : ∀ m l, volCtr R n l * evs R n l m = (-1 : R) ^ m • volCtr R n (l + m)
  | 0, l => by rw [evs, mul_one, pow_zero, one_smul, add_zero]
  | m + 1, l => by
    have h : volCtr R n l * ctr (Yf R n (2 * l + 1)) = (-1 : R) • volCtr R n (l + 1) := by
      rw [Yf, if_neg (by omega), show (2 * l + 1) / 2 = l by omega, ctr_sub, mul_sub,
        volCtr_mul_self, zero_sub, volCtr]
      module
    rw [evs, ← mul_assoc, h, smul_mul_assoc, volCtr_mul_evs m (l + 1), smul_smul, pow_succ', 
      show l + 1 + m = l + (m + 1) by omega]

theorem volCtr_wedge : ∀ k, k < n + 1 →
    ∃ s : ℕ, volCtr R n k (wedge (volList R n (k + 1))) = algebraMap R _ ((-1) ^ s)
  | 0, _ => ⟨0, by
      rw [volCtr, volList, show List.range (0 + 1) = [0] from rfl, List.map_singleton, wedge_cons,
        ctr_ι_mul, vol_dl, if_pos ⟨rfl, by omega⟩, wedge, List.map_nil, List.prod_nil, ctr_one]
      simp⟩
  | k + 1, h => by
    obtain ⟨s, hs⟩ := volCtr_wedge k (by omega)
    refine ⟨k + 1 + s, ?_⟩
    have h1 : ∀ x ∈ volList R n (k + 1), vol R n (k + 1) x = 0 := fun x hx => by
      obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
      rw [vol_dl, if_neg]
      have := List.mem_range.mp hj; omega
    rw [show volList R n (k + 1 + 1) = volList R n (k + 1) ++ [(dl R n (k + 1), 0)] by
        rw [volList, List.range_succ, List.map_append, List.map_singleton, volList],
      volCtr, Module.End.mul_apply, ctr_wedge_append _ h1, vol_dl, if_pos ⟨rfl, h⟩, mul_one, map_smul,
      hs, volList, List.length_map, List.length_range, pow_add _ (k + 1) s, Algebra.smul_def, ← map_mul]

/-! ## The values of the layered elements -/

theorem lev_base : ∃ s : ℕ, ∀ c, lev R n 0 0 0 c (base R n) = (-1) ^ s := by
  obtain ⟨s, hs⟩ := volCtr_wedge (R := R) (n := n) n (by omega)
  refine ⟨n + s, fun c => ?_⟩
  have h := LinearMap.congr_fun (volCtr_mul_evs (R := R) (n := n) n 0) (base R n)
  rw [Module.End.mul_apply, volCtr, LinearMap.smul_apply, zero_add, base, hs] at h
  rw [lev, LinearMap.comp_apply, val_apply, alt_zero, flag, Nat.sub_zero, Module.End.one_apply, base, h,
    map_smul, AlgHom.commutes, pow_add]
  rfl

/-- The voltage `1` on the vertices `ℓ, …, n`. -/
def tail (R : Type*) [CommRing R] (n l : ℕ) : State R (Fin (n + 1)) :=
  (fun j => if l ≤ (j : ℕ) then 1 else 0, 0)

theorem vol_tail (k l : ℕ) (hk : k < n + 1) : vol R n k (tail R n l) = if l ≤ k then 1 else 0 := by
  rw [vol_apply hk]; rfl

theorem Yf_tail {l j : ℕ} (hj : j < 2 * n) :
    Yf R n j (tail R n l) = if j + 1 = 2 * l then -1 else 0 := by
  rw [Yf]
  split_ifs with h h1 h1
  · omega
  · exact cur_zero_right _ _
  · rw [LinearMap.sub_apply, vol_tail _ _ (by omega), vol_tail _ _ (by omega), if_neg (by omega),
      if_pos (by omega), zero_sub]
  · rw [LinearMap.sub_apply, vol_tail _ _ (by omega), vol_tail _ _ (by omega)]
    split_ifs <;> first | omega | simp

theorem ops_fix {v : State R (Fin (n + 1))} (t : ℕ → R) : ∀ (l d : ℕ),
    (∀ i, d ≤ i → i < d + l → Yf R n i v = 0) → ops (Yf R n) (av R n) t d l v = v
  | 0, _, _ => rfl
  | l + 1, d, h => by
    rw [ops, Module.End.mul_apply, ops_fix t l (d + 1) fun i h1 h2 => h i (by omega) (by omega),
      trans_apply, h d le_rfl (by omega), zero_smul, smul_zero, add_zero]

theorem ι_tail_mul_state (t : ℕ → ℕ → R) {j : ℕ} (hj : j ≤ n) : ∀ l < j,
    ι R (tail R n j) * state R n t l = 0
  | 0, _ => ι_mul_base _
  | l + 1, h => by
    have h1 : ops (Yf R n) (av R n) (t (l + 1)) (l + 1) (l + 1) (tail R n j) = tail R n j :=
      ops_fix _ _ _ fun i h1 h2 => by rw [Yf_tail (by omega), if_neg (by omega)]
    rw [state]
    conv_lhs => rw [← h1]
    rw [← map_apply_ι, ← map_mul, ι_tail_mul_state t hj l (by omega), map_zero]

theorem par_evs {u : State R (Fin (n + 1))} : ∀ m l, (∀ j, l ≤ j → j < l + m → Yf R n (2 * j + 1) u = 0) →
    Par u m (evs R n l m)
  | 0, _, _ => par_one
  | m + 1, l, h => by
    rw [evs, add_comm m 1]
    exact (par_ctr (h l le_rfl (by omega))).mul
      (par_evs m (l + 1) fun j h1 h2 => h j (by omega) (by omega))

theorem evs_ops (t : ℕ → R) {d q : ℕ} (hd : 1 ≤ d) (hq : d + q ≤ 2 * n + 1) :
    ∀ m l, d + q ≤ 2 * l → ∀ x, evs R n l m (map (ops (Yf R n) (av R n) t d q) x)
      = map (ops (Yf R n) (av R n) t d q) (evs R n l m x)
  | 0, _, _, _ => rfl
  | m + 1, l, h, x => by
    have key : ∀ (q d : ℕ), 1 ≤ d → d + q ≤ 2 * n + 1 → d + q ≤ 2 * l →
        Yf R n (2 * l + 1) ∘ₗ ops (Yf R n) (av R n) t d q = Yf R n (2 * l + 1) := by
      intro q
      induction q with
      | zero => exact fun _ _ _ _ => rfl
      | succ q ih =>
        intro d h1 h2 h3
        rw [ops, Module.End.mul_eq_comp, ← LinearMap.comp_assoc]
        have : Yf R n (2 * l + 1) ∘ₗ trans (av R n d) (Yf R n d) (t d) = Yf R n (2 * l + 1) :=
          ((isChain n).isShift h1 (by omega) (t d)).other _ (by omega) (by omega)
        rw [this, ih (d + 1) (by omega) (by omega) (by omega)]
    rw [evs, Module.End.mul_apply, evs_ops t hd hq m (l + 1) (by omega), ctr_map, key q d hd hq h,
      Module.End.mul_apply]

/-- `ops` with `l + m` factors. -/
theorem ops_add {M : Type*} [AddCommGroup M] [Module R M] (Y : ℕ → Module.Dual R M) (a : ℕ → M)
    (t : ℕ → R) (m : ℕ) : ∀ (l d : ℕ), ops Y a t d (l + m) = ops Y a t d l * ops Y a t (d + l) m
  | 0, d => by rw [ops, one_mul, zero_add, add_zero]
  | l + 1, d => by
    rw [show l + 1 + m = (l + m) + 1 by omega, ops, ops_add Y a t m l, ops, mul_assoc,
      show d + 1 + l = d + (l + 1) by omega]

/-- **One layer.** `y` is divisible by a vector `u` on which the forms vanish that are named. -/
theorem lev_layer {t : ℕ → R} {l k r c : ℕ} {y : ExteriorAlgebra R (State R (Fin (n + 1)))}
    {u : State R (Fin (n + 1))} (hy : ι R u * y = 0) (h0 : vol R n 0 u = 0)
    (hu : ∀ j < 2 * n, j ≠ 2 * l + 1 → Yf R n j u = 0) (h1 : IsUnit (Yf R n (2 * l + 1) u))
    (hl : l + 1 ≤ n) (hk : k ≤ l) (hc : l ≤ c) (hc' : c ≤ 2 * l + 1) :
    lev R n (l + 1) k (r + 1) (c + 1) (map (ops (Yf R n) (av R n) t (l + 1) (l + 1)) y)
      = (∏ i ∈ Finset.Ico (c + 1) (2 * l + 2), t i * es R i) * lev R n l k r c y := by
  have hy' : ι R u * evs R n (l + 1) (n - (l + 1)) y = 0 := by
    have hp := par_evs (n - (l + 1)) (l + 1) (u := u) (R := R) (n := n) (fun j h2 h3 =>
      hu _ (by omega) (by omega)) y
    rw [hy, map_zero] at hp
    have := congrArg (fun z => (-1 : R) ^ (n - (l + 1)) • z) hp
    simp only [smul_zero, smul_smul, ← mul_pow, neg_mul_neg, one_mul, one_pow, one_smul] at this
    exact this.symm
  obtain ⟨q, rfl⟩ : ∃ q, c = l + q := ⟨c - l, by omega⟩
  obtain ⟨p, hp⟩ : ∃ p, l + 1 = q + p := ⟨l + 1 - q, by omega⟩
  have e1 : l + q + p = 2 * l + 1 := by omega
  rw [lev, LinearMap.comp_apply, evs_ops t (by omega) (by omega) _ _ (by omega)]
  rw [show ops (Yf R n) (av R n) t (l + 1) (l + 1)
      = ops (Yf R n) (av R n) t (l + 1) q * ops (Yf R n) (av R n) t (l + q + 1) p by
    conv_lhs => rw [show ops (Yf R n) (av R n) t (l + 1) (l + 1)
      = ops (Yf R n) (av R n) t (l + 1) (q + p) from congrArg _ hp]
    rw [ops_add, show l + 1 + q = l + q + 1 by omega]]
  rw [map_mul_apply, (isChain n).val_ops (r + 1) _ q (l + 1) (by omega) (by omega) (Or.inr (by omega)),
    (isChain n).val_layer hy' h0 (fun j hj => hu j (by omega) (by omega)) (by rw [e1]; exact h1)
      (by omega) (by omega), e1, show l + q + 1 + p = 2 * l + 2 by omega]
  congr 1
  rw [lev, LinearMap.comp_apply, show n - l = (n - (l + 1)) + 1 by omega, evs]; rfl

theorem flag_mul_alt_one (γ : Module.Dual R (State R (Fin (n + 1)))) (Y) (k : ℕ) :
    flag γ Y k * alt Y 1 (k + 1) = flag γ Y (k + 1) := by
  have h : ∀ c ≤ k, flag γ Y k * alt Y 1 c = 0 := by
    intro c
    induction c using Nat.twoStepInduction with
    | zero => exact fun _ => by rw [alt_succ_zero, mul_zero]
    | one => exact fun h => by rw [alt_succ_one, alt_zero, one_mul, flag_mul_ctr γ Y (by omega)]
    | more c h1 _ =>
      exact fun h => by
        rw [alt_succ_add_two, mul_add, h1 (by omega), alt_zero, one_mul, flag_mul_ctr γ Y (by omega),
          add_zero]
  cases k with
  | zero => rw [alt_succ_one, alt_zero, one_mul]; rfl
  | succ k => rw [alt_succ_add_two, mul_add, h k (by omega), zero_add, alt_zero, one_mul]; rfl

theorem lev_zero (l k c : ℕ) (x : ExteriorAlgebra R (State R (Fin (n + 1)))) :
    lev R n l (k + 1) 0 c x = lev R n l k 1 (k + 1) x := by
  rw [lev, lev, LinearMap.comp_apply, LinearMap.comp_apply, val, val, flag_mul_alt_one, alt_zero, mul_one]

theorem lev_state_succ (t : ℕ → ℕ → R) {l k r c : ℕ} (hl : l + 1 ≤ n) (hk : k ≤ l) (hc : l ≤ c)
    (hc' : c ≤ 2 * l + 1) :
    lev R n (l + 1) k (r + 1) (c + 1) (state R n t (l + 1))
      = (∏ i ∈ Finset.Ico (c + 1) (2 * l + 2), t (l + 1) i * es R i) * lev R n l k r c (state R n t l) := by
  refine lev_layer (ι_tail_mul_state t hl l (by omega)) ?_ (fun j h1 h2 => ?_) ?_ hl hk hc hc'
  · rw [vol_tail _ _ (by omega), if_neg (by omega)]
  · rw [Yf_tail h1, if_neg (by omega)]
  · rw [Yf_tail (by omega), if_pos (by omega)]; exact isUnit_one.neg

/-- **The values of the layered elements** are products of the parameters, up to signs that do not
depend on the parameters. -/
theorem lev_state_mul_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {t t' : ℕ → ℕ → K} (ht : ∀ l i, 0 < t l i) (ht' : ∀ l i, 0 < t' l i) : ∀ (l k r c : ℕ), l ≤ n →
      k + r = l → (r = 0 ∨ l ≤ c ∧ c + r ≤ 2 * l + 1) →
      0 < lev K n l k r c (state K n t l) * lev K n l k r c (state K n t' l) := by
  have hprod : ∀ (l : ℕ) (s : Finset ℕ),
      0 < (∏ i ∈ s, t l i * es K i) * ∏ i ∈ s, t' l i * es K i := fun l s => by
    rw [← Finset.prod_mul_distrib]
    refine Finset.prod_pos fun i _ => ?_
    have h1 : es K i * es K i = 1 := by rw [es]; split_ifs <;> ring
    calc 0 < t l i * t' l i := mul_pos (ht l i) (ht' l i)
      _ = _ := by linear_combination (-(t l i * t' l i)) * h1
  intro l
  induction l with
  | zero =>
    intro k r c _ h _
    obtain ⟨rfl, rfl⟩ : k = 0 ∧ r = 0 := by omega
    obtain ⟨s, hs⟩ := lev_base (R := K) (n := n)
    rw [state, state, hs, ← mul_pow, neg_mul_neg, one_mul, one_pow]
    exact one_pos
  | succ l ih =>
    have key : ∀ k r c, l + 1 ≤ n → k + r = l → l ≤ c → (r = 0 ∨ c + r ≤ 2 * l + 1) → c ≤ 2 * l + 1 →
        0 < lev K n (l + 1) k (r + 1) (c + 1) (state K n t (l + 1))
          * lev K n (l + 1) k (r + 1) (c + 1) (state K n t' (l + 1)) := by
      intro k r c hl h h1 h2 h3
      rw [lev_state_succ t hl (by omega) h1 h3, lev_state_succ t' hl (by omega) h1 h3, mul_mul_mul_comm]
      exact mul_pos (hprod _ _) (ih k r c (by omega) h (by omega))
    intro k r c hl h hr
    cases r with
    | zero =>
      obtain rfl : k = l + 1 := by omega
      rw [lev_zero, lev_zero]
      exact key l 0 l hl rfl le_rfl (Or.inl rfl) (by omega)
    | succ r =>
      obtain ⟨c, rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
      exact key k r c hl (by omega) (by omega) (Or.inr (by omega)) (by omega)

end MathlibExt.Electrical.Response
