import HeckeTemperleyLieb.TLHeckeHalfTwist
import HeckeTemperleyLieb.TemperleyLiebSpinChainTwo
import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Conjugate weight sectors on every number of strands: `S_w = q^{2w} S_{−w}`

**Tier: standard.** Bean `qou-3aii` (strong CP). `ConjugateSectorMass.lean` proves the
identity on three strands; this file proves it for every strand count, and for every
element of the Temperley–Lieb algebra, not only braid words.

Everything is over a commutative ring `K`. The spin parameter is a pair `q, q'` with
`q q' = 1`, so no inverse and no field are used. The half twist is built from the Hecke
crossings `q − e_i` (`TLHeckeHalfTwist`), so no square root of `q` is needed either.

## Statement

The spin chain `ρ = spinRep` represents `TL_{n+1}(δ)`, `δ = q + q'`, on functions on
configurations `τ : Fin (n+1) → Fin 2`. Its generator `e_i` acts on sites `i, i+1` as the
rank-one operator `[[q, −1], [−1, q']]` on `|01⟩, |10⟩`, so a crossing `Ř_i = q − e_i` is
`[[0,1],[1,q−q']]` there, the `Ř` of the three-strand file, and every braid word acts as some
`ρ(x)`. The **sector mass** with `k` sites in state `1` is
`S_k(F) = Σ_{cnt τ = k} wt(τ) F_{ττ}`, with `wt(τ) = ∏ g(τ_t)`, `g(0) = q`, `g(1) = q'`
(the pivotal weight).

* `secTr_flip`: for every `x` and `k ≤ n + 1`, with `q` a unit,
  `S_k(ρ x) = q'^{2(n+1)} q^{4(n+1−k)} S_{n+1−k}(ρ x)`. In the weight `w = #0 − #1` this is
  `S_w = q^{2w} S_{−w}`.
* `secTr_product_sq`, `det_sector_sq`: over any commutative ring the factor is a square, so
  `S_k · S_{n+1−k}` is a square, and so is `∏ S_k · ∏ S_{n+1−k}` for any family of generation
  words. No order is used.
* `secTr_product_nonneg`, `det_sector_nonneg`: the order corollary. Over an ordered commutative
  ring both products are `≥ 0`, because squares are.

## Proof

* `Jop_Er_Jop`: `J` (flip every site, reverse the order) sends `e_i` to `e_{rev i}`.
* `D_e_Di`: the half twist `Δ` of `TLHeckeHalfTwist` (`D_mul_E`) also sends `e_i` to
  `e_{rev i}`, so `Jop_rep`: `J ρ(x) J = ρ(Δ) ρ(x) ρ(Δ)⁻¹` for every `x`.
* `Pop_comm_rep`: each sector weight `P_k W` commutes with `ρ(x)`, because every `e_i` keeps
  the number of `1` sites and the weight.
* `secTr_Jop_eq`: `J` maps sector `k` to `n + 1 − k`, and site by site
  `g(1 − s) = g(s) q'² (q⁴)^s`.
* `dtr_mul_comm`: the diagonal sum `Σ_τ F_{ττ}` is cyclic, proved by expanding in the
  standard basis (no matrices), which removes `ρ(Δ)`.

No value of `q₀` and no measured input enters. Reading a flavour's mass as its
conjugate-sector mass is `def:sector-labelled-mass`.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.StandardModel.ConjugateSectorMassAllN

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebSpinChainTwo

variable {K : Type*} [CommRing K] {n : ℕ}

/-! ## The spin chain over a commutative ring -/

/-- The `q`-singlet coefficient: `a(0,1) = 1`, `a(1,0) = −q'`, `a(x,x) = 0`. -/
def aq (qi : K) (x y : Fin 2) : K :=
  if x = 0 ∧ y = 1 then 1 else if x = 1 ∧ y = 0 then -qi else 0

