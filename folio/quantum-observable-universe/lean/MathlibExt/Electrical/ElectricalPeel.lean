import MathlibExt.Electrical.ElectricalLevels

/-!
# Elements of the big cell of the electrical orbit are recognized by the signs of linear functionals

Let `Λ` be an isotropic subspace of boundary voltages and currents that contains the constant
voltages, and let `x` be an element of the exterior algebra that represents it. If the functionals
`lev` have the same signs on `x` as on the element with all parameters `1`, then `Λ` arises from the
empty network by the operations `vᵢ(t)` with positive parameters `t`, in the order of the word
`(n, …, 2n - 1)(n - 1, …, 2n - 3) ⋯ (1)` (`exists_word`). The parameters are found one layer at a
time; a layer is determined by the vector `u` of `Λ` on which `v₀, Y₀, …, Y_{ℓ-2}` vanish.
-/

namespace MathlibExt.Electrical.Response

open ExteriorAlgebra Contraction

variable {R : Type*} [CommRing R] {n : ℕ}

/-! ## Elements that represent a subspace -/

section Rep

variable {M : Type*} [AddCommGroup M] [Module R M]

/-- `x` is of degree `d` over `Λ`, and is annihilated by `Λ`. -/
structure Rep (Λ : Submodule R M) (d : ℕ) (x : ExteriorAlgebra R M) : Prop where
  mem : x ∈ Λ.map (ι R) ^ d
  ann : ∀ w ∈ Λ, ι R w * x = 0

theorem Rep.map {Λ : Submodule R M} {d : ℕ} {x : ExteriorAlgebra R M} (h : Rep Λ d x)
    (g : Module.End R M) : Rep (Λ.map g) d (ExteriorAlgebra.map g x) where
  mem := by
    have h1 : (Λ.map g).map (ι R) = (Λ.map (ι R)).map (ExteriorAlgebra.map g).toLinearMap := by
      rw [← Submodule.map_comp, ← Submodule.map_comp, map_comp_ι]
    rw [h1, ← Submodule.map_pow]
    exact Submodule.mem_map_of_mem h.mem
  ann := by
    rintro _ ⟨w, hw, rfl⟩
    rw [← map_apply_ι, ← map_mul, h.ann w hw, map_zero]

