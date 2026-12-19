import HeckeTemperleyLieb.TLCableBraiding
import HeckeTemperleyLieb.TLSpinChainMarkovTrace

/-!
# Conjugate weight sectors on every number of strands: `S_w = q^{2w} S_{−w}`

**Tier: standard.** Bean `qou-3aii` (strong CP). `ConjugateSectorMass.lean` proves the
identity on three strands; this file proves it for every strand count, and for every
element of the Temperley–Lieb algebra, not only braid words.

## Statement

The spin chain `ρ = spinRepQ` represents `TL_{n+1}(δ)`, `δ = q + q⁻¹`, on `(K²)^{⊗(n+1)}`
(`HeckeTemperleyLieb/TLSpinChainMarkovTrace.lean`). A crossing is `Ř_i = q − ρ(e_i)`: on
sites `i, i+1` it is `q` on `00`, `11` and `[[0,1],[1,q−q⁻¹]]` on `01`, `10`, the same `Ř` as
the three-strand file, and its inverse `q⁻¹ − ρ(e_i)` is also in the image. So every braid
word acts as some `ρ(x)`. The **sector mass** with `k` sites in state `1` is
`S_k(F) = Σ_{cnt τ = k} wt(τ) F_{ττ}`, with `wt(τ) = ∏ g(τ_t)`, `g(0) = q`, `g(1) = q⁻¹`
(the pivotal weight `K^{⊗(n+1)}`).

* `secTr_flip`: for every `x` and `k ≤ n + 1`, with `q = A²`,
  `S_k(ρ x) = q^{−2(n+1)} q^{4(n+1−k)} S_{n+1−k}(ρ x)`. In the weight `w = #0 − #1` this is
  `S_w = q^{2w} S_{−w}`.
* `secTr_product_nonneg`, `det_sector_nonneg`: over an ordered field the factor is a square,
  so `S_k · S_{n+1−k} ≥ 0`, and the conjugate-sector mass matrices of any family of
  generation words have `det · det ≥ 0`.

## Proof

* `Jop_Eq_Jop`: `J` (flip every site, reverse the order) sends `e_i` to `e_{rev i}`.
* `D_e_Di`: the half twist `Δ` of `TLCableBraiding` (`D_mul_E`) also sends `e_i` to
  `e_{rev i}`, so `Jop_rep`: `J ρ(x) J = ρ(Δ) ρ(x) ρ(Δ)⁻¹` for every `x`.
* `Pop_comm_rep`: each sector weight `P_k W` commutes with `ρ(x)`. Every `e_i` keeps the
  number of `1` sites and the weight.
* `secTr_Jop_eq`: `J` maps sector `k` to `n + 1 − k`, and site by site
  `g(1 − s) = g(s) q⁻² (q⁴)^s`.
* Trace cyclicity removes `ρ(Δ)`.

## Scope

Over a field with `q = A²`, which `TLCableBraiding` needs for its crossing `A − A⁻¹e`. The
three-strand file is ring-first, with no square root. No value of `q₀` and no measured input
enters. Reading a flavour's mass as its conjugate-sector mass is `def:sector-labelled-mass`.
-/

namespace QOU.StandardModel.ConjugateSectorMassAllN

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebSpinChainTwo QOU.HeckeTemperleyLieb.TLSpinChainMarkov
open QOU.HeckeTemperleyLieb

variable {K : Type*} [Field K] {n : ℕ}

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
      simp [this, (castSucc_ne_succ _).symm]
      intro h; exact absurd h (castSucc_ne_succ _)
    · have e1 : Fin.rev t ≠ i.succ := fun h => h2 (by
        have := congrArg Fin.rev h; rwa [Fin.rev_rev, Fin.rev_succ] at this)
      have e2 : Fin.rev t ≠ i.castSucc := fun h => h1 (by
        have := congrArg Fin.rev h; rwa [Fin.rev_rev, Fin.rev_castSucc] at this)
      simp [e1, e2, h1, h2, one_sub_one_sub]

/-- The operator `(Jv)(τ) = v(jflip τ)`. -/
def Jop : Module.End K (Spin n → K) where
  toFun v τ := v (jflip τ)
  map_add' v w := rfl
  map_smul' c v := rfl

theorem Jop_apply (v : Spin n → K) (τ : Spin n) : Jop v τ = v (jflip τ) := rfl

