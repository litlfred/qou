import CompactQuantumMetrics.FourDCalculus.LeftConnections
import CompactQuantumMetrics.FourDCalculus.LeviCivitaTheorems

set_option autoImplicit false

/-!
# Uniqueness among bicovariant left connections

A bicovariant left connection on the free module over `V` is a map of comodules `V → V ⊗ V`; no
right Leibniz rule and no braiding are asked for. For generic `q` the two Levi-Civita connections
stay unique in this larger class: the difference of two solutions is one of the maps `five`,
symmetric, and solves the linear part of the metric equation, which forces it to be zero.
-/

namespace QOU.FourDCalculus

open Finset

variable {R : Type*} [CommRing R] {q : Rˣ}

local notation "p" => ((q⁻¹ : Rˣ) : R)

variable {g : (V × V → R) →ₗ[R] R} {nab nab' : (V → R) →ₗ[R] (V × V → R)}

theorem TorsionFree.sub (h : TorsionFree q nab) (h' : TorsionFree q nab') (v : V → R) :
    sig q ((nab - nab') v) = (nab - nab') v := by
  have e := congrArg₂ (· - ·) (h v) (h' v)
  simp only [← map_sub, sub_sub_sub_cancel_right] at e
  simpa using e

theorem HS.sub (h : HS q g nab) (h' : HS q g nab') : HS q g (nab - nab') := by
  intro v w y
  have e := congrArg₂ (· - ·) (h v w y) (h' v w y)
  simp only [add_sub_add_comm, ← map_sub, sub_zero] at e
  convert e using 3
  · funext x; simp [sub_mul]
  · funext x; simp [mul_sub]

theorem BM.sub (h : BM q g nab) (h' : BM q g nab') : BM q g (nab - nab') := by
  intro t ht y
  have e := congrArg₂ (· - ·) (h t ht y) (h' t ht y)
  simp only [← map_sub, sub_zero] at e
  convert e using 2
  funext x; simp

/-- The symmetric maps among the `five`. -/
theorem five_symmetric {l r m c n : R}
    (h : ∀ v, sig q (five q l r m c n v) = five q l r m c n v) :
    r = l ∧ m = p ^ 3 * ((q : R) ^ 2 - 1) * l := by
  have e : (q : R) * p = 1 := q.mul_inv
  have h1 := congrFun (h (sg (𝟎, 𝟏))) ((𝟏, 𝟎), (𝟎, 𝟏))
  have h2 := congrFun (h (sg (𝟎, 𝟎))) ((𝟎, 𝟎), (𝟎, 𝟏))
  rw [sig_eq] at h1 h2
  simp [tau, pairs_apply, mid_apply, five_apply, thL_apply, thR_apply, thM_apply, thC_apply,
    thN_apply, cup, sg] at h1 h2
  constructor <;> grind

theorem five_hs (h2 : ∀ x : R, 2 * x = 0 → x = 0) {l r m c n : R}
    (h : ∀ v, sig q (five q l r m c n v) = five q l r m c n v)
    (hs : HS q (capcap q) (five q l r m c n)) : five q l r m c n = 0 := by
  have e : (q : R) * p = 1 := q.mul_inv
  obtain ⟨rfl, rfl⟩ := five_symmetric h
  have s1 := hs (sg (𝟎, 𝟎)) (sg (𝟏, 𝟏)) (𝟏, 𝟎)
  have s2 := hs (sg (𝟎, 𝟎)) (sg (𝟎, 𝟏)) (𝟎, 𝟎)
  have s3 := hs (sg (𝟏, 𝟎)) (sg (𝟏, 𝟎)) (𝟏, 𝟎)
  rw [h, capcap_table, capcap_table] at s1 s2 s3
  simp [five_apply, thL_apply, thR_apply, thM_apply, thC_apply, thN_apply, cup, sg] at s1 s2 s3
  have l0 : r = 0 := h2 _ (by grind)
  subst l0
  have n0 : n = 0 := by grind
  have c0 : c = 0 := h2 _ (by grind)
  simp [five, n0, c0]

theorem five_bm (hq : Generic q) {l r m c n : R}
    (h : ∀ v, sig q (five q l r m c n v) = five q l r m c n v)
    (hb : BM q (capcap q) (five q l r m c n)) : five q l r m c n = 0 := by
  have e : (q : R) * p = 1 := q.mul_inv
  obtain ⟨rfl, rfl⟩ := five_symmetric h
  have s1 := hb (mid q (q : R) (sg ((𝟏, 𝟏), (𝟎, 𝟎)))) (by
    rw [sig_fix_iff, mid_mid']; funext x; simp [pairs_apply, sg]) (𝟎, 𝟏)
  have s2 := hb (mid q (q : R) (sg ((𝟎, 𝟏), (𝟎, 𝟎)) + p • sg ((𝟏, 𝟎), (𝟎, 𝟎)))) (by
    rw [sig_fix_iff, mid_mid']; funext x; simp [pairs_apply, sg]) (𝟎, 𝟎)
  have s3 := hb (mid q (q : R) (fun x => cup q x.1 * cup q x.2)) (by
    rw [sig_fix_iff, mid_mid']; funext x; simp [pairs_apply, cup]; grind) (𝟎, 𝟏)
  simp only [h] at s1 s2 s3
  rw [capcap_table] at s1 s2 s3
  simp [five_apply, thL_apply, thR_apply, thM_apply, thC_apply, thN_apply, mid_apply, cup, sg]
    at s1 s2 s3
  have c0 : c = q * n := by grind
  have n0 : n = p ^ 2 * r := by grind
  subst c0; subst n0
  have r0 : r = 0 := hq.sq_sub_two (hq.two (by grind))
  simp [five, r0]

/-- **Heckenberger–Schmüdgen: uniqueness among all bicovariant left connections.** -/
theorem hs_left_unique (hq : Generic q) (h2 : ∀ x : R, 2 * x = 0 → x = 0) (hg : IsMetric q g)
    (hf : ∀ a : R, a • g = 0 → a = 0) (hc : IsColin q (coV q) (coVV q) nab)
    (hc' : IsColin q (coV q) (coVV q) nab') (ht : TorsionFree q nab) (ht' : TorsionFree q nab')
    (hs : HS q g nab) (hs' : HS q g nab') : nab = nab' := by
  obtain ⟨k, hk, rfl⟩ := metric_regular hq hg hf
  obtain ⟨l, r, m, c, n, e⟩ := (colin_iff hq _).1 (hc.sub hc')
  have s := (hs_scale hk _).1 (hs.sub hs')
  have t := ht.sub ht'
  rw [e] at s t
  exact sub_eq_zero.1 (e.trans (five_hs h2 t s))

/-- **Bhowmick–Mukhopadhyay: uniqueness among all bicovariant left connections.** -/
theorem bm_left_unique (hq : Generic q) (hg : IsMetric q g)
    (hf : ∀ a : R, a • g = 0 → a = 0) (hc : IsColin q (coV q) (coVV q) nab)
    (hc' : IsColin q (coV q) (coVV q) nab') (ht : TorsionFree q nab) (ht' : TorsionFree q nab')
    (hs : BM q g nab) (hs' : BM q g nab') : nab = nab' := by
  obtain ⟨k, hk, rfl⟩ := metric_regular hq hg hf
  obtain ⟨l, r, m, c, n, e⟩ := (colin_iff hq _).1 (hc.sub hc')
  have s := (bm_scale hk _).1 (hs.sub hs')
  have t := ht.sub ht'
  rw [e] at s t
  exact sub_eq_zero.1 (e.trans (five_bm hq t s))

/-- The Heckenberger–Schmüdgen connection exists and is unique among all bicovariant left
connections, when `2` is regular and divides `[2]_q`. -/
theorem hs_left_existsUnique (hq : Generic q) (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (hd : (2 : R) ∣ q + p) (hg : IsMetric q g) (hf : ∀ a : R, a • g = 0 → a = 0) :
    ∃! nab : (V → R) →ₗ[R] (V × V → R),
      IsColin q (coV q) (coVV q) nab ∧ TorsionFree q nab ∧ HS q g nab := by
  obtain ⟨⟨nab, S⟩, ⟨hn, ht, hs⟩, -⟩ := (hs_leviCivita_existsUnique hq h2 hg hf).2 hd
  exact ⟨nab, ⟨hn.coact, ht, hs⟩, fun nab' h =>
    hs_left_unique hq h2 hg hf h.1 hn.coact h.2.1 ht h.2.2 hs⟩

/-- The Bhowmick–Mukhopadhyay connection exists and is unique among all bicovariant left
connections, when `q² + q⁻²` divides `q³ + q⁻³`. -/
theorem bm_left_existsUnique (hq : Generic q) (hd : ((q : R) ^ 2 + p ^ 2) ∣ q ^ 3 + p ^ 3)
    (hg : IsMetric q g) (hf : ∀ a : R, a • g = 0 → a = 0) :
    ∃! nab : (V → R) →ₗ[R] (V × V → R),
      IsColin q (coV q) (coVV q) nab ∧ TorsionFree q nab ∧ BM q g nab := by
  obtain ⟨⟨nab, S⟩, ⟨hn, ht, hs⟩, -⟩ := (bm_leviCivita_existsUnique hq hg hf).2 hd
  exact ⟨nab, ⟨hn.coact, ht, hs⟩, fun nab' h =>
    bm_left_unique hq hg hf h.1 hn.coact h.2.1 ht h.2.2 hs⟩

end QOU.FourDCalculus