theorem ctr_mem_pow {Λ : Submodule R M} (φ : Module.Dual R M) : ∀ {d : ℕ} {x : ExteriorAlgebra R M},
    x ∈ Λ.map (ι R) ^ (d + 1) → ctr φ x ∈ Λ.map (ι R) ^ d := by
  intro d
  induction d with
  | zero =>
    intro x hx
    rw [zero_add, pow_one] at hx
    obtain ⟨w, _, rfl⟩ := hx
    have := ctr_ι_mul φ w 1
    rw [mul_one, ctr_one, mul_zero, sub_zero] at this
    rw [this, pow_zero]
    exact Submodule.smul_mem _ _ (Submodule.one_le.mp le_rfl)
  | succ d ih =>
    intro x hx
    rw [pow_succ'] at hx
    refine Submodule.mul_induction_on hx ?_ fun a b ha hb => by rw [map_add]; exact add_mem ha hb
    rintro _ ⟨w, hw, rfl⟩ y hy
    rw [ctr_ι_mul]
    refine sub_mem (Submodule.smul_mem _ _ hy) ?_
    rw [pow_succ']
    exact Submodule.mul_mem_mul (Submodule.mem_map_of_mem hw) (ih hy)

theorem flag_mem_pow {Λ : Submodule R M} (γ : Module.Dual R M) (Y : ℕ → Module.Dual R M) :
    ∀ {k d : ℕ} {x : ExteriorAlgebra R M},
    x ∈ Λ.map (ι R) ^ (d + k + 1) → flag γ Y k x ∈ Λ.map (ι R) ^ d
  | 0, _, _, h => ctr_mem_pow γ h
  | k + 1, d, _, h => flag_mem_pow γ Y (k := k) (d := d) (ctr_mem_pow (Y k) h)

theorem flag_mul_ctr_comm (γ : Module.Dual R M) (Y : ℕ → Module.Dual R M) (φ : Module.Dual R M) :
    ∀ (k : ℕ) (x : ExteriorAlgebra R M),
      flag γ Y k (ctr φ x) = (-1 : R) ^ (k + 1) • ctr φ (flag γ Y k x)
  | 0, x => by
    have := LinearMap.congr_fun (ctr_mul_comm γ φ) x
    refine this.trans ?_
    rw [zero_add, pow_one, neg_one_smul]; rfl
  | k + 1, x => by
    have := LinearMap.congr_fun (ctr_mul_comm (Y k) φ) x
    change flag γ Y k (ctr (Y k) (ctr φ x)) = _ • ctr φ (flag γ Y k (ctr (Y k) x))
    rw [show ctr (Y k) (ctr φ x) = -(ctr φ (ctr (Y k) x)) from this, map_neg,
      flag_mul_ctr_comm γ Y φ k, pow_succ _ (k + 1), mul_neg_one, neg_smul]

theorem ctr_flag_base (γ : Module.Dual R M) (Y : ℕ → Module.Dual R M) :
    ∀ (k : ℕ) (x : ExteriorAlgebra R M), ctr γ (flag γ Y k x) = 0
  | 0, x => LinearMap.congr_fun (ctr_mul_self γ) x
  | k + 1, x => ctr_flag_base γ Y k (ctr (Y k) x)

theorem eq_zero_of_neg_one_pow_smul {N : Type*} [AddCommGroup N] [Module R N] {k : ℕ} {z : N}
    (h : (-1 : R) ^ k • z = 0) : z = 0 := by
  have := congrArg (fun z => (-1 : R) ^ k • z) h
  simpa only [smul_zero, smul_smul, ← mul_pow, neg_mul_neg, one_mul, one_pow, one_smul] using this

theorem ctr_flag (γ : Module.Dual R M) (Y : ℕ → Module.Dual R M) {k j : ℕ} (h : j < k)
    (x : ExteriorAlgebra R M) : ctr (Y j) (flag γ Y k x) = 0 := by
  have := flag_mul_ctr_comm γ Y (Y j) k x
  rw [show flag γ Y k (ctr (Y j) x) = 0 from LinearMap.congr_fun (flag_mul_ctr γ Y h) x] at this
  exact eq_zero_of_neg_one_pow_smul this.symm

theorem apply_eq_zero {φ : Module.Dual R M} {u : M} (h : ctr φ (ι R u) = 0) : φ u = 0 := by
  have h1 := ctr_ι_mul φ u 1
  rw [mul_one, h, ctr_one, mul_zero, sub_zero] at h1
  have := congrArg deg0 h1
  rwa [map_zero, map_smul, map_one, smul_eq_mul, mul_one, eq_comm] at this

end Rep

theorem evs_mem_pow {Λ : Submodule R (State R (Fin (n + 1)))} : ∀ {m l d : ℕ}
    {x : ExteriorAlgebra R (State R (Fin (n + 1)))},
    x ∈ Λ.map (ι R) ^ (d + m) → evs R n l m x ∈ Λ.map (ι R) ^ d
  | 0, _, _, _, h => h
  | m + 1, l, d, x, h => ctr_mem_pow _ (evs_mem_pow (m := m) (l := l + 1) (d := d + 1)
      (by rwa [show d + 1 + m = d + (m + 1) by omega]))

theorem ctr_evs : ∀ (m l j : ℕ), l ≤ j → j < l + m →
    ∀ x, ctr (Yf R n (2 * j + 1)) (evs R n l m x) = 0
  | 0, l, j, h1, h2 => by omega
  | m + 1, l, j, h1, h2 => fun x => by
    change ctr _ (ctr (Yf R n (2 * l + 1)) (evs R n (l + 1) m x)) = 0
    rcases Nat.eq_or_lt_of_le h1 with rfl | h
    · exact LinearMap.congr_fun (ctr_mul_self _) _
    · refine (LinearMap.congr_fun (ctr_mul_comm _ _) (evs R n (l + 1) m x)).trans ?_
      change -(ctr (Yf R n (2 * l + 1)) (ctr (Yf R n (2 * j + 1)) (evs R n (l + 1) m x))) = 0
      rw [ctr_evs m (l + 1) j h (by omega), map_zero, neg_zero]

/-! ## Inverse operations -/

section Inverse

variable {M : Type*} [AddCommGroup M] [Module R M] (Y : ℕ → Module.Dual R M) (a : ℕ → M)

/-- The inverse of `ops`. -/
def opsInv (t : ℕ → R) : ℕ → ℕ → Module.End R M
  | _, 0 => 1
  | c, l + 1 => opsInv t (c + 1) l * trans (a c) (Y c) (-t c)

theorem trans_mul_trans {v : M} {φ : Module.Dual R M} (h : φ v = 0) (s : R) :
    trans v φ s * trans v φ (-s) = 1 := LinearMap.ext fun p => by
  rw [Module.End.mul_apply, trans_apply, trans_apply, map_add, map_smul, map_smul, h, smul_zero,
    smul_zero, add_zero, Module.End.one_apply]
  module

theorem ops_mul_opsInv {t : ℕ → R} : ∀ (l d : ℕ), (∀ i, d ≤ i → i < d + l → Y i (a i) = 0) →
    ops Y a t d l * opsInv Y a t d l = 1
  | 0, _, _ => one_mul _
  | l + 1, d, h => by
    rw [ops, opsInv, mul_assoc, ← mul_assoc (ops Y a t (d + 1) l),
      ops_mul_opsInv l (d + 1) fun i h1 h2 => h i (by omega) (by omega), one_mul,
      trans_mul_trans (h d le_rfl (by omega))]

end Inverse

theorem opsInv_fix {v : State R (Fin (n + 1))} (t : ℕ → R) : ∀ (l d : ℕ),
    (∀ i, d ≤ i → i < d + l → Yf R n i v = 0) → opsInv (Yf R n) (av R n) t d l v = v
  | 0, _, _ => rfl
  | l + 1, d, h => by
    rw [opsInv, Module.End.mul_apply, trans_apply, h d le_rfl (by omega), zero_smul, smul_zero, add_zero,
      opsInv_fix t l (d + 1) fun i h1 h2 => h i (by omega) (by omega)]

theorem opsInv_apply_eq (t : ℕ → R) (φ : Module.Dual R (State R (Fin (n + 1)))) : ∀ (l d : ℕ),
    (∀ i, d ≤ i → i < d + l → φ (av R n i) = 0) → ∀ v,
      φ (opsInv (Yf R n) (av R n) t d l v) = φ v
  | 0, _, _, _ => rfl
  | l + 1, d, h, v => by
    rw [opsInv, Module.End.mul_apply, opsInv_apply_eq t φ l (d + 1) fun i h1 h2 =>
      h i (by omega) (by omega), trans_apply, map_add, map_smul, map_smul, h d le_rfl (by omega),
      smul_zero, smul_zero, add_zero]

/-- A form of the chain is the pairing with the vector of the chain, up to sign. -/
theorem Yf_eq_stateForm {i : ℕ} (hi : i < 2 * n + 1) (p : State R (Fin (n + 1))) :
    Yf R n i p = -es R i * stateForm R _ (av R n i) p := by
  have hd : ∀ (k : ℕ) (h : k < n + 1), dl R n k = unitVec R (⟨k, h⟩ : Fin (n + 1)) := fun k h => by
    funext j; simp [dl, unitVec, Pi.single_apply, Fin.ext_iff]
  rw [Yf, av, es, stateForm_apply]
  split_ifs with h
  · rw [cur_apply (by omega), hd _ (by omega)]; simp
  · rw [LinearMap.sub_apply, vol_apply (by omega), vol_apply (by omega), hd _ (by omega),
      hd _ (by omega)]
    simp [sub_dotProduct]

theorem stateForm_trans {i : ℕ} (hi : i < 2 * n + 1) (t : R) (p q : State R (Fin (n + 1))) :
    stateForm R _ (trans (av R n i) (Yf R n i) t p) (trans (av R n i) (Yf R n i) t q)
      = stateForm R _ p q := by
  have h1 : stateForm R _ (av R n i) (av R n i) = 0 := stateForm_isAlt _
  have h2 : stateForm R _ p (av R n i) = -stateForm R _ (av R n i) p := by
    rw [stateForm_apply, stateForm_apply, dotProduct_comm, dotProduct_comm p.2]; ring
  rw [trans_apply, trans_apply, Yf_eq_stateForm hi, Yf_eq_stateForm hi]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, h1, h2]
  ring

theorem stateForm_opsInv (t : ℕ → R) : ∀ (l d : ℕ), d + l ≤ 2 * n + 1 →
    ∀ p q : State R (Fin (n + 1)), stateForm R _ (opsInv (Yf R n) (av R n) t d l p)
      (opsInv (Yf R n) (av R n) t d l q) = stateForm R _ p q
  | 0, _, _, _, _ => rfl
  | l + 1, d, h, p, q => by
    rw [opsInv, Module.End.mul_apply, Module.End.mul_apply, stateForm_opsInv t l (d + 1) (by omega),
      stateForm_trans (by omega)]

theorem part_trans_self {i : ℕ} (h1 : 1 ≤ i) (hi : i < 2 * n + 1) (t : R)
    (v : State R (Fin (n + 1))) :
    part (Yf R n) i (trans (av R n i) (Yf R n i) t v)
      = part (Yf R n) i v + t * es R i * Yf R n i v := by
  have e1 : ∀ (g : Module.End R (State R (Fin (n + 1)))) c,
      part (Yf R n) c ∘ₗ g = part (fun j => Yf R n j ∘ₗ g) c := by
    intro g c
    induction c using Nat.twoStepInduction with
    | zero => rfl
    | one => rfl
    | more c h1 _ => rw [part, part, LinearMap.add_comp, h1]
  have h : part (Yf R n) i ∘ₗ trans (av R n i) (Yf R n i) t
      = part (Yf R n) i + (t * es R i) • Yf R n i := by
    refine ctr_injective ?_
    rw [e1, ← alt_one, alt_shift_self ((isChain n).isShift h1 hi t) (by omega) 0, alt_zero, one_mul,
      ctr_add, ctr_smul, alt_one]
  exact LinearMap.congr_fun h v

theorem Yf_eq_part {d : ℕ} (hd : 1 ≤ d) (v : State R (Fin (n + 1))) :
    Yf R n d v = part (Yf R n) (d + 1) v - part (Yf R n) (d - 1) v := by
  obtain ⟨d, rfl⟩ : ∃ d', d = d' + 1 := ⟨d - 1, by omega⟩
  rw [part, LinearMap.add_apply, Nat.add_sub_cancel]; ring

/-- The inverse operations, with the parameters read off from the partial sums `h`, make all partial
sums but the last vanish. -/
theorem part_opsInv {t h : ℕ → R} {m : ℕ} (hm : m ≤ 2 * n + 1) : ∀ (l d : ℕ), 1 ≤ d → d + l = m →
    (∀ c, d ≤ c → c < m → t c * es R c * h (c + 1) = h c) → ∀ v : State R (Fin (n + 1)),
    (∀ c < d, part (Yf R n) c v = 0) → (∀ c, d ≤ c → c ≤ m → part (Yf R n) c v = h c) →
    (∀ c < m, part (Yf R n) c (opsInv (Yf R n) (av R n) t d l v) = 0) ∧
      part (Yf R n) m (opsInv (Yf R n) (av R n) t d l v) = h m
  | 0, d, _, h1, _, v, h3, h4 => by
    obtain rfl : d = m := by omega
    exact ⟨h3, h4 d le_rfl le_rfl⟩
  | l + 1, d, h0, h1, h2, v, h3, h4 => by
    have key : ∀ c, c ≠ d → part (Yf R n) c (trans (av R n d) (Yf R n d) (-t d) v)
        = part (Yf R n) c v := fun c hc =>
      LinearMap.congr_fun ((isChain n).part_trans h0 (by omega) hc _) v
    rw [opsInv, Module.End.mul_apply]
    refine part_opsInv hm l (d + 1) (by omega) (by omega) (fun c h5 h6 => h2 c (by omega) h6) _
      (fun c hc => ?_) fun c h5 h6 => by rw [key c (by omega), h4 c (by omega) h6]
    by_cases hcd : c = d
    · subst hcd
      rw [part_trans_self h0 (by omega), h4 c le_rfl (by omega), Yf_eq_part h0,
        h4 (c + 1) (by omega) (by omega), h3 (c - 1) (by omega)]
      linear_combination -h2 c le_rfl (by omega)
    · rw [key c hcd, h3 c (by omega)]

/-! ## Levels -/

/-- An isotropic subspace that contains the constants, and in which the vertices `ℓ + 1, …, n` are
isolated. -/
structure IsLevel (l : ℕ) (Λ : Submodule R (State R (Fin (n + 1)))) : Prop where
  iso : ∀ p ∈ Λ, ∀ q ∈ Λ, stateForm R _ p q = 0
  tail : ∀ j ≤ n, (j = 0 ∨ l < j) → tail R n j ∈ Λ

theorem stateForm_tail (j : ℕ) (p : State R (Fin (n + 1))) :
    stateForm R _ (tail R n j) p = ∑ i : Fin (n + 1), if j ≤ (i : ℕ) then p.2 i else 0 := by
  rw [stateForm_apply, show (tail R n j).2 = 0 from rfl, zero_dotProduct, sub_zero, dotProduct]
  refine Finset.sum_congr rfl fun i _ => ?_
  change (if j ≤ (i : ℕ) then (1 : R) else 0) * p.2 i = _
  split_ifs <;> simp

theorem sum_tail_succ (c : Fin (n + 1) → R) (j : Fin (n + 1)) :
    (∑ i : Fin (n + 1), if (j : ℕ) ≤ (i : ℕ) then c i else 0)
      = c j + ∑ i : Fin (n + 1), if (j : ℕ) + 1 ≤ (i : ℕ) then c i else 0 := by
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j), if_pos le_rfl, add_comm]
  congr 1
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j), if_neg (by omega), add_zero]
  refine Finset.sum_congr rfl fun i hi => ?_
  have : (i : ℕ) ≠ j := fun h => Finset.ne_of_mem_erase hi (Fin.ext h)
  by_cases h : (j : ℕ) + 1 ≤ i
  · rw [if_pos h, if_pos (by omega)]
  · rw [if_neg h, if_neg (by omega)]