/-- The generator `e_i` of the spin chain. -/
def Er (q qi : K) (i : Fin n) : Module.End K (Spin n → K) where
  toFun v τ := aq qi (τ i.castSucc) (τ i.succ) * (q * v (put τ i 0 1) - v (put τ i 1 0))
  map_add' v w := by funext τ; simp only [Pi.add_apply]; ring
  map_smul' c v := by funext τ; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem Er_apply (q qi : K) (i : Fin n) (v : Spin n → K) (τ : Spin n) :
    Er q qi i v τ = aq qi (τ i.castSucc) (τ i.succ) * (q * v (put τ i 0 1) - v (put τ i 1 0)) :=
  rfl

theorem Er_sq (q qi : K) (i : Fin n) :
    Er q qi i * Er q qi i = algebraMap K (Module.End K (Spin n → K)) (q + qi) * Er q qi i := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Er_apply, put_castSucc, put_succ, put_put,
    Module.algebraMap_end_apply, Pi.smul_apply, smul_eq_mul]
  simp only [aq]
  norm_num
  ring_nf

theorem Er_adj_up {q qi : K} (hq : q * qi = 1) {i j : Fin n} (hij : i.val + 1 = j.val) :
    Er q qi i * Er q qi j * Er q qi i = Er q qi i := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Er_apply]
  rw [put_i_eq hij τ 0 1, put_i_eq hij τ 1 0]
  simp only [put_i_put3 hij, put_j_put3 hij, put3_a (neq_ab hij) (neq_ac hij),
    put3_b (neq_bc hij), put3_c, ← succ_eq hij]
  generalize τ j.succ = z
  fin_cases z <;> simp only [aq] <;> norm_num
  all_goals (try split_ifs)
  all_goals (try ring_nf)
  all_goals (try grind)

theorem Er_adj_down {q qi : K} (hq : q * qi = 1) {i j : Fin n} (hij : i.val + 1 = j.val) :
    Er q qi j * Er q qi i * Er q qi j = Er q qi j := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Er_apply]
  rw [put_j_eq hij τ 0 1, put_j_eq hij τ 1 0]
  simp only [put_i_put3 hij, put_j_put3 hij, put3_a (neq_ab hij) (neq_ac hij),
    put3_b (neq_bc hij), put3_c, ← succ_eq hij]
  generalize τ i.castSucc = z
  fin_cases z <;> simp only [aq] <;> norm_num
  all_goals (try split_ifs)
  all_goals (try ring_nf)
  all_goals (try grind)

theorem Er_comm (q qi : K) {i j : Fin n} (hfar : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    Er q qi i * Er q qi j = Er q qi j * Er q qi i := by
  have hfar' : j.val + 2 ≤ i.val ∨ i.val + 2 ≤ j.val := hfar.symm
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Er_apply, put_jc hfar, put_js hfar, put_jc hfar',
    put_js hfar', put_comm hfar]
  ring

/-- **The spin-chain representation** of `TL_{n+1}(δ)`, `δ = q + q'`, `q q' = 1`. -/
noncomputable def spinRep {q qi : K} (hq : q * qi = 1) {δ : K} (hδ : δ = q + qi) (n : ℕ) :
    TLFin K δ n →ₐ[K] Module.End K (Spin n → K) :=
  lift K δ adjFin (fun i => Er q qi i) (fun i => by rw [hδ]; exact Er_sq q qi i)
    (fun i j h => by
      rcases adj_cases h with h | h
      · exact Er_adj_up hq h
      · exact Er_adj_down hq h)
    (fun i j h => by
      by_cases hij : i = j
      · subst hij; rfl
      · apply Er_comm
        have h1 : i.val ≠ j.val := fun h' => hij (Fin.ext h')
        have h2 : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := h
        omega)

@[simp] theorem spinRep_e {q qi : K} (hq : q * qi = 1) {δ : K} (hδ : δ = q + qi) (i : Fin n) :
    spinRep hq hδ n (e K δ adjFin i) = Er q qi i :=
  lift_e K δ adjFin _ _ _ _ i

/-! ## The pivotal weight -/

/-- Site weight `g(0) = q`, `g(1) = q'`. -/
def g (q qi : K) (x : Fin 2) : K := if x = 0 then q else qi

/-- Configuration weight `wt(τ) = ∏ₜ g(τₜ)`. -/
def wt (q qi : K) (τ : Spin n) : K := ∏ t, g q qi (τ t)

