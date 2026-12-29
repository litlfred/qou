import BraidKnotOctonion.MixedTensor.Algebra
import BraidKnotOctonion.BrokenRimTableaux
import Mathlib.Algebra.MvPolynomial.Funext

/-!
# The Frobenius formula for the two-sided Hecke algebra

Halverson, *A q-rational Murnaghan–Nakayama rule*, formula (2.6) and Theorem 3.5.

* `TwoHecke.std h l l'`: the element `T_ζ = T_{ζ⁺} ⊗ e^{⊗h} ⊗ T*_{ζ⁻}` of (1.3). A partition is given by the list of its
  parts minus `1`, the last part first.
* `stairs d m n`: the staircases `γ` with `γ⁺ ⊢ m − k` and `γ⁻ ⊢ n − k` for some `k`, as increasing functions on `Fin d`.
* `TwoHecke.chi q m n γ`: the character of the algebra on the highest-weight vectors of weight `γ` in the mixed tensor space.
* `frobenius`: **formula (2.6)**, `[r]^h p̃_ζ(x; t) = ∑_γ χ_γ(T_ζ) s_γ(x)`, `t = q²`.
* `chi_std_eq_tableaux`: **Theorem 3.5**, `χ_γ(T_ζ) = [r]^h ∑_Γ wt(Γ)`, the sum over the broken rim hook tableaux of shape
  `γ` and type `ζ`.

The base ring of the first part is any commutative ring; the theorems are over a field of characteristic `0` for `q ≠ 0` not
a root of unity, and every `r ≥ 1`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.Braiding.JimboCoproduct QOU.SchurWeyl
open QOU.Mathlib.Bialternant QOU.SchurWeyl.HeckeFrobenius QOU.SchurWeyl.BrokenRimHook QOU.Mathlib QOU.Mathlib.RSSYTSchur GenericParameter

variable {R : Type*} [CommRing R]

/-! ## The standard elements -/

namespace TwoHecke

variable (t : Rˣ) (r m n : ℕ)

/-- `g_i⁻¹`. -/
noncomputable def gi (i : ℕ) : TwoHecke t r m n := ((t⁻¹ : Rˣ) : R) • (g t r m n i - ((t : R) - 1) • 1)

/-- `g*_j⁻¹`. -/
noncomputable def gsi (j : ℕ) : TwoHecke t r m n := ((t⁻¹ : Rˣ) : R) • (gs t r m n j - ((t : R) - 1) • 1)

theorem g_mul_gi {i : ℕ} (hi : i + 1 < m) : g t r m n i * gi t r m n i = 1 := by
  rw [gi, mul_smul_comm, mul_sub, mul_smul_comm, mul_one, (rels t r m n).quad i hi, add_sub_cancel_left, smul_smul,
    t.inv_mul, one_smul]

theorem gs_mul_gsi {j : ℕ} (hj : j + 1 < n) : gs t r m n j * gsi t r m n j = 1 := by
  rw [gsi, mul_smul_comm, mul_sub, mul_smul_comm, mul_one, (rels t r m n).quads j hj, add_sub_cancel_left, smul_smul,
    t.inv_mul, one_smul]

/-- `e_{m−k,k+1}`: `e`, conjugated by `(g_{m−k} ⋯ g_{m−1}) (g*_k⁻¹ ⋯ g*_1⁻¹)`. -/
noncomputable def ctr : ℕ → TwoHecke t r m n
  | 0 => e t r m n
  | k + 1 => g t r m n (m - 2 - k) * gsi t r m n k * ctr k * gs t r m n k * gi t r m n (m - 2 - k)