/-- A state with all `Σ_{i ≥ j} c_i = 0` has no currents. -/
theorem snd_eq_zero {p : State R (Fin (n + 1))}
    (h : ∀ j ≤ n, stateForm R _ (Response.tail R n j) p = 0) : p.2 = 0 := by
  funext j
  have h1 := sum_tail_succ p.2 j
  rw [← stateForm_tail, h j (by omega)] at h1
  by_cases hj : (j : ℕ) + 1 ≤ n
  · rw [← stateForm_tail, h _ hj, add_zero] at h1; exact h1.symm
  · rw [Finset.sum_eq_zero fun i _ => if_neg (by omega), add_zero] at h1; exact h1.symm

theorem mem_of_tails {Λ : Submodule R (State R (Fin (n + 1)))} (h : ∀ j ≤ n, Response.tail R n j ∈ Λ)
    (v : Fin (n + 1) → R) : ((v, 0) : State R (Fin (n + 1))) ∈ Λ := by
  have h1 : ∀ j : Fin (n + 1), ((unitVec R j, 0) : State R (Fin (n + 1))) ∈ Λ := fun j => by
    by_cases hj : (j : ℕ) + 1 ≤ n
    · have : ((unitVec R j, 0) : State R (Fin (n + 1)))
          = Response.tail R n j - Response.tail R n (j + 1) := by
        refine Prod.ext ?_ (by simp [Response.tail])
        funext i
        simp only [Response.tail, Prod.fst_sub, Pi.sub_apply, Pi.single_apply, Fin.ext_iff]
        split_ifs <;> first | omega | simp
      rw [this]; exact sub_mem (h j (by omega)) (h _ hj)
    · have : ((unitVec R j, 0) : State R (Fin (n + 1))) = Response.tail R n j := by
        refine Prod.ext ?_ rfl
        funext i
        simp only [Response.tail, Pi.single_apply, Fin.ext_iff]
        split_ifs <;> first | omega | rfl
      rw [this]; exact h j (by omega)
  have h2 : ((v, 0) : State R (Fin (n + 1))) = ∑ j, v j • ((unitVec R j, 0) : State R (Fin (n + 1))) := by
    refine Prod.ext ?_ ?_
    · funext i; simp [Prod.fst_sum, Finset.sum_apply, Pi.single_apply]
    · simp [Prod.snd_sum]
  rw [h2]
  exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (h1 j)