theorem wt_update (q qi : K) (τ : Spin n) (t : Fin (n + 1)) (x : Fin 2) :
    wt q qi (Function.update τ t x) * g q qi (τ t) = wt q qi τ * g q qi x := by
  unfold wt
  have hf : (fun s => g q qi (Function.update τ t x s)) =
      Function.update (fun s => g q qi (τ s)) t (g q qi x) := by
    funext s; by_cases h : s = t
    · subst h; simp
    · simp [Function.update_of_ne h]
  rw [hf, Finset.prod_update_of_mem (Finset.mem_univ t), Finset.sdiff_singleton_eq_erase,
    ← Finset.mul_prod_erase Finset.univ (fun s => g q qi (τ s)) (Finset.mem_univ t)]
  ring

theorem wt_put (q qi : K) (τ : Spin n) (i : Fin n) (x y : Fin 2) :
    wt q qi (put τ i x y) * (g q qi (τ i.castSucc) * g q qi (τ i.succ)) =
      wt q qi τ * (g q qi x * g q qi y) := by
  have h1 := wt_update q qi (Function.update τ i.castSucc x) i.succ y
  have h2 := wt_update q qi τ i.castSucc x
  rw [Function.update_of_ne (castSucc_ne_succ i).symm] at h1
  unfold put
  linear_combination g q qi (τ i.castSucc) * h1 + g q qi y * h2

section Unit
variable {q qi : K} (hq : q * qi = 1)
include hq

theorem g_mul_g_of_aq {a b : Fin 2} (h : aq qi a b ≠ 0) : g q qi a * g q qi b = 1 := by
  fin_cases a <;> fin_cases b <;> simp [aq, g] at h ⊢ <;> linear_combination hq

theorem g_zero_mul_g_one : g q qi 0 * g q qi 1 = 1 := by simp [g]; exact hq
theorem g_one_mul_g_zero : g q qi 1 * g q qi 0 = 1 := by simp [g]; linear_combination hq

theorem wt_put_eq (τ : Spin n) (i : Fin n) (h : aq qi (τ i.castSucc) (τ i.succ) ≠ 0)
    (x y : Fin 2) (hxy : g q qi x * g q qi y = 1) : wt q qi (put τ i x y) = wt q qi τ := by
  have := wt_put q qi τ i x y
  rw [g_mul_g_of_aq hq h, hxy, mul_one, mul_one] at this
  exact this

end Unit

/-! ## The diagonal sum and its cyclicity -/

/-- The diagonal sum `Σ_τ F_{ττ}`, with `F_{στ} = F(|τ⟩)(σ)`. -/
def dtr (F : Module.End K (Spin n → K)) : K := ∑ τ, F (Pi.single τ 1) τ

theorem apply_eq_sum (F : Module.End K (Spin n → K)) (v : Spin n → K) (τ : Spin n) :
    F v τ = ∑ σ, v σ * F (Pi.single σ 1) τ := by
  conv_lhs => rw [show v = ∑ σ, v σ • (Pi.single σ (1 : K) : Spin n → K) by
    funext ρ; simp [Finset.sum_apply, Pi.single_apply]]
  rw [map_sum, Finset.sum_apply]
  exact Finset.sum_congr rfl fun σ _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul]

theorem dtr_mul_comm (F G : Module.End K (Spin n → K)) : dtr (F * G) = dtr (G * F) := by
  unfold dtr
  simp only [Module.End.mul_apply]
  simp only [apply_eq_sum F (G _), apply_eq_sum G (F _)]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun τ _ => Finset.sum_congr rfl fun σ _ => by ring

/-! ## The flip `J` -/

/-- Flip every weight and reverse the site order. -/
def jflip (τ : Spin n) : Spin n := fun t => 1 - τ (Fin.rev t)

theorem one_sub_one_sub (x : Fin 2) : 1 - (1 - x) = x := by fin_cases x <;> rfl

@[simp] theorem jflip_jflip (τ : Spin n) : jflip (jflip τ) = τ := by
  funext t; simp [jflip, one_sub_one_sub]

/-- `jflip` as a permutation of configurations. -/
def jEquiv : Equiv.Perm (Spin n) := ⟨jflip, jflip, jflip_jflip, jflip_jflip⟩