theorem Jop_mul_Jop : (Jop : Module.End K (Spin n → K)) * Jop = 1 := by
  apply LinearMap.ext; intro v; funext τ; simp [Module.End.mul_apply, Jop_apply]

theorem aq_flip (q : K) (a b : Fin 2) : aq q (1 - b) (1 - a) = aq q a b := by
  fin_cases a <;> fin_cases b <;> simp [aq] <;> decide

/-- **`J e_i J = e_{rev i}`** in the spin chain. -/
theorem Jop_Eq_Jop (q : K) (i : Fin n) : Jop * TLSpinChainMarkov.Eq q i * Jop = TLSpinChainMarkov.Eq q (Fin.rev i) := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, Jop_apply, TLSpinChainMarkov.Eq_apply]
  have h0 := jflip_put τ i 0 1
  have h1 := jflip_put τ i 1 0
  simp only [sub_zero, show (1 : Fin 2) - 1 = 0 from rfl] at h0 h1
  rw [h0, h1]
  congr 1
  simp only [jflip, Fin.rev_castSucc, Fin.rev_succ]
  exact aq_flip q _ _

/-! ## Weight sectors -/

/-- The number of `1` (down) sites. -/
def cnt (τ : Spin n) : ℕ := ∑ t, ((τ t : Fin 2) : ℕ)

theorem cnt_update (τ : Spin n) (t : Fin (n + 1)) (x : Fin 2) :
    cnt (Function.update τ t x) + (τ t : ℕ) = cnt τ + (x : ℕ) := by
  unfold cnt
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ t), ← Finset.add_sum_erase _ _ (Finset.mem_univ t)]
  have : ∀ s ∈ Finset.univ.erase t, ((Function.update τ t x s : Fin 2) : ℕ) = (τ s : ℕ) := by
    intro s hs; rw [Function.update_of_ne (Finset.ne_of_mem_erase hs)]
  rw [Finset.sum_congr rfl this]; simp; ring

theorem cnt_put (τ : Spin n) (i : Fin n) (a b : Fin 2) :
    cnt (put τ i a b) + ((τ i.castSucc : ℕ) + (τ i.succ : ℕ)) = cnt τ + ((a : ℕ) + (b : ℕ)) := by
  have h1 := cnt_update (Function.update τ i.castSucc a) i.succ b
  have h2 := cnt_update τ i.castSucc a
  rw [Function.update_of_ne (castSucc_ne_succ i).symm] at h1
  unfold put; omega

theorem val_add_of_aq (q : K) {a b : Fin 2} (h : aq q a b ≠ 0) : (a : ℕ) + (b : ℕ) = 1 := by
  fin_cases a <;> fin_cases b <;> simp [aq] at h ⊢

theorem cnt_put_eq (q : K) (τ : Spin n) (i : Fin n) (h : aq q (τ i.castSucc) (τ i.succ) ≠ 0)
    (a b : Fin 2) (hab : (a : ℕ) + (b : ℕ) = 1) : cnt (put τ i a b) = cnt τ := by
  have := cnt_put τ i a b; rw [val_add_of_aq q h, hab] at this; omega

variable (q : K) in
/-- Sector weight: `wt(τ)` on the sector with `k` down sites, `0` elsewhere. -/
def sw (k : ℕ) (τ : Spin n) : K := if cnt τ = k then wt q τ else 0

variable (q : K) in
/-- The sector-weight operator `P_k W`. -/
def Pop (k : ℕ) : Module.End K (Spin n → K) where
  toFun v τ := sw q k τ * v τ
  map_add' v w := by funext τ; simp only [Pi.add_apply]; ring
  map_smul' c v := by funext τ; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

variable (q : K) in
/-- **Sector mass** `S_k(F) = Σ_{cnt τ = k} wt(τ) F_{ττ}`. -/
def secTr (k : ℕ) (F : Module.End K (Spin n → K)) : K := ∑ τ, sw q k τ * F (Pi.single τ 1) τ

theorem secTr_eq_trace (q : K) (k : ℕ) (F : Module.End K (Spin n → K)) :
    secTr q k F = LinearMap.trace K _ (Pop q k * F) := by
  rw [trace_eq_sum]; rfl

section Hq
variable {q : K} (hq : q ≠ 0)
include hq