theorem IsLevel.eq_graph_zero {Λ : Submodule R (State R (Fin (n + 1)))} (h : IsLevel 0 Λ) :
    Λ = graph 0 := by
  have h1 : ∀ j ≤ n, Response.tail R n j ∈ Λ := fun j hj => h.tail j hj (by omega)
  ext ⟨v, c⟩
  rw [mem_graph]
  constructor
  · exact fun hp => snd_eq_zero fun j hj => h.iso _ (h1 j hj) _ hp
  · intro hc
    obtain rfl : c = 0 := hc
    exact mem_of_tails h1 v

/-! ## The parameters -/

variable (R n) in
/-- The layers `ℓ, …, 1` with the parameters `t`. -/
def word (t : ℕ → ℕ → R) : ℕ → Module.End R (State R (Fin (n + 1)))
  | 0 => 1
  | l + 1 => ops (Yf R n) (av R n) (t (l + 1)) (l + 1) (l + 1) * word t l

theorem word_congr {t t' : ℕ → ℕ → R} : ∀ l, (∀ j ≤ l, t j = t' j) → word R n t l = word R n t' l
  | 0, _ => rfl
  | l + 1, h => by
    rw [word, word, h (l + 1) le_rfl, word_congr l fun j hj => h j (by omega)]

/-- The vector on which `v₀, Y₀, …, Y_{ℓ-1}` vanish. -/
theorem exists_vector {l : ℕ} (hl : l + 1 ≤ n) {Λ : Submodule R (State R (Fin (n + 1)))}
    {x : ExteriorAlgebra R (State R (Fin (n + 1)))} (hx : Rep Λ (n + 1) x) :
    ∃ u ∈ Λ, vol R n 0 u = 0 ∧ (∀ j < l, Yf R n j u = 0) ∧
      (∀ j, l + 1 ≤ j → j < n → Yf R n (2 * j + 1) u = 0) ∧
      ∀ c, part (Yf R n) c u = (-1) ^ (l + 1) * lev R n (l + 1) l 1 c x := by
  have h1 : evs R n (l + 1) (n - (l + 1)) x ∈ Λ.map (ι R) ^ (1 + l + 1) :=
    evs_mem_pow (by rw [show 1 + l + 1 + (n - (l + 1)) = n + 1 by omega]; exact hx.mem)
  have h2 := flag_mem_pow (vol R n 0) (Yf R n) h1
  rw [pow_one] at h2
  obtain ⟨u, hu, h3⟩ := h2
  refine ⟨u, hu, apply_eq_zero ?_, fun j hj => apply_eq_zero ?_, fun j h4 h5 => apply_eq_zero ?_,
    fun c => ?_⟩
  · rw [h3, ctr_flag_base]
  · rw [h3, ctr_flag _ _ hj]
  · rw [h3]
    have := flag_mul_ctr_comm (vol R n 0) (Yf R n) (Yf R n (2 * j + 1)) l
      (evs R n (l + 1) (n - (l + 1)) x)
    rw [ctr_evs _ _ _ h4 (by omega), map_zero] at this
    exact eq_zero_of_neg_one_pow_smul this.symm
  · have h4 : part (Yf R n) c u = deg0 (ctr (part (Yf R n) c) (ι R u)) := by
      have := ctr_ι_mul (part (Yf R n) c) u 1
      rw [mul_one, ctr_one, mul_zero, sub_zero] at this
      rw [this, map_smul, map_one, smul_eq_mul, mul_one]
    rw [lev, LinearMap.comp_apply, val_apply, alt_one, flag_mul_ctr_comm, map_smul, smul_eq_mul,
      ← mul_assoc, ← mul_pow, neg_mul_neg, one_mul, one_pow, one_mul, h4, h3]

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The functionals of level `ℓ` have the same signs on `x` as on the element with parameters `1`. -/
def SameSigns (n l : ℕ) (x : ExteriorAlgebra K (State K (Fin (n + 1)))) : Prop :=
  ∀ k r c, k + r = l → (r = 0 ∨ l ≤ c ∧ c + r ≤ 2 * l + 1) →
    0 < lev K n l k r c x * lev K n l k r c (state K n (fun _ _ => 1) l)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem es_mul_self (i : ℕ) : es K i * es K i = 1 := by rw [es]; split_ifs <;> ring