theorem jflip_put (τ : Spin n) (i : Fin n) (a b : Fin 2) :
    jflip (put (jflip τ) i a b) = put τ (Fin.rev i) (1 - b) (1 - a) := by
  funext t
  simp only [jflip, put, Function.update_apply]
  by_cases h1 : t = (Fin.rev i).succ
  · subst h1
    have : Fin.rev (Fin.rev i).succ = i.castSucc := by
      rw [Fin.rev_succ, Fin.rev_rev]
    simp [this, (castSucc_ne_succ _)]
  · by_cases h2 : t = (Fin.rev i).castSucc
    · subst h2
      have : Fin.rev (Fin.rev i).castSucc = i.succ := by
        rw [Fin.rev_castSucc, Fin.rev_rev]
      simp [this]
      intro h; exact absurd h (castSucc_ne_succ _)
    · have e1 : Fin.rev t ≠ i.succ := fun h => h2 (by
        have := congrArg Fin.rev h; rwa [Fin.rev_rev, Fin.rev_succ] at this)
      have e2 : Fin.rev t ≠ i.castSucc := fun h => h1 (by
        have := congrArg Fin.rev h; rwa [Fin.rev_rev, Fin.rev_castSucc] at this)
      simp [e1, e2, h1, h2, one_sub_one_sub]

/-- The operator `(Jv)(τ) = v(jflip τ)`. -/
def Jop : Module.End K (Spin n → K) where
  toFun v τ := v (jflip τ)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem Jop_apply (v : Spin n → K) (τ : Spin n) : Jop v τ = v (jflip τ) := rfl

theorem Jop_mul_Jop : (Jop : Module.End K (Spin n → K)) * Jop = 1 := by
  apply LinearMap.ext; intro v; funext τ; simp [Module.End.mul_apply, Jop_apply]

theorem aq_flip (qi : K) (a b : Fin 2) : aq qi (1 - b) (1 - a) = aq qi a b := by
  fin_cases a <;> fin_cases b <;> simp [aq]

/-- **`J e_i J = e_{rev i}`** in the spin chain. -/
theorem Jop_Er_Jop (q qi : K) (i : Fin n) :
    Jop * Er q qi i * Jop = Er q qi (Fin.rev i) := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Jop_apply, Er_apply]
  have h0 := jflip_put τ i 0 1
  have h1 := jflip_put τ i 1 0
  simp only [sub_zero, show (1 : Fin 2) - 1 = 0 from rfl] at h0 h1
  rw [h0, h1]
  congr 1
  simp only [jflip, Fin.rev_castSucc, Fin.rev_succ]
  exact aq_flip qi _ _

/-! ## Weight sectors -/

/-- The number of `1` (down) sites. -/
def cnt (τ : Spin n) : ℕ := ∑ t, ((τ t : Fin 2) : ℕ)

theorem cnt_update (τ : Spin n) (t : Fin (n + 1)) (x : Fin 2) :
    cnt (Function.update τ t x) + (τ t : ℕ) = cnt τ + (x : ℕ) := by
  unfold cnt
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ t),
    ← Finset.add_sum_erase _ _ (Finset.mem_univ t)]
  have : ∀ s ∈ Finset.univ.erase t, ((Function.update τ t x s : Fin 2) : ℕ) = (τ s : ℕ) := by
    intro s hs; rw [Function.update_of_ne (Finset.ne_of_mem_erase hs)]
  rw [Finset.sum_congr rfl this]; simp; ring

theorem cnt_put (τ : Spin n) (i : Fin n) (a b : Fin 2) :
    cnt (put τ i a b) + ((τ i.castSucc : ℕ) + (τ i.succ : ℕ)) = cnt τ + ((a : ℕ) + (b : ℕ)) := by
  have h1 := cnt_update (Function.update τ i.castSucc a) i.succ b
  have h2 := cnt_update τ i.castSucc a
  rw [Function.update_of_ne (castSucc_ne_succ i).symm] at h1
  unfold put; omega

theorem val_add_of_aq (qi : K) {a b : Fin 2} (h : aq qi a b ≠ 0) : (a : ℕ) + (b : ℕ) = 1 := by
  fin_cases a <;> fin_cases b <;> simp [aq] at h ⊢