/-- `T_ζ = T_{ζ⁺} ⊗ e^{⊗h} ⊗ T*_{ζ⁻}`, with `e^{⊗h} = e e_{m−1,2} ⋯ e_{m−h+1,h}`. The lists are those of the parts of
`ζ⁺` and of `ζ⁻` minus `1`. -/
noncomputable def std (h : ℕ) (l l' : List ℕ) : TwoHecke t r m n :=
  cycles (g t r m n) l * run (ctr t r m n) h * cycles (fun j => gsi t r m n (h + j)) l'

end TwoHecke

section Smul

variable {A : Type*} [Ring A] [Algebra R A]

theorem run_smul (c : R) (g : ℕ → A) : ∀ k, run (fun i => c • g i) k = c ^ k • run g k
  | 0 => by rw [run, run, pow_zero, one_smul]
  | k + 1 => by rw [run, run, run_smul c g k, smul_mul_smul_comm, pow_succ]

theorem cycles_smul (c : R) (g : ℕ → A) : ∀ l : List ℕ, cycles (fun i => c • g i) l = c ^ l.sum • cycles g l
  | [] => by rw [cycles, cycles, List.sum_nil, pow_zero, one_smul]
  | m :: l => by rw [cycles, cycles, cycles_smul c g l, run_smul, smul_mul_smul_comm, List.sum_cons, add_comm, pow_add]

end Smul

variable {d m n : ℕ}

theorem act_g (q : Rˣ) {i : ℕ} (hi : i + 1 < m) : (act d q m n (TwoHecke.g _ _ m n i)).1 = gOp d q m n i :=
  congrArg Subtype.val (TwoHecke.ofRels_g _ hi)

theorem act_gs (q : Rˣ) {j : ℕ} (hj : j + 1 < n) : (act d q m n (TwoHecke.gs _ _ m n j)).1 = gsOp d q m n j :=
  congrArg Subtype.val (TwoHecke.ofRels_gs _ hj)

theorem act_e (q : Rˣ) (hm : 0 < m) (hn : 0 < n) : (act d q m n (TwoHecke.e _ _ m n)).1 = con0 R d (q : R) m n :=
  congrArg Subtype.val (TwoHecke.ofRels_e _ hm hn)

theorem act_gi (q : Rˣ) {i : ℕ} (hi : i + 1 < m) : (act d q m n (TwoHecke.gi _ _ m n i)).1 =
    ((q⁻¹ : Rˣ) : R) • opV R d m n (bri (q : R) ((q⁻¹ : Rˣ) : R) m i) := by
  rw [← gOp_inv q hi, TwoHecke.gi, map_smul, map_sub, map_smul, map_one, ← act_g q hi]
  rfl

theorem act_gsi (q : Rˣ) {j : ℕ} (hj : j + 1 < n) : (act d q m n (TwoHecke.gsi _ _ m n j)).1 =
    ((q⁻¹ : Rˣ) : R) • opW R d m n (brd ((q⁻¹ : Rˣ) : R) (q : R) n j) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [TwoHecke.gsi, map_smul, map_sub, map_smul, map_one]
  change (((q ^ 2)⁻¹ : Rˣ) : R) • ((act d q m n (TwoHecke.gs _ _ m n j)).1 - (((q ^ 2 : Rˣ) : R) - 1) • 1) = _
  rw [act_gs q hj, gsOp, bri, if_pos hj, map_sub, map_smul, map_one, ← inv_pow, Units.val_pow_eq_pow_val,
    Units.val_pow_eq_pow_val]
  generalize opW R d m n _ = X
  generalize (q : R) = a at *
  generalize ((q⁻¹ : Rˣ) : R) = b at *
  have h1 : b ^ 2 * a = b := by linear_combination b * hqi
  have h2 : b ^ 2 * (a * (b - a)) + b ^ 2 * (a ^ 2 - 1) = 0 := by linear_combination b ^ 2 * hqi
  calc _ = (b ^ 2 * a) • X - (b ^ 2 * (a * (b - a)) + b ^ 2 * (a ^ 2 - 1)) • (1 : Module.End R _) := by module
    _ = _ := by rw [h1, h2, zero_smul, sub_zero]

theorem act_ctr (q : Rˣ) : ∀ k, k < m → k < n →
    (act d q m n (TwoHecke.ctr _ _ m n k)).1 = con d (q : R) ((q⁻¹ : Rˣ) : R) m n k
  | 0, hm, hn => act_e q hm hn
  | k + 1, hm, hn => by
    rw [TwoHecke.ctr, con_succ, map_mul, map_mul, map_mul, map_mul]
    change (act d q m n _).1 * (act d q m n _).1 * (act d q m n _).1 * (act d q m n _).1 * (act d q m n _).1 = _
    rw [act_g q (by omega), act_gsi q hn, act_ctr q k (by omega) (by omega), act_gs q hn, act_gi q (by omega), gOp, gsOp]
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
    rw [show ((q⁻¹ : Rˣ) : R) * ((q : R) * (((q⁻¹ : Rˣ) : R) * (q : R))) = 1 by
      rw [q.inv_mul, mul_one, q.inv_mul], one_smul]

theorem act_std (q : Rˣ) {h : ℕ} {l l' : List ℕ} (hm : size l + h = m) (hn : size l' + h = n) :
    (act d q m n (TwoHecke.std _ _ m n h l l')).1 =
      ((q : R) ^ l.sum * ((q⁻¹ : Rˣ) : R) ^ l'.sum) • stdOp d (q : R) ((q⁻¹ : Rˣ) : R) m n h l l' := by
  let φ : TwoHecke (q ^ 2) d m n →ₐ[R] Module.End R ((Fin m → Fin d) × (Fin n → Fin d) → R) :=
    (com (mixed (d := d) (q : R) ((q⁻¹ : Rˣ) : R) m n)).val.comp (act d q m n)
  change φ (TwoHecke.std _ _ m n h l l') = _
  rw [TwoHecke.std, map_mul, map_mul, map_cycles, map_cycles, map_run, stdOp,
    cycles_congr (g := fun i => φ (TwoHecke.g _ _ m n i)) (g' := fun i => (q : R) • opV R d m n (brd (q : R) ((q⁻¹ : Rˣ) : R) m i)) fun i hi =>
      act_g q (by omega),
    cycles_congr (g := fun j => φ (TwoHecke.gsi _ _ m n (h + j))) (g' := fun j => ((q⁻¹ : Rˣ) : R) • opW R d m n (brd ((q⁻¹ : Rˣ) : R) (q : R) n (h + j))) fun j hj =>
      act_gsi q (by omega),
    run_congr (g := fun k => φ (TwoHecke.ctr _ _ m n k)) (g' := con d (q : R) ((q⁻¹ : Rˣ) : R) m n) fun k hk => act_ctr q k (by omega) (by omega),
    cycles_smul (q : R) fun i => opV R d m n (brd (q : R) ((q⁻¹ : Rˣ) : R) m i),
    cycles_smul ((q⁻¹ : Rˣ) : R) fun j => opW R d m n (brd ((q⁻¹ : Rˣ) : R) (q : R) n (h + j)), map_cycles (opV R d m n), map_cycles (opW R d m n)]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  rw [mul_comm]

/-! ## The trace of a standard element -/

theorem ramPoly_scale {N : ℕ} {q qi : R} (hqi : q * qi = 1) (k : ℕ) (x : Fin N → R) :
    q ^ k * ramPoly q qi (k + 1) x = ramPoly (q ^ 2) 1 (k + 1) x := by
  rw [ramPoly, ramPoly, mul_sum]
  refine sum_congr rfl fun κ hκ => ?_
  have hs : ∑ j, κ j = k + 1 := (mem_piAntidiag.1 hκ).1
  have h1 : (AlternantWalk.supp κ).card ≤ k + 1 := by
    rw [← hs, card_eq_sum_ones]
    refine (sum_le_sum fun j hj => ?_).trans (sum_le_univ_sum_of_nonneg fun _ => Nat.zero_le _)
    exact Nat.one_le_iff_ne_zero.2 (by simpa [AlternantWalk.supp] using hj)
  have h2 : 0 < (AlternantWalk.supp κ).card := by
    refine card_pos.2 ?_
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have : ∑ j, κ j = 0 := sum_eq_zero fun j _ => by
      by_contra hj
      have : j ∈ AlternantWalk.supp κ := by simpa [AlternantWalk.supp] using hj
      rw [h] at this
      exact absurd this (notMem_empty j)
    omega
  obtain ⟨s, hs⟩ : ∃ s, (AlternantWalk.supp κ).card = s + 1 := ⟨_, (Nat.succ_pred_eq_of_pos h2).symm⟩
  rw [hs]
  obtain ⟨u, rfl⟩ : ∃ u, k = s + u := ⟨k - s, by omega⟩
  have h3 : q ^ 2 - 1 = q * (q - qi) := by linear_combination hqi
  rw [h3, show s + u + 1 - (s + 1) = u by omega, Nat.add_sub_cancel, mul_pow, ← pow_mul, pow_add]
  ring

theorem ramPoly_smul {N : ℕ} (a b c : R) (k : ℕ) (x : Fin N → R) :
    ramPoly a b k (fun i => c * x i) = c ^ k * ramPoly a b k x := by
  rw [ramPoly, ramPoly, mul_sum]
  refine sum_congr rfl fun κ hκ => ?_
  simp only [mul_pow, prod_mul_distrib]
  rw [prod_pow_eq_pow_sum, (mem_piAntidiag.1 hκ).1]
  ring

theorem cowt_units (x : Fin d → Rˣ) (i : Fin d) :
    cowt (fun i => (x i : R)) i = ((∏ i, x i : Rˣ) : R) * ((x i)⁻¹ : Rˣ) := by
  have h := mul_cowt (fun i => (x i : R)) i
  rw [Units.coe_prod, ← h, mul_comm (x i : R), mul_assoc, (x i).mul_inv, mul_one]

/-- The type of `ζ`: the parts of `ζ⁺`, and the parts of `ζ⁻` with the sign `−`. -/
def type (l l' : List ℕ) : List ℤ := (l.map fun k : ℕ => (k : ℤ) + 1) ++ l'.map fun k : ℕ => -((k : ℤ) + 1)

theorem power_pos (t : Rˣ) (k : ℕ) (x : Fin d → Rˣ) : power t ((k : ℤ) + 1) x = ramPoly (t : R) 1 (k + 1) fun i => (x i : R) := by
  rw [power, if_pos (by omega)]; rfl

theorem power_neg (t : Rˣ) (k : ℕ) (x : Fin d → Rˣ) :
    power t (-((k : ℤ) + 1)) x = ramPoly ((t⁻¹ : Rˣ) : R) 1 (k + 1) fun i => ((x i)⁻¹ : Rˣ) := by
  rw [power, if_neg (by omega), if_pos (by omega), neg_neg]; rfl

theorem prod_map_scale {f g : ℕ → R} (c : R) (h : ∀ k, c ^ k * f k = g k) : ∀ l : List ℕ,
    c ^ l.sum * (l.map f).prod = (l.map g).prod
  | [] => by simp
  | k :: l => by
    rw [List.sum_cons, List.map_cons, List.map_cons, List.prod_cons, List.prod_cons, ← prod_map_scale c h l, ← h, pow_add]
    ring

/-- **The trace of a standard element** on the mixed tensor space. -/
theorem trace_act_std (q : Rˣ) (x : Fin d → Rˣ) {h : ℕ} {l l' : List ℕ} (hm : size l + h = m) (hn : size l' + h = n) :
    LinearMap.trace R _ (diag (mixed (q : R) ((q⁻¹ : Rˣ) : R) m n) (fun i => (x i : R)) *
        (act d q m n (TwoHecke.std _ _ m n h l l')).1) =
      ((∏ i, x i : Rˣ) : R) ^ n * ((∑ k ∈ range d, ((q ^ 2 : Rˣ) : R) ^ k) ^ h *
        ((type l l').map fun k => power (q ^ 2) k x).prod) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hqi' : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := q.inv_mul
  rw [act_std q hm hn, mul_smul_comm, map_smul, trace_stdOp hqi _ l l' h m n hm hn, smul_eq_mul, type, List.map_append,
    List.prod_append, List.map_map, List.map_map]
  have e1 : (q : R) ^ l.sum * (l.map fun m => ramPoly (q : R) ((q⁻¹ : Rˣ) : R) (m + 1) fun i => (x i : R)).prod =
      (l.map ((fun k => power (q ^ 2) k x) ∘ fun k : ℕ => (k : ℤ) + 1)).prod :=
    prod_map_scale _ (fun k => by
      rw [ramPoly_scale hqi, Function.comp_apply, power_pos, Units.val_pow_eq_pow_val]) l
  have e2 : ((q⁻¹ : Rˣ) : R) ^ l'.sum *
      (l'.map fun m => ramPoly ((q⁻¹ : Rˣ) : R) (q : R) (m + 1) (cowt fun i => (x i : R))).prod =
      ((∏ i, x i : Rˣ) : R) ^ size l' * (l'.map ((fun k => power (q ^ 2) k x) ∘ fun k : ℕ => -((k : ℤ) + 1))).prod := by
    rw [prod_map_scale (g := fun k => ((∏ i, x i : Rˣ) : R) ^ (k + 1) * power (q ^ 2) (-((k : ℤ) + 1)) x) _ (fun k => by
      rw [ramPoly_scale hqi', power_neg, ← ramPoly_smul, ← inv_pow, Units.val_pow_eq_pow_val]
      exact congrArg _ (funext (cowt_units x))) l']
    clear hn
    induction l' with
    | nil => simp [size]
    | cons k l' ih =>
      rw [List.map_cons, List.prod_cons, ih, size_cons, List.map_cons, List.prod_cons, Function.comp_apply]
      ring
  rw [← e1, ← hn, pow_add, Units.val_pow_eq_pow_val, Units.coe_prod]
  rw [Units.coe_prod] at e2
  linear_combination ((∏ i, (x i : R)) * ∑ k ∈ range d, ((q : R) ^ 2) ^ k) ^ h * (q : R) ^ l.sum *
    (l.map fun m => ramPoly (q : R) ((q⁻¹ : Rˣ) : R) (m + 1) fun i => (x i : R)).prod * e2

/-! ## Staircases -/

/-- The staircases `γ` with `γ⁺ ⊢ m − k` and `γ⁻ ⊢ n − k` for some `k`, as increasing functions on `Fin d`. -/
def stairs (d m n : ℕ) : Finset (Fin d → ℤ) :=
  (Fintype.piFinset fun _ => Icc (-(n : ℤ)) m).filter fun γ =>
    (∀ i j : Fin d, i ≤ j → γ i ≤ γ j) ∧ ∑ i, γ i = m - n ∧ ∑ i, max (γ i) 0 ≤ m

theorem mem_stairs {γ : Fin d → ℤ} : γ ∈ stairs d m n ↔ Monotone γ ∧ ∑ i, γ i = m - n ∧ ∑ i, max (γ i) 0 ≤ m := by
  rw [stairs, mem_filter, Fintype.mem_piFinset]
  refine ⟨fun h => ⟨fun i j hij => h.2.1 i j hij, h.2.2⟩, fun h => ⟨fun i => ?_, fun i j hij => h.1 hij, h.2⟩⟩
  have h1 : max (γ i) 0 ≤ ∑ i, max (γ i) 0 :=
    single_le_sum (f := fun i => max (γ i) 0) (fun i _ => le_max_right _ _) (mem_univ i)
  have h2 : max (-γ i) 0 ≤ ∑ i, max (-γ i) 0 :=
    single_le_sum (f := fun i => max (-γ i) 0) (fun i _ => le_max_right _ _) (mem_univ i)
  have h3 : ∑ i, max (γ i) 0 - ∑ i, max (-γ i) 0 = ∑ i, γ i := by
    rw [← sum_sub_distrib]; exact sum_congr rfl fun i _ => by omega
  obtain ⟨-, h4, h5⟩ := h
  rw [mem_Icc]
  constructor <;> omega

/-- The weight of a staircase in the mixed tensor space, where `W = V* ⊗ det`. -/
def wtOf (n : ℕ) (γ : Fin d → ℤ) (i : Fin d) : ℕ := (γ i + n).toNat

theorem neg_le_of_mem_stairs {γ : Fin d → ℤ} (h : γ ∈ stairs d m n) (i : Fin d) : -(n : ℤ) ≤ γ i :=
  (mem_Icc.1 (Fintype.mem_piFinset.1 (mem_filter.1 h).1 i)).1

/-- **The character `χ_γ`**: the trace on the highest-weight vectors of weight `γ` in the mixed tensor space. -/
noncomputable def TwoHecke.chi (q : Rˣ) (m n : ℕ) (γ : Fin d → ℤ) : TwoHecke (q ^ 2) d m n →ₗ[R] R :=
  LinearMap.trace R _ ∘ₗ (hwEnd (mixed (q : R) ((q⁻¹ : Rˣ) : R) m n) (wtOf n γ)).toLinearMap ∘ₗ (act d q m n).toLinearMap

theorem content_add (b : Fin n → Fin d) (x : Fin d) : content b x + ∑ k, (if b k = x then 0 else 1) = n := by
  rw [content_eq_sum, ← sum_add_distrib, sum_congr rfl (g := fun _ => 1) fun k _ => by split_ifs <;> rfl]
  simp

section Field

variable {K : Type*} [Field K] {q : Kˣ}

/-- The weights that occur in the mixed tensor space. -/
theorem weight_of_mem_hw (hgen : NotRootOfUnity (q : K)) {μ : Fin d → ℕ}
    {v : (Fin m → Fin d) × (Fin n → Fin d) → K} (hv : v ∈ hw (mixed (q : K) ((q⁻¹ : Kˣ) : K) m n) μ)
    {a : Fin m → Fin d} {b : Fin n → Fin d} (hab : v (a, b) ≠ 0) (x : Fin d) : μ x + content b x = content a x + n := by
  have h1 := mul_right_cancel₀ hab (hv.1 (fun y => if y = x then (q : K) else 1) (a, b))
  change (∏ k, (fun y => if y = x then (q : K) else 1) (a k)) * ∏ k, cowt (fun y => if y = x then (q : K) else 1) (b k) = _
    at h1
  have h2 : ∀ y, cowt (fun y => if y = x then (q : K) else 1) y = (q : K) ^ (if y = x then 0 else 1) := fun y => by
    rw [cowt, prod_ite_eq']
    by_cases h : y = x
    · subst h; rw [if_neg (notMem_erase _ _), if_pos rfl, pow_zero]
    · rw [if_pos (mem_erase.2 ⟨Ne.symm h, mem_univ _⟩), if_neg h, pow_one]
  simp only [h2] at h1
  rw [prod_eq_prod_pow_content (fun y => if y = x then (q : K) else 1) a, prod_pow_eq_pow_sum] at h1
  simp only [ite_pow, one_pow, prod_ite_eq', mem_univ, if_true] at h1
  rw [← pow_add] at h1
  have h3 := pow_left_injective q.ne_zero hgen h1
  have h4 := content_add b x
  omega

variable [CharZero K] [NeZero d]

omit [CharZero K] in
theorem sum_pow_ne_zero (hgen : NotRootOfUnity (q : K)) {k : ℕ} (hk : k ≠ 0) : ∑ j ∈ range k, ((q : K) ^ 2) ^ j ≠ 0 := by
  intro h
  have h1 := geom_sum_mul ((q : K) ^ 2) k
  rw [h, zero_mul, ← pow_mul] at h1
  have h2 := pow_left_injective q.ne_zero hgen (show (q : K) ^ (2 * k) = (q : K) ^ 0 by
    rw [pow_zero]; exact (sub_eq_zero.1 h1.symm))
  omega

variable (q) in
/-- The mixed tensor space as a summand of `V^{⊗(m + (d−1)n)}`. -/
noncomputable def fieldSummand (hgen : NotRootOfUnity (q : K)) (m n : ℕ) :
    Summand (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) (word (q : K) ((q⁻¹ : Kˣ) : K) (m + (d - 1) * n)) :=
  mixedSummand q.mul_inv (c := (qfac (q : K) (d - 1))⁻¹)
    (inv_mul_cancel₀ (prod_ne_zero_iff.2 fun k _ => sum_pow_ne_zero hgen (Nat.succ_ne_zero k))) m n

/-- **The trace of `D` times any element of the algebra**, in the characters `χ_γ` and the rational Schur functions. -/
theorem trace_act_eq (hgen : NotRootOfUnity (q : K)) (x : Fin d → Kˣ) (a : TwoHecke (q ^ 2) d m n) :
    LinearMap.trace K _ (diag (mixed (q : K) ((q⁻¹ : Kˣ) : K) m n) (fun i => (x i : K)) * (act d q m n a).1) =
      ((∏ i, x i : Kˣ) : K) ^ n * ∑ γ ∈ stairs d m n, TwoHecke.chi q m n γ a * ratSchur γ x := by
  have e := fieldSummand (d := d) q hgen m n
  have hd : 1 ≤ d := Nat.one_le_iff_ne_zero.2 (NeZero.ne d)
  have hsub : (stairs d m n).image (wtOf n) ⊆ domWeights d (m + (d - 1) * n) := fun μ hμ => by
    obtain ⟨γ, hγ, rfl⟩ := mem_image.1 hμ
    have h1 := neg_le_of_mem_stairs hγ
    obtain ⟨h2, h3, -⟩ := mem_stairs.1 hγ
    refine mem_domWeights.2 ⟨?_, fun i j hij => ?_⟩
    · have h4 : ((∑ i, wtOf n γ i : ℕ) : ℤ) = ∑ i, γ i + d * n := by
        rw [Nat.cast_sum, sum_congr rfl (g := fun i => γ i + n) fun i _ => by
          have := h1 i
          simp only [wtOf]; omega, sum_add_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
      obtain ⟨k, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by omega⟩
      rw [h3] at h4
      push_cast at h4
      have h5 : ((∑ i, wtOf n γ i : ℕ) : ℤ) = ((m + (k + 1 - 1) * n : ℕ) : ℤ) := by
        push_cast [Nat.add_sub_cancel]; push_cast; linarith
      exact_mod_cast h5
    · have := h2 (show i ≤ j by rw [Fin.le_def]; omega)
      rw [wtOf, wtOf]; omega
  have key : ∀ (qi : K), qi = (q : K)⁻¹ → ∀ {A : Type} [Finite A] {S : URep K d A}
      (_ : Summand S (word (q : K) qi (m + (d - 1) * n))) (T : com S) (h : Fin d → K),
      LinearMap.trace K _ (diag S h * T.1) = ∑ μ ∈ domWeights d (m + (d - 1) * n),
        LinearMap.trace K _ (hwEnd S μ T) * schur d μ h := by
    rintro _ rfl A _ S e T h
    exact trace_eq_sum' q.ne_zero hgen _ e T h
  have hinj : ∀ γ ∈ stairs d m n, ∀ δ ∈ stairs d m n, wtOf n γ = wtOf n δ → γ = δ := fun γ hγ δ hδ h => by
    funext i
    have h1 := neg_le_of_mem_stairs hγ i
    have h2 := neg_le_of_mem_stairs hδ i
    have h3 := congrFun h i
    simp only [wtOf] at h3
    omega
  rw [key _ (Units.val_inv_eq_inv_val q) e, ← sum_subset hsub, sum_image hinj, mul_sum]
  · refine sum_congr rfl fun γ hγ => ?_
    rw [ratSchur_eq (neg_le_of_mem_stairs hγ) (mem_stairs.1 hγ).1, zpow_neg, zpow_natCast]
    have h1 : parts (-(n : ℤ)) γ = wtOf n γ := funext fun j => by rw [parts, wtOf, sub_neg_eq_add]
    have h2 : ((∏ i, x i : Kˣ) : K) ^ n * ((((∏ i, x i) ^ n)⁻¹ : Kˣ) : K) = 1 := by
      rw [← Units.val_pow_eq_pow_val, Units.mul_inv]
    rw [h1]
    change TwoHecke.chi q m n γ a * _ = _
    linear_combination -(TwoHecke.chi q m n γ a * schur d (wtOf n γ) fun i => (x i : K)) * h2
  · intro μ hμ hn
    have h1 : hw (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) μ = ⊥ := by
      refine (Submodule.eq_bot_iff _).2 fun v hv => ?_
      by_contra hne
      obtain ⟨⟨a, b⟩, hab⟩ := Function.ne_iff.1 hne
      have h2 := weight_of_mem_hw hgen hv hab
      refine hn (mem_image.2 ⟨fun x => (μ x : ℤ) - n, mem_stairs.2 ⟨fun i j hij => ?_, ?_, ?_⟩, funext fun x => ?_⟩)
      · have := (mem_domWeights.1 hμ).2.monotone hij
        simp only; omega
      · have h3 : ∀ x, (μ x : ℤ) - n = content a x - content b x := fun x => by have := h2 x; omega
        simp only [h3]
        rw [sum_sub_distrib, ← Nat.cast_sum, ← Nat.cast_sum, sum_content, sum_content]
      · refine (sum_le_sum (g := fun x => (content a x : ℤ)) fun x _ => ?_).trans (by
          rw [← Nat.cast_sum, sum_content])
        have := h2 x
        omega
      · simp only [wtOf]; omega
    have h3 : hwEnd (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) μ (act d q m n a) = 0 :=
      LinearMap.ext fun v => by
        have h4 : (v : (Fin m → Fin d) × (Fin n → Fin d) → K) = 0 := (Submodule.mem_bot K).1 (h1.le v.2)
        rw [show v = 0 from Subtype.ext h4, map_zero, map_zero]
    rw [h3, map_zero, zero_mul]

/-- **The Frobenius formula** (Halverson 1995, (2.6)): `[r]^h p̃_ζ(x; t) = ∑_γ χ_γ(T_ζ) s_γ(x)`, `t = q²`, for
`ζ⁺ ⊢ m − h` and `ζ⁻ ⊢ n − h`. -/
theorem frobenius (hgen : NotRootOfUnity (q : K)) (x : Fin d → Kˣ) {h : ℕ} {l l' : List ℕ} (hm : size l + h = m)
    (hn : size l' + h = n) :
    (∑ k ∈ range d, ((q ^ 2 : Kˣ) : K) ^ k) ^ h * ((type l l').map fun k => power (q ^ 2) k x).prod =
      ∑ γ ∈ stairs d m n, TwoHecke.chi q m n γ (TwoHecke.std _ _ m n h l l') * ratSchur γ x := by
  have h1 := trace_act_eq hgen x (TwoHecke.std (q ^ 2) d m n h l l')
  rw [trace_act_std q x hm hn] at h1
  exact mul_left_cancel₀ (pow_ne_zero n (Units.ne_zero _)) h1

/-! ## Laurent polynomials -/

omit [NeZero d] in
/-- A Laurent polynomial over an infinite field that vanishes at all points with nonzero coordinates is `0`. -/
theorem laurent_eq_zero (F : LaurentOver K d)
    (hF : ∀ (f : LaurentOver K d →+* K), (∀ c, f (algebraMap K _ c) = c) → f F = 0) : F = 0 := by
  obtain ⟨⟨P, s⟩, hP⟩ := IsLocalization.surj (Submonoid.powers (∏ i : Fin d, (MvPolynomial.X i : MvPolynomial (Fin d) K))) F
  have h1 : P * ∏ i : Fin d, MvPolynomial.X i = 0 := by
    haveI : Infinite K := Infinite.of_injective ((↑) : ℕ → K) Nat.cast_injective
    refine MvPolynomial.funext fun x => ?_
    rw [map_mul, map_prod, map_zero]
    simp only [MvPolynomial.eval_X]
    by_cases hx : ∏ i, x i = 0
    · rw [hx, mul_zero]
    · have hu : IsUnit (MvPolynomial.eval x (∏ i : Fin d, MvPolynomial.X i)) := by
        rw [map_prod]; simpa only [MvPolynomial.eval_X] using IsUnit.mk0 _ hx
      let f : LaurentOver K d →+* K := IsLocalization.Away.lift (∏ i : Fin d, (MvPolynomial.X i : MvPolynomial (Fin d) K)) hu
      have hf : ∀ P, f (algebraMap _ _ P) = MvPolynomial.eval x P := fun P => IsLocalization.Away.lift_eq _ hu P
      have h2 := hF f fun c => by
        rw [IsScalarTower.algebraMap_apply K (MvPolynomial (Fin d) K) (LaurentOver K d), hf]
        exact MvPolynomial.eval_C c
      have h3 := congrArg f hP
      rw [map_mul, h2, zero_mul, hf] at h3
      rw [← h3, zero_mul]
  have h2 : P = 0 := (mul_eq_zero.1 h1).resolve_right (prod_ne_zero_iff.2 fun i _ => MvPolynomial.X_ne_zero i)
  rw [h2, map_zero] at hP
  exact (IsLocalization.map_units (LaurentOver K d) s).mul_left_eq_zero.1 hP

omit [NeZero d] in
theorem map_power {S : Type*} [CommRing S] (f : R →+* S) (t : Rˣ) (k : ℤ) (x : Fin d → Rˣ) :
    power (Units.map f.toMonoidHom t) k (fun i => Units.map f.toMonoidHom (x i)) = f (power t k x) := by
  unfold power
  split_ifs
  · rw [← BrokenRimHook.map_ramPoly, map_one]; rfl
  · rw [← BrokenRimHook.map_ramPoly, map_one, ← map_inv]
    simp only [← map_inv]; rfl
  · rw [map_one]

/-- **The Frobenius formula as an identity of Laurent polynomials.** -/
theorem frobenius_laurent (hgen : NotRootOfUnity (q : K)) {h : ℕ} {l l' : List ℕ} (hm : size l + h = m)
    (hn : size l' + h = n) :
    algebraMap K (LaurentOver K d) ((∑ k ∈ range d, ((q ^ 2 : Kˣ) : K) ^ k) ^ h) *
        ((type l l').map fun k => power (Units.map (algebraMap K (LaurentOver K d)).toMonoidHom (q ^ 2)) k (varOver K d)).prod =
      ∑ γ ∈ stairs d m n, algebraMap K (LaurentOver K d) (TwoHecke.chi q m n γ (TwoHecke.std _ _ m n h l l')) *
        ratSchur γ (varOver K d) := by
  rw [← sub_eq_zero]
  refine laurent_eq_zero _ fun f hf => ?_
  have hu : Units.map f.toMonoidHom (Units.map (algebraMap K (LaurentOver K d)).toMonoidHom (q ^ 2)) = q ^ 2 :=
    Units.ext (hf _)
  rw [map_sub, map_mul, hf, map_sum, map_list_prod, List.map_map]
  simp only [map_mul, hf, ← map_ratSchur]
  rw [← frobenius hgen _ hm hn, sub_eq_zero]
  congr 2
  exact List.map_congr_left fun k _ => by rw [Function.comp_apply, ← map_power, hu]

/-- **The Murnaghan–Nakayama rule for the two-sided Hecke algebra** (Halverson 1995, Theorem 3.5, with (1.4)): the value of
`χ_γ` at `T_ζ` is `[r]^h` times the sum of the weights of the broken rim hook tableaux of shape `γ` and type `ζ`. -/
theorem chi_std_eq_tableaux (hgen : NotRootOfUnity (q : K)) {h : ℕ} {l l' : List ℕ} (hm : size l + h = m)
    (hn : size l' + h = n) {γ : Fin d → ℤ} (hγ : γ ∈ stairs d m n) :
    TwoHecke.chi q m n γ (TwoHecke.std _ _ m n h l l') =
      (∑ k ∈ range d, ((q ^ 2 : Kˣ) : K) ^ k) ^ h * ∑ Γ ∈ tableaux (type l l') γ, tabWt (q ^ 2) (type l l') γ Γ := by
  have h0 : (∑ k ∈ range d, ((q ^ 2 : Kˣ) : K) ^ k) ^ h ≠ 0 :=
    pow_ne_zero h (by rw [Units.val_pow_eq_pow_val]; exact sum_pow_ne_zero hgen (NeZero.ne d))
  have h1 := eq_sum_tableaux (q ^ 2) (type l l') (stairs d m n) (fun γ hγ => (mem_stairs.1 hγ).1)
    (fun γ => ((∑ k ∈ range d, ((q ^ 2 : Kˣ) : K) ^ k) ^ h)⁻¹ * TwoHecke.chi q m n γ (TwoHecke.std _ _ m n h l l')) (by
      simp only [map_mul, mul_assoc]
      rw [← mul_sum, ← frobenius_laurent hgen hm hn, ← mul_assoc, ← map_mul, inv_mul_cancel₀ h0, map_one, one_mul]) γ hγ
  rw [← h1, ← mul_assoc, mul_inv_cancel₀ h0, one_mul]

end Field

end QOU.SchurWeyl.MixedTensor