theorem Pop_comm_Eq (k : ℕ) (i : Fin n) :
    Pop q k * TLSpinChainMarkov.Eq q i = TLSpinChainMarkov.Eq q i * Pop q k := by
  apply LinearMap.ext; intro v; funext τ
  simp only [Module.End.mul_apply, TLSpinChainMarkov.Eq_apply, Pop, LinearMap.coe_mk,
    AddHom.coe_mk]
  by_cases h : aq q (τ i.castSucc) (τ i.succ) = 0
  · rw [h]; ring
  · have c1 := cnt_put_eq q τ i h 0 1 rfl
    have c2 := cnt_put_eq q τ i h 1 0 rfl
    have w1 := wt_put_eq hq τ i h 0 1 (g_zero_mul_g_one hq)
    have w2 := wt_put_eq hq τ i h 1 0 (g_one_mul_g_zero hq)
    simp only [sw, c1, c2, w1, w2]; ring

theorem Pop_comm_rep {δ : K} (hδ : δ = q + q⁻¹) (k : ℕ) (x : TLFin K δ n) :
    Commute (Pop q k) (spinRepQ q hq hδ n x) := by
  have hmem : spinRepQ q hq hδ n x ∈ Subalgebra.centralizer K {Pop q k} := by
    have hx : x ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := mem_adjoin_e x
    have : (Algebra.adjoin K (Set.range (e K δ adjFin))).map (spinRepQ q hq hδ n) ≤
        Subalgebra.centralizer K {Pop q k} := by
      rw [AlgHom.map_adjoin, Algebra.adjoin_le_iff]
      rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
      rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff]
      intro w hw
      rw [Set.mem_singleton_iff] at hw
      subst hw
      rw [spinRepQ_e]
      exact Pop_comm_Eq hq k i
    exact this ⟨x, hx, rfl⟩
  rw [Subalgebra.mem_centralizer_iff] at hmem
  exact hmem _ (Set.mem_singleton _)

end Hq

/-- Conjugating by an invertible operator that commutes with `P_k W` keeps `S_k`. -/
theorem secTr_conj (q : K) (k : ℕ) (G Gi F : Module.End K (Spin n → K))
    (hG : Commute (Pop q k) G) (hGi : Gi * G = 1) : secTr q k (G * F * Gi) = secTr q k F := by
  rw [secTr_eq_trace, secTr_eq_trace, ← mul_assoc, ← mul_assoc, hG.eq,
    show G * Pop q k * F * Gi = G * (Pop q k * F * Gi) by simp only [mul_assoc],
    LinearMap.trace_mul_comm, mul_assoc, mul_assoc, hGi, mul_one]

/-! ## The flip on sectors -/

theorem cnt_jflip_add (σ : Spin n) : cnt (jflip σ) + cnt σ = n + 1 := by
  unfold cnt jflip
  rw [show (∑ t, ((1 - σ (Fin.rev t) : Fin 2) : ℕ)) = ∑ t, ((1 - σ t : Fin 2) : ℕ) from
    Equiv.sum_comp Fin.revPerm (fun t => ((1 - σ t : Fin 2) : ℕ)),
    ← Finset.sum_add_distrib]
  have : ∀ t, ((1 - σ t : Fin 2) : ℕ) + ((σ t : Fin 2) : ℕ) = 1 := by
    intro t; generalize σ t = x; fin_cases x <;> rfl
  simp [this]

/-- Per-site ratio `g(1 − s) = g(s) · q⁻² · (q⁴)^s`. -/
theorem g_flip {q : K} (hq : q ≠ 0) (x : Fin 2) :
    g q (1 - x) = g q x * ((q⁻¹) ^ 2 * (q ^ 4) ^ (x : ℕ)) := by
  have h : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  fin_cases x
  · show g q 1 = g q 0 * ((q⁻¹) ^ 2 * (q ^ 4) ^ 0)
    simp only [g, show (1 : Fin 2) ≠ 0 by decide, if_false, if_true, pow_zero, mul_one]
    linear_combination (-q⁻¹) * h
  · show g q 0 = g q 1 * ((q⁻¹) ^ 2 * (q ^ 4) ^ 1)
    simp only [g, show (1 : Fin 2) ≠ 0 by decide, if_false, if_true, pow_one]
    linear_combination (-q * ((q * q⁻¹) ^ 2 + q * q⁻¹ + 1)) * h

theorem wt_jflip {q : K} (hq : q ≠ 0) (σ : Spin n) :
    wt q (jflip σ) = wt q σ * ((q⁻¹) ^ 2) ^ (n + 1) * (q ^ 4) ^ cnt σ := by
  unfold wt jflip cnt
  rw [show (∏ t, g q (1 - σ (Fin.rev t))) = ∏ t, g q (1 - σ t) from
    Equiv.prod_comp Fin.revPerm (fun t => g q (1 - σ t))]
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