theorem cnt_put_eq (qi : K) (τ : Spin n) (i : Fin n) (h : aq qi (τ i.castSucc) (τ i.succ) ≠ 0)
    (a b : Fin 2) (hab : (a : ℕ) + (b : ℕ) = 1) : cnt (put τ i a b) = cnt τ := by
  have := cnt_put τ i a b; rw [val_add_of_aq qi h, hab] at this; omega

/-- Sector weight: `wt(τ)` on the sector with `k` down sites, `0` elsewhere. -/
def sw (q qi : K) (k : ℕ) (τ : Spin n) : K := if cnt τ = k then wt q qi τ else 0

/-- The sector-weight operator `P_k W`. -/
def Pop (q qi : K) (k : ℕ) : Module.End K (Spin n → K) where
  toFun v τ := sw q qi k τ * v τ
  map_add' v w := by funext τ; simp only [Pi.add_apply]; ring
  map_smul' c v := by funext τ; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- **Sector mass** `S_k(F) = Σ_{cnt τ = k} wt(τ) F_{ττ}`. -/
def secTr (q qi : K) (k : ℕ) (F : Module.End K (Spin n → K)) : K :=
  ∑ τ, sw q qi k τ * F (Pi.single τ 1) τ

theorem secTr_eq_dtr (q qi : K) (k : ℕ) (F : Module.End K (Spin n → K)) :
    secTr q qi k F = dtr (Pop q qi k * F) := rfl

section Comm
variable {q qi : K} (hq : q * qi = 1)
include hq

theorem Pop_comm_Er (k : ℕ) (i : Fin n) :
    Pop q qi k * Er q qi i = Er q qi i * Pop q qi k := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Er_apply, Pop, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases h : aq qi (τ i.castSucc) (τ i.succ) = 0
  · rw [h]; ring
  · have c1 := cnt_put_eq qi τ i h 0 1 rfl
    have c2 := cnt_put_eq qi τ i h 1 0 rfl
    have w1 := wt_put_eq hq τ i h 0 1 (g_zero_mul_g_one hq)
    have w2 := wt_put_eq hq τ i h 1 0 (g_one_mul_g_zero hq)
    simp only [sw, c1, c2, w1, w2]; ring

theorem Pop_comm_rep {δ : K} (hδ : δ = q + qi) (k : ℕ) (x : TLFin K δ n) :
    Commute (Pop q qi k) (spinRep hq hδ n x) := by
  have hmem : spinRep hq hδ n x ∈ Subalgebra.centralizer K {Pop q qi k} := by
    have hx : x ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := mem_adjoin_e x
    have : (Algebra.adjoin K (Set.range (e K δ adjFin))).map (spinRep hq hδ n) ≤
        Subalgebra.centralizer K {Pop q qi k} := by
      rw [AlgHom.map_adjoin, Algebra.adjoin_le_iff]
      rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
      rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff]
      intro w hw
      rw [Set.mem_singleton_iff] at hw
      subst hw
      rw [spinRep_e]
      exact Pop_comm_Er hq k i
    exact this ⟨x, hx, rfl⟩
  rw [Subalgebra.mem_centralizer_iff] at hmem
  exact hmem _ (Set.mem_singleton _)

end Comm

/-- Conjugating by an invertible operator that commutes with `P_k W` keeps `S_k`. -/
theorem secTr_conj (q qi : K) (k : ℕ) (G Gi F : Module.End K (Spin n → K))
    (hG : Commute (Pop q qi k) G) (hGi : Gi * G = 1) :
    secTr q qi k (G * F * Gi) = secTr q qi k F := by
  rw [secTr_eq_dtr, secTr_eq_dtr, ← mul_assoc, ← mul_assoc, hG.eq,
    show G * Pop q qi k * F * Gi = G * (Pop q qi k * F * Gi) by simp only [mul_assoc],
    dtr_mul_comm, mul_assoc, mul_assoc, hGi, mul_one]

/-! ## The flip on sectors -/