theorem prod_mul_prod_pos {t : ℕ → K} (ht : ∀ i, 0 < t i) (s : Finset ℕ) :
    0 < (∏ i ∈ s, t i * es K i) * ∏ i ∈ s, (1 : K) * es K i := by
  rw [← Finset.prod_mul_distrib]
  refine Finset.prod_pos fun i _ => ?_
  calc 0 < t i := ht i
    _ = _ := by linear_combination (-t i) * es_mul_self (K := K) i

theorem pos_of_mul_mul_pos {a b c d : K} (h1 : 0 < a * b * (c * d)) (h2 : 0 < a * c) : 0 < b * d :=
  (pos_iff_pos_of_mul_pos (by linarith [mul_mul_mul_comm a b c d] : 0 < a * c * (b * d))).mp h2

/-- **The parameters exist** as soon as the functionals have the right signs. -/
theorem exists_word (hpos : ∀ a : K, 0 < a → IsUnit a) : ∀ (l : ℕ), l ≤ n →
    ∀ (Λ : Submodule K (State K (Fin (n + 1)))) (x : ExteriorAlgebra K (State K (Fin (n + 1)))),
    Rep Λ (n + 1) x → IsLevel l Λ → SameSigns n l x →
      ∃ t : ℕ → ℕ → K, (∀ j i, 0 < t j i) ∧ Λ = (graph 0).map (word K n t l)
  | 0, _, Λ, _, _, hΛ, _ => ⟨fun _ _ => 1, fun _ _ => one_pos, by
      rw [word, Module.End.one_eq_id, Submodule.map_id]; exact hΛ.eq_graph_zero⟩
  | l + 1, hl, Λ, x, hx, hΛ, hs => by
    obtain ⟨u, hu, hu0, hu1, hu2, hu3⟩ := exists_vector hl hx
    set s : ExteriorAlgebra K (State K (Fin (n + 1))) := state K n (fun _ _ => 1) l
    set h : ℕ → K := fun c => part (Yf K n) c u
    -- the signs of the partial sums
    have href : ∀ c, l + 1 ≤ c → c ≤ 2 * l + 2 →
        lev K n (l + 1) l 1 c (state K n (fun _ _ => 1) (l + 1))
          = (∏ i ∈ Finset.Ico c (2 * l + 2), (1 : K) * es K i) * lev K n l l 0 0 s := by
      intro c h1 h2
      obtain ⟨c, rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
      rw [lev_state_succ (fun _ _ => 1) hl le_rfl (by omega) (by omega)]
      congr 1
      rw [lev, lev, LinearMap.comp_apply, LinearMap.comp_apply, val, val, alt_zero, alt_zero]
    have hH : ∀ c, l + 1 ≤ c → c ≤ 2 * l + 1 → 0 < h c * es K c * h (c + 1) := by
      intro c h1 h2
      have p1 := hs l 1 c rfl (Or.inr ⟨h1, by omega⟩)
      have p2 := hs l 1 (c + 1) rfl (Or.inr ⟨by omega, by omega⟩)
      rw [href c h1 (by omega), Finset.prod_eq_prod_Ico_succ_bot (by omega)] at p1
      rw [href (c + 1) (by omega) (by omega)] at p2
      set P := ∏ i ∈ Finset.Ico (c + 1) (2 * l + 2), (1 : K) * es K i
      set V := lev K n l l 0 0 s
      set A := lev K n (l + 1) l 1 c x
      set B := lev K n (l + 1) l 1 (c + 1) x
      have e1 : h c = (-1) ^ (l + 1) * A := hu3 c
      have e2 : h (c + 1) = (-1) ^ (l + 1) * B := hu3 (c + 1)
      have e3 : ((-1 : K) ^ (l + 1)) * (-1) ^ (l + 1) = 1 := by
        rw [← mul_pow, neg_mul_neg, one_mul, one_pow]
      have h3 : 0 < (P * V) * (P * V) * (h c * es K c * h (c + 1)) := by
        calc 0 < _ := mul_pos p1 p2
          _ = _ := by rw [e1, e2]; linear_combination (-(A * es K c * P * V * B * P * V)) * e3
      by_contra h4
      exact absurd h3 (not_lt.mpr (mul_nonpos_of_nonneg_of_nonpos (mul_self_nonneg _) (not_lt.mp h4)))
    have hne : ∀ c, l + 1 ≤ c → c ≤ 2 * l + 2 → IsUnit (h c) := by
      intro c h1 h2
      have p1 := hs l 1 c rfl (Or.inr ⟨h1, by omega⟩)
      have h3 : IsUnit (h c * ((-1) ^ (l + 1) * lev K n (l + 1) l 1 c (state K n (fun _ _ => 1) (l + 1)))) := by
        have : h c * ((-1) ^ (l + 1) * lev K n (l + 1) l 1 c (state K n (fun _ _ => 1) (l + 1)))
            = ((-1 : K) * -1) ^ (l + 1) * (lev K n (l + 1) l 1 c x
              * lev K n (l + 1) l 1 c (state K n (fun _ _ => 1) (l + 1))) := by
          rw [show h c = _ from hu3 c, mul_pow]; ring
        rw [this, neg_mul_neg, one_mul, one_pow, one_mul]
        exact hpos _ p1
      exact isUnit_of_mul_isUnit_left h3
    -- the parameters of the layer
    have ht : ∀ c, ∃ t : K, 0 < t ∧ (l + 1 ≤ c → c < 2 * l + 2 → t * es K c * h (c + 1) = h c) := by
      intro c
      by_cases h1 : l + 1 ≤ c ∧ c < 2 * l + 2
      · obtain ⟨r, hr⟩ := (hne (c + 1) (by omega) (by omega)).exists_right_inv
        have hr0 : r ≠ 0 := by rintro rfl; rw [mul_zero] at hr; exact zero_ne_one hr
        refine ⟨h c * es K c * h (c + 1) * (r * r), mul_pos (hH c h1.1 (by omega))
          (mul_self_pos.mpr hr0), fun _ _ => ?_⟩
        linear_combination (h c * es K c * es K c * (h (c + 1) * r + 1)) * hr
          + h c * es_mul_self (K := K) c
      · exact ⟨1, one_pos, fun h2 h3 => absurd ⟨h2, h3⟩ h1⟩
    choose t ht0 ht1 using ht
    set O := ops (Yf K n) (av K n) t (l + 1) (l + 1)
    set O' := opsInv (Yf K n) (av K n) t (l + 1) (l + 1)
    have hOO : O * O' = 1 := ops_mul_opsInv _ _ _ _ fun i _ h2 => by
      rw [Yf_av _ _ (by omega), if_neg (by omega), if_neg (by omega)]
    set v := O' u
    have hv1 := part_opsInv (R := K) (n := n) (t := t) (h := h) (m := 2 * l + 2) (by omega) (l + 1) (l + 1)
      (by omega) (by omega) ht1 u (fun c hc => part_eq_zero c fun j hj => hu1 j (by omega))
      fun c _ _ => rfl
    have hvY : ∀ j < 2 * l + 1, Yf K n j v = 0 := by
      intro j hj
      rcases Nat.eq_zero_or_pos j with rfl | h1
      · exact hv1.1 1 (by omega)
      · rw [Yf_eq_part h1, hv1.1 _ (by omega), hv1.1 _ (by omega), sub_zero]
    have hvq : Yf K n (2 * l + 1) v = h (2 * l + 2) := by
      rw [Yf_eq_part (by omega), hv1.2, hv1.1 _ (by omega), sub_zero]
    have hv0 : vol K n 0 v = 0 := by
      rw [show vol K n 0 v = vol K n 0 u from opsInv_apply_eq t _ _ _ (fun i h1 h2 =>
        (isChain n).base i (by omega) (by omega)) u, hu0]
    have hvo : ∀ j, l + 1 ≤ j → j < n → Yf K n (2 * j + 1) v = 0 := fun j h1 h2 => by
      rw [show Yf K n (2 * j + 1) v = Yf K n (2 * j + 1) u from opsInv_apply_eq t _ _ _
        (fun i h3 h4 => by rw [Yf_av _ _ (by omega), if_neg (by omega), if_neg (by omega)]) u, hu2 j h1 h2]
    -- the peeled subspace
    have hiso : ∀ p ∈ Λ.map O', ∀ q ∈ Λ.map O', stateForm K _ p q = 0 := by
      rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
      rw [stateForm_opsInv t _ _ (by omega)]; exact hΛ.iso p hp q hq
    have htail : ∀ j ≤ n, (j = 0 ∨ l + 1 < j) → tail K n j ∈ Λ.map O' := fun j h1 h2 =>
      ⟨tail K n j, hΛ.tail j h1 h2, opsInv_fix t _ _ fun i h3 h4 => by
        rw [Yf_tail (by omega), if_neg (by omega)]⟩
    have hvΛ : v ∈ Λ.map O' := Submodule.mem_map_of_mem hu
    have hvt : v = -h (2 * l + 2) • tail K n (l + 1) := by
      have hvol : ∀ k ≤ n, vol K n k v = if l + 1 ≤ k then -h (2 * l + 2) else 0 := by
        intro k
        induction k with
        | zero => exact fun _ => by rw [hv0, if_neg (by omega)]
        | succ k ih =>
          intro hk
          have h1 : vol K n (k + 1) v = vol K n k v - Yf K n (2 * k + 1) v := by
            rw [Yf, if_neg (by omega), show (2 * k + 1) / 2 = k by omega, LinearMap.sub_apply]; ring
          rw [h1, ih (by omega)]
          rcases lt_trichotomy k l with h2 | rfl | h2
          · rw [hvY _ (by omega), if_neg (by omega), if_neg (by omega), sub_zero]
          · rw [hvq, if_neg (by omega), if_pos (by omega), zero_sub]
          · rw [hvo k (by omega) (by omega), if_pos (by omega), if_pos (by omega), sub_zero]
      have hcur : v.2 = 0 := by
        have hS : ∀ j ≤ l + 1, stateForm K _ (tail K n j) v = 0 := by
          intro j
          induction j with
          | zero => exact fun _ => hiso _ (htail 0 (by omega) (Or.inl rfl)) _ hvΛ
          | succ j ih =>
            intro hj
            have h1 := sum_tail_succ v.2 (⟨j, by omega⟩ : Fin (n + 1))
            simp only at h1
            rw [← stateForm_tail, ← stateForm_tail, ih (by omega), ← cur_apply] at h1
            have h2 : cur K n j v = 0 := by
              have := hvY (2 * j) (by omega)
              rwa [Yf, if_pos (by omega), show 2 * j / 2 = j by omega] at this
            rw [h2, zero_add] at h1; exact h1.symm
        refine snd_eq_zero fun j hj => ?_
        rcases Nat.lt_or_ge (l + 1) j with h1 | h1
        · exact hiso _ (htail j hj (Or.inr h1)) _ hvΛ
        · exact hS j h1
      refine Prod.ext ?_ ?_
      · funext i
        have := hvol i (by omega)
        rw [vol_apply (by omega)] at this
        rw [show v.1 i = _ from this]
        change _ = -h (2 * l + 2) * if l + 1 ≤ (i : ℕ) then (1 : K) else 0
        split_ifs <;> simp
      · rw [hcur]; change _ = -h (2 * l + 2) • (0 : Fin (n + 1) → K); rw [smul_zero]
    have hun : IsUnit (h (2 * l + 2)) := hne _ (by omega) le_rfl
    have hlev : IsLevel l (Λ.map O') := ⟨hiso, fun j h1 h2 => by
      by_cases h3 : j = l + 1
      · subst h3
        obtain ⟨r, hr⟩ := hun.exists_right_inv
        have : tail K n (l + 1) = -r • v := by
          rw [hvt, smul_smul, neg_mul_neg, mul_comm, hr, one_smul]
        rw [this]; exact Submodule.smul_mem _ _ hvΛ
      · exact htail j h1 (by omega)⟩
    set y := map O' x
    have hrep : Rep (Λ.map O') (n + 1) y := hx.map O'
    have hxy : map O y = x := by
      rw [← map_mul_apply, hOO, Module.End.one_eq_id, map_id]; rfl
    have hsy : SameSigns n l y := by
      intro k r c hk hr
      have key : ∀ c, l ≤ c → c ≤ 2 * l + 1 → (r = 0 ∨ c + r ≤ 2 * l + 1) →
          0 < lev K n l k r c y * lev K n l k r c s := by
        intro c h1 h2 h3
        have p := hs k (r + 1) (c + 1) (by omega) (Or.inr ⟨by omega, by omega⟩)
        rw [lev_state_succ (fun _ _ => 1) hl (by omega) h1 h2, ← hxy,
          lev_layer (hrep.ann v hvΛ) hv0 (fun j h1 h2 => ?_) (by rw [hvq]; exact hun) hl (by omega) h1 h2] at p
        · exact pos_of_mul_mul_pos p (prod_mul_prod_pos ht0 _)
        · rw [hvt, map_smul, Yf_tail h1, if_neg (by omega), smul_zero]
      rcases hr with rfl | hr
      · have := key l le_rfl (by omega) (Or.inl rfl)
        rw [lev, val, alt_zero] at this ⊢
        exact this
      · exact key c hr.1 (by omega) (Or.inr hr.2)
    obtain ⟨t', ht', hΛ'⟩ := exists_word hpos l (by omega) (Λ.map O') y hrep hlev hsy
    refine ⟨fun j => if j = l + 1 then t else t' j, fun j i => ?_, ?_⟩
    · simp only; split_ifs
      · exact ht0 i
      · exact ht' j i
    · have h1 : word K n (fun j => if j = l + 1 then t else t' j) l = word K n t' l :=
        word_congr l fun j hj => if_neg (by omega)
      rw [word, h1, if_pos rfl, Module.End.mul_eq_comp, Submodule.map_comp, ← hΛ', ← Submodule.map_comp,
        ← Module.End.mul_eq_comp, hOO, Module.End.one_eq_id, Submodule.map_id]

end Ordered

end MathlibExt.Electrical.Response