theorem secTr_Jop (q : K) (k : ℕ) (F : Module.End K (Spin n → K)) :
    secTr q k (Jop * F * Jop) = ∑ σ, sw q k (jflip σ) * F (Pi.single σ 1) σ := by
  unfold secTr
  simp only [Module.End.mul_apply, Jop_single, Jop_apply]
  rw [← Equiv.sum_comp jEquiv (fun σ => sw q k (jflip σ) * F (Pi.single σ 1) σ)]
  simp [jEquiv]

/-- **Flip of a sector weight.** -/
theorem sw_jflip {q : K} (hq : q ≠ 0) {k : ℕ} (hk : k ≤ n + 1) (σ : Spin n) :
    sw q k (jflip σ) = ((q⁻¹) ^ 2) ^ (n + 1) * (q ^ 4) ^ (n + 1 - k) * sw q (n + 1 - k) σ := by
  have hc := cnt_jflip_add σ
  unfold sw
  by_cases h : cnt σ = n + 1 - k
  · rw [if_pos (by omega), if_pos h, wt_jflip hq, h]; ring
  · rw [if_neg (by omega), if_neg h, mul_zero]

theorem secTr_Jop_eq {q : K} (hq : q ≠ 0) {k : ℕ} (hk : k ≤ n + 1) (F : Module.End K (Spin n → K)) :
    secTr q k (Jop * F * Jop) =
      ((q⁻¹) ^ 2) ^ (n + 1) * (q ^ 4) ^ (n + 1 - k) * secTr q (n + 1 - k) F := by
  rw [secTr_Jop]; unfold secTr
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun σ _ => by rw [sw_jflip hq hk]; ring

/-! ## The half twist undoes the flip -/

section HalfTwist
open QOU.HeckeTemperleyLieb.TLCableBraiding

variable {δ A : K} (hA : A ≠ 0) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)
include hA hδ

theorem hq_of : A ^ 2 ≠ 0 := pow_ne_zero 2 hA

theorem hδ_of : δ = A ^ 2 + (A ^ 2)⁻¹ := by
  rw [hδ, Ring.inverse_eq_inv', inv_pow]

/-- The spin-chain representation at `q = A²`. -/
noncomputable abbrev rep : TLFin K δ n →ₐ[K] Module.End K (Spin n → K) :=
  spinRepQ (A ^ 2) (hq_of hA hδ) (hδ_of hA hδ) n

theorem rep_Di_D : rep hA hδ (Di δ A n 0 n) * rep hA hδ (D δ A n 0 n) = 1 := by
  rw [← map_mul, Di_mul_D (IsUnit.mk0 A hA) hδ, map_one]

theorem rep_D_Di : rep hA hδ (D δ A n 0 n) * rep hA hδ (Di δ A n 0 n) = 1 := by
  rw [← map_mul, D_mul_Di (IsUnit.mk0 A hA) hδ, map_one]

/-- On a generator: `Δ e_i Δ⁻¹ = e_{rev i}`. -/
theorem D_e_Di (i : Fin n) :
    D δ A n 0 n * e K δ adjFin i * Di δ A n 0 n = e K δ adjFin (Fin.rev i) := by
  have h := D_mul_E (N := n) (IsUnit.mk0 A hA) hδ n 0 (i := i.val) i.isLt (by omega)
  rw [zero_add, E_of_lt i.isLt] at h
  have hr : (0 + n - 1 - i.val) < n := by omega
  rw [E_of_lt hr] at h
  have hrev : (⟨0 + n - 1 - i.val, hr⟩ : Fin n) = Fin.rev i := by
    ext; simp [Fin.val_rev]; omega
  rw [hrev] at h
  rw [h, mul_assoc, D_mul_Di (IsUnit.mk0 A hA) hδ, mul_one]

/-- **`J ρ(x) J = ρ(Δ) ρ(x) ρ(Δ)⁻¹`** for every Temperley–Lieb element `x`. -/
theorem Jop_rep (x : TLFin K δ n) :
    Jop * rep hA hδ x * Jop = rep hA hδ (D δ A n 0 n) * rep hA hδ x * rep hA hδ (Di δ A n 0 n) := by
  have hx : x ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := mem_adjoin_e x
  induction hx using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [spinRepQ_e, Jop_Eq_Jop, ← spinRepQ_e (q := A ^ 2) (hq_of hA hδ) (hδ_of hA hδ) (Fin.rev i),
      ← D_e_Di hA hδ i, map_mul, map_mul]
    simp only [rep, spinRepQ_e]
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, mul_smul_comm, smul_mul_assoc,
      mul_smul_comm, smul_mul_assoc, mul_one, mul_one, Jop_mul_Jop, rep_D_Di]
  | add y z _ _ hy hz =>
    rw [map_add, mul_add, add_mul, hy, hz, mul_add, add_mul]
  | mul y z _ _ hy hz =>
    have e1 : Jop * rep hA hδ (y * z) * Jop =
        (Jop * rep hA hδ y * Jop) * (Jop * rep hA hδ z * Jop) := by
      rw [map_mul]; simp only [mul_assoc]; rw [← mul_assoc Jop Jop, Jop_mul_Jop, one_mul]
    rw [e1, hy, hz, map_mul]; simp only [mul_assoc]
    rw [← mul_assoc (rep hA hδ (Di δ A n 0 n)) (rep hA hδ (D δ A n 0 n)), rep_Di_D, one_mul]