theorem cnt_jflip_add (σ : Spin n) : cnt (jflip σ) + cnt σ = n + 1 := by
  unfold cnt jflip
  rw [show (∑ t, ((1 - σ (Fin.rev t) : Fin 2) : ℕ)) = ∑ t, ((1 - σ t : Fin 2) : ℕ) from
    Equiv.sum_comp Fin.revPerm (fun t => ((1 - σ t : Fin 2) : ℕ)),
    ← Finset.sum_add_distrib]
  have : ∀ t, ((1 - σ t : Fin 2) : ℕ) + ((σ t : Fin 2) : ℕ) = 1 := by
    intro t; generalize σ t = x; fin_cases x <;> rfl
  simp [this]

/-- Per-site ratio `g(1 − s) = g(s) · q'² · (q⁴)^s`. -/
theorem g_flip {q qi : K} (hq : q * qi = 1) (x : Fin 2) :
    g q qi (1 - x) = g q qi x * (qi ^ 2 * (q ^ 4) ^ (x : ℕ)) := by
  fin_cases x
  · show g q qi 1 = g q qi 0 * (qi ^ 2 * (q ^ 4) ^ 0)
    simp only [g, show (1 : Fin 2) ≠ 0 by decide, if_false, if_true, pow_zero, mul_one]
    linear_combination (-qi) * hq
  · show g q qi 0 = g q qi 1 * (qi ^ 2 * (q ^ 4) ^ 1)
    simp only [g, show (1 : Fin 2) ≠ 0 by decide, if_false, if_true, pow_one]
    linear_combination (-q * ((q * qi) ^ 2 + q * qi + 1)) * hq

theorem wt_jflip {q qi : K} (hq : q * qi = 1) (σ : Spin n) :
    wt q qi (jflip σ) = wt q qi σ * (qi ^ 2) ^ (n + 1) * (q ^ 4) ^ cnt σ := by
  unfold wt jflip cnt
  rw [show (∏ t, g q qi (1 - σ (Fin.rev t))) = ∏ t, g q qi (1 - σ t) from
    Equiv.prod_comp Fin.revPerm (fun t => g q qi (1 - σ t))]
  simp only [g_flip hq, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ,
    Fintype.card_fin, Finset.prod_pow_eq_pow_sum]
  ring

theorem Jop_single (τ : Spin n) :
    (Jop : Module.End K (Spin n → K)) (Pi.single τ 1) = Pi.single (jflip τ) 1 := by
  funext σ
  rw [Jop_apply]
  by_cases h : σ = jflip τ
  · subst h; rw [jflip_jflip (n := n) τ]; simp
  · have h' : jflip σ ≠ τ := fun e => h (by rw [← e, jflip_jflip])
    simp [h, h']

theorem secTr_Jop (q qi : K) (k : ℕ) (F : Module.End K (Spin n → K)) :
    secTr q qi k (Jop * F * Jop) = ∑ σ, sw q qi k (jflip σ) * F (Pi.single σ 1) σ := by
  unfold secTr
  simp only [Module.End.mul_apply, Jop_single, Jop_apply]
  rw [← Equiv.sum_comp jEquiv (fun σ => sw q qi k (jflip σ) * F (Pi.single σ 1) σ)]
  simp [jEquiv]

/-- **Flip of a sector weight.** -/
theorem sw_jflip {q qi : K} (hq : q * qi = 1) {k : ℕ} (hk : k ≤ n + 1) (σ : Spin n) :
    sw q qi k (jflip σ) = (qi ^ 2) ^ (n + 1) * (q ^ 4) ^ (n + 1 - k) * sw q qi (n + 1 - k) σ := by
  have hc := cnt_jflip_add σ
  unfold sw
  by_cases h : cnt σ = n + 1 - k
  · rw [if_pos (by omega), if_pos h, wt_jflip hq, h]; ring
  · rw [if_neg (by omega), if_neg h, mul_zero]

theorem secTr_Jop_eq {q qi : K} (hq : q * qi = 1) {k : ℕ} (hk : k ≤ n + 1)
    (F : Module.End K (Spin n → K)) :
    secTr q qi k (Jop * F * Jop) =
      (qi ^ 2) ^ (n + 1) * (q ^ 4) ^ (n + 1 - k) * secTr q qi (n + 1 - k) F := by
  rw [secTr_Jop]; unfold secTr
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun σ _ => by rw [sw_jflip hq hk]; ring

/-! ## The half twist undoes the flip -/

section HalfTwist
open QOU.HeckeTemperleyLieb.TLHeckeHalfTwist

variable {δ q : K} (hq : IsUnit q) (hδ : δ = q + Ring.inverse q)
include hq hδ

set_option linter.unusedSectionVars false in
theorem hq_of : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq

/-- The spin-chain representation at `q`, `q' = q⁻¹`. -/
noncomputable abbrev rep : TLFin K δ n →ₐ[K] Module.End K (Spin n → K) :=
  spinRep (hq_of hq hδ) hδ n

theorem rep_Di_D : rep hq hδ (Di δ q n 0 n) * rep hq hδ (D δ q n 0 n) = 1 := by
  rw [← map_mul, Di_mul_D hq hδ, map_one]

theorem rep_D_Di : rep hq hδ (D δ q n 0 n) * rep hq hδ (Di δ q n 0 n) = 1 := by
  rw [← map_mul, D_mul_Di hq hδ, map_one]

/-- On a generator: `Δ e_i Δ⁻¹ = e_{rev i}`. -/
theorem D_e_Di (i : Fin n) :
    D δ q n 0 n * e K δ adjFin i * Di δ q n 0 n = e K δ adjFin (Fin.rev i) := by
  have h := D_mul_E (N := n) hq hδ n 0 (i := i.val) i.isLt (by omega)
  rw [zero_add, E_of_lt i.isLt] at h
  have hr : (0 + n - 1 - i.val) < n := by omega
  rw [E_of_lt hr] at h
  have hrev : (⟨0 + n - 1 - i.val, hr⟩ : Fin n) = Fin.rev i := by
    ext; simp [Fin.val_rev]; omega
  rw [hrev] at h
  rw [h, mul_assoc, D_mul_Di hq hδ, mul_one]

/-- **`J ρ(x) J = ρ(Δ) ρ(x) ρ(Δ)⁻¹`** for every Temperley–Lieb element `x`. -/
theorem Jop_rep (x : TLFin K δ n) :
    Jop * rep hq hδ x * Jop =
      rep hq hδ (D δ q n 0 n) * rep hq hδ x * rep hq hδ (Di δ q n 0 n) := by
  have hx : x ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := mem_adjoin_e x
  induction hx using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [spinRep_e, Jop_Er_Jop, ← spinRep_e (hq_of hq hδ) hδ (Fin.rev i),
      ← D_e_Di hq hδ i, map_mul, map_mul]
    simp only [rep, spinRep_e]
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, mul_smul_comm, smul_mul_assoc,
      mul_smul_comm, smul_mul_assoc, mul_one, mul_one, Jop_mul_Jop, rep_D_Di]
  | add y z _ _ hy hz =>
    rw [map_add, mul_add, add_mul, hy, hz, mul_add, add_mul]
  | mul y z _ _ hy hz =>
    have e1 : Jop * rep hq hδ (y * z) * Jop =
        (Jop * rep hq hδ y * Jop) * (Jop * rep hq hδ z * Jop) := by
      rw [map_mul]; simp only [mul_assoc]; rw [← mul_assoc Jop Jop, Jop_mul_Jop, one_mul]
    rw [e1, hy, hz, map_mul]; simp only [mul_assoc]
    rw [← mul_assoc (rep hq hδ (Di δ q n 0 n)) (rep hq hδ (D δ q n 0 n)), rep_Di_D, one_mul]

/-- **Conjugate sectors, every strand count.** For every element `x` of `TL_{n+1}(δ)` (in
    particular every braid word, each crossing being `q − e_i`), with `q` a unit and `q' = q⁻¹`:
    `S_k(ρ x) = q'^{2(n+1)} q^{4(n+1−k)} S_{n+1−k}(ρ x)`, i.e. `S_w = q^{2w} S_{−w}` in the
    weight `w = #(0) − #(1)`. -/