/-- **Conjugate sectors, every strand count.** For every element `x` of `TL_{n+1}(δ)` (in
    particular every braid word, each crossing being `q − e_i`), with `q = A²`:
    `S_k(ρ x) = q^{−2(n+1)} q^{4(n+1−k)} S_{n+1−k}(ρ x)`, i.e. `S_w = q^{2w} S_{−w}` in the
    weight `w = #(0) − #(1)`. -/
theorem secTr_flip (x : TLFin K δ n) {k : ℕ} (hk : k ≤ n + 1) :
    secTr (A ^ 2) k (rep hA hδ x) =
      (((A ^ 2)⁻¹) ^ 2) ^ (n + 1) * ((A ^ 2) ^ 4) ^ (n + 1 - k) *
        secTr (A ^ 2) (n + 1 - k) (rep hA hδ x) := by
  have hJ : rep hA hδ x = Jop * (Jop * rep hA hδ x * Jop) * Jop := by
    simp only [← mul_assoc, Jop_mul_Jop, one_mul]; rw [mul_assoc, Jop_mul_Jop, mul_one]
  conv_lhs => rw [hJ]
  rw [secTr_Jop_eq (hq_of hA hδ) hk, Jop_rep hA hδ,
    secTr_conj _ _ _ _ _ (Pop_comm_rep (hq_of hA hδ) (hδ_of hA hδ) _ _) (rep_Di_D hA hδ)]

end HalfTwist

section Ordered
open QOU.HeckeTemperleyLieb.TLCableBraiding
variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
variable {δ A : F} (hA : A ≠ 0) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)
include hA hδ

/-- **The conjugate-sector product is a square.** -/
theorem secTr_product_nonneg (x : TLFin F δ n) {k : ℕ} (hk : k ≤ n + 1) :
    0 ≤ secTr (A ^ 2) k (rep hA hδ x) * secTr (A ^ 2) (n + 1 - k) (rep hA hδ x) := by
  rw [secTr_flip hA hδ x hk]
  have : (((A ^ 2)⁻¹) ^ 2) ^ (n + 1) * ((A ^ 2) ^ 4) ^ (n + 1 - k) =
      (((A ^ 2)⁻¹) ^ (n + 1) * ((A ^ 2) ^ 2) ^ (n + 1 - k)) ^ 2 := by
    rw [mul_pow, ← pow_mul, ← pow_mul, ← pow_mul, ← pow_mul]; ring_nf
  rw [this, mul_assoc, ← sq]
  exact mul_nonneg (sq_nonneg _) (sq_nonneg _)

/-- **`det M_u · det M_d ≥ 0` for every strand count**, reading each generation's flavour
    masses as the conjugate sector masses of its word. -/
theorem det_sector_nonneg {m : ℕ} (x : Fin m → TLFin F δ n) {k : ℕ} (hk : k ≤ n + 1) :
    0 ≤ (∏ j, secTr (A ^ 2) k (rep hA hδ (x j))) *
      ∏ j, secTr (A ^ 2) (n + 1 - k) (rep hA hδ (x j)) := by
  rw [← Finset.prod_mul_distrib]
  exact Finset.prod_nonneg fun j _ => secTr_product_nonneg hA hδ (x j) hk

end Ordered

end QOU.StandardModel.ConjugateSectorMassAllN