theorem secTr_flip (x : TLFin K δ n) {k : ℕ} (hk : k ≤ n + 1) :
    secTr q (Ring.inverse q) k (rep hq hδ x) =
      ((Ring.inverse q) ^ 2) ^ (n + 1) * (q ^ 4) ^ (n + 1 - k) *
        secTr q (Ring.inverse q) (n + 1 - k) (rep hq hδ x) := by
  have hJ : rep hq hδ x = Jop * (Jop * rep hq hδ x * Jop) * Jop := by
    simp only [← mul_assoc, Jop_mul_Jop, one_mul]; rw [mul_assoc, Jop_mul_Jop, mul_one]
  conv_lhs => rw [hJ]
  rw [secTr_Jop_eq (hq_of hq hδ) hk, Jop_rep hq hδ,
    secTr_conj _ _ _ _ _ _ (Pop_comm_rep (hq_of hq hδ) hδ _ _) (rep_Di_D hq hδ)]

/-- **The conjugate-sector product is a square, over any commutative ring.**
`S_k · S_{n+1−k} = (q⁻ⁿ⁻¹ q^{2(n+1−k)} S_{n+1−k})²`. No order is used. -/
theorem secTr_product_sq (x : TLFin K δ n) {k : ℕ} (hk : k ≤ n + 1) :
    secTr q (Ring.inverse q) k (rep hq hδ x) *
      secTr q (Ring.inverse q) (n + 1 - k) (rep hq hδ x) =
    ((Ring.inverse q) ^ (n + 1) * (q ^ 2) ^ (n + 1 - k) *
      secTr q (Ring.inverse q) (n + 1 - k) (rep hq hδ x)) ^ 2 := by
  rw [secTr_flip hq hδ x hk]
  have : ((Ring.inverse q) ^ 2) ^ (n + 1) * (q ^ 4) ^ (n + 1 - k) =
      ((Ring.inverse q) ^ (n + 1) * (q ^ 2) ^ (n + 1 - k)) ^ 2 := by
    rw [mul_pow, ← pow_mul, ← pow_mul, ← pow_mul, ← pow_mul]; ring_nf
  rw [this]; ring

/-- **The determinant-shaped product is a square, over any commutative ring.** -/
theorem det_sector_sq {m : ℕ} (x : Fin m → TLFin K δ n) {k : ℕ} (hk : k ≤ n + 1) :
    (∏ j, secTr q (Ring.inverse q) k (rep hq hδ (x j))) *
      ∏ j, secTr q (Ring.inverse q) (n + 1 - k) (rep hq hδ (x j)) =
    (∏ j, (Ring.inverse q) ^ (n + 1) * (q ^ 2) ^ (n + 1 - k) *
      secTr q (Ring.inverse q) (n + 1 - k) (rep hq hδ (x j))) ^ 2 := by
  rw [← Finset.prod_mul_distrib, ← Finset.prod_pow]
  exact Finset.prod_congr rfl fun j _ => secTr_product_sq hq hδ (x j) hk

end HalfTwist

section Ordered
open QOU.HeckeTemperleyLieb.TLHeckeHalfTwist
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
variable {δ q : F} (hq : IsUnit q) (hδ : δ = q + Ring.inverse q)
include hq hδ

/-- **Order corollary.** In an ordered ring the conjugate-sector product is `≥ 0`,
because it is a square (`secTr_product_sq`). -/
theorem secTr_product_nonneg (x : TLFin F δ n) {k : ℕ} (hk : k ≤ n + 1) :
    0 ≤ secTr q (Ring.inverse q) k (rep hq hδ x) *
      secTr q (Ring.inverse q) (n + 1 - k) (rep hq hδ x) := by
  rw [secTr_product_sq hq hδ x hk]; exact sq_nonneg _

/-- **Order corollary.** `det M_u · det M_d ≥ 0` in an ordered ring
(`det_sector_sq`). -/
theorem det_sector_nonneg {m : ℕ} (x : Fin m → TLFin F δ n) {k : ℕ} (hk : k ≤ n + 1) :
    0 ≤ (∏ j, secTr q (Ring.inverse q) k (rep hq hδ (x j))) *
      ∏ j, secTr q (Ring.inverse q) (n + 1 - k) (rep hq hδ (x j)) := by
  rw [det_sector_sq hq hδ x hk]; exact sq_nonneg _

end Ordered

end QOU.StandardModel.ConjugateSectorMassAllN
