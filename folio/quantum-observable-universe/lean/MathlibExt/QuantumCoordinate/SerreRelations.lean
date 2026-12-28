import MathlibExt.QuantumCoordinate.Integrable

/-!
# The quantum Serre relations hold on integrable modules

* `comm_zero`: an operator on an integrable module of quantum `sl₂` that commutes with `F` and raises the weight is zero;
* `serre_of_low`: the quantum Serre relation of any length follows from the other relations on an integrable module;
* `IntMod.of`: an integrable module, given without the Serre relations.

*Idea.* If `z` has weight `N ≥ r` and `F^r z = 0`, then `z = 0` (`F_pow_inj`). Let `D` commute with `F` and raise the weight by `b > 0`. On a vector `p` of
weight `n` with `E p = 0` we have `F^{n+1} D p = D F^{n+1} p = 0`, so `D p = 0`. The Serre element is the adjoint power
`(ad E_i)^{1−a_{ij}} E_j` (`adE_eq`), and this commutes with `F_i`.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 5.2, 37.2
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.PBWCrystal UqSl2Mod Finset
open QuantumWeight.PBWCrystal.Lusztig (Gens IsUq)

variable {K : Type*} [CommRing K] {q : Kˣ}

namespace IntSl2

variable {V : Type*} [AddCommGroup V] [Module K V] (S : IntSl2 q V) (G : Gen q)
include G

theorem E_F_pow {z : V} {N : ℤ} (hz : z ∈ S.W N) (r : ℕ) : ∃ c : K, S.E ((S.F ^ (r + 1)) z) = (S.F ^ (r + 1)) (S.E z) + c • (S.F ^ r) z := by
  induction r with
  | zero => exact ⟨qIntZ q N, by simpa using S.E_F G hz⟩
  | succ r ih =>
    obtain ⟨c, h⟩ := ih
    refine ⟨c + qIntZ q (N - 2 * (r + 1 : ℕ)), ?_⟩
    have h1 : (S.F ^ (r + 1)) z ∈ S.W (N - 2 * (r + 1 : ℕ)) := (S.str G).F_pow_mem hz (r + 1)
    have h2 : S.F ((S.F ^ r) z) = (S.F ^ (r + 1)) z := by rw [pow_succ', Module.End.mul_apply]
    rw [pow_succ' S.F (r + 1), Module.End.mul_apply, S.E_F G h1, h, map_add, map_smul, Module.End.mul_apply, add_smul, ← add_assoc, h2]

/-- `F^r` is injective on weight `N ≥ r`. -/
theorem F_pow_inj {r : ℕ} {z : V} {N : ℤ} (hz : z ∈ S.W N) (hr : r ≤ N) (h : (S.F ^ r) z = 0) : z = 0 := by
  obtain ⟨e, he⟩ := S.nilE z
  induction e generalizing r z N with
  | zero => simpa using he
  | succ e ih =>
    obtain ⟨c, hc⟩ := S.E_F_pow G hz r
    rw [show (S.F ^ (r + 1)) z = 0 by rw [pow_succ', Module.End.mul_apply, h, map_zero], h, map_zero, smul_zero, add_zero] at hc
    have h1 : S.E z = 0 := ih (r := r + 1) (S.E_mem hz) (by push_cast; omega) hc.symm (by rwa [pow_succ, Module.End.mul_apply] at he)
    exact (S.str G).eq_zero_of_E_pow_F_pow G.units.regular hz h1 hr (by change (S.E ^ r) ((S.F ^ r) z) = 0; rw [h, map_zero])

/-- **An operator that commutes with `F` and raises the weight is zero.** -/
theorem comm_zero {D : Module.End K V} {b : ℤ} (hb : 0 < b) (hF : S.F * D = D * S.F) (hk : S.k * D = pz q b • (D * S.k)) : D = 0 := by
  have hF' : ∀ n, S.F ^ n * D = D * S.F ^ n := fun n => (show Commute S.F D from hF).pow_left n
  refine LinearMap.ext fun x => S.ind_string G x (P := fun x => D x = 0) (map_zero _) (fun x y hx hy => by simp only at hx hy ⊢; rw [map_add, hx, hy, add_zero])
    fun k M p hp h => ?_
  have h1 : D p = 0 := by
    refine S.F_pow_inj G (r := M + k + 1) (N := b + (M + k : ℕ)) ?_ (by push_cast; omega) ?_
    · have := LinearMap.congr_fun hk p
      simp only [Module.End.mul_apply, LinearMap.smul_apply, S.k_apply hp, map_smul, smul_smul, ← pz_add] at this
      exact mem_W.2 this
    · rw [← Module.End.mul_apply, hF', Module.End.mul_apply]
      obtain ⟨n, hn⟩ := S.nilF p
      have := (S.str G).F_pow_eq_zero G.units.regular hp h hn (n := M + k + 1) (by push_cast; omega)
      rw [show (S.F ^ (M + k + 1)) p = 0 from this, map_zero]
  simp only [dp, LinearMap.smul_apply, map_smul]
  rw [← Module.End.mul_apply, ← hF', Module.End.mul_apply, h1, map_zero, smul_zero]

omit G in
/-- The second `q`-Pascal rule. -/
theorem _root_.MathlibExt.QuantumCoordinate.pascal (n r : ℕ) (h : r ≤ n) : qBinom q (n + 1) (r + 1) =
    pz q (-(r + 1 : ℕ)) * qBinom q n (r + 1) + pz q (n - r) * qBinom q n r := by
  rcases h.eq_or_lt with rfl | h
  · rw [qBinom, qBinom_eq_zero q (Nat.lt_succ_self r)]; simp
  obtain ⟨m, rfl⟩ : ∃ m, n = r + 1 + m := ⟨n - r - 1, by omega⟩
  rw [qBinom_symm q (r + 1 + m + 1) (r + 1) (m + 1) (by omega), qBinom, qBinom_symm q (r + 1 + m) (m + 1) r (by omega),
    qBinom_symm q (r + 1 + m) m (r + 1) (by omega), ← pz_nat, ← pz_neg_nat, add_comm]
  congr 3
  · congr 1; omega
  · push_cast; ring

omit G in
/-- The adjoint powers, written out. -/
theorem adE_eq (a : ℕ) (X : Module.End K V) (n : ℕ) :
    S.adE a X n = ∑ r ∈ range (n + 1), ((-1) ^ r * pz q (r * (n - 1 - a)) * qBinom q n r) • (S.E ^ (n - r) * X * S.E ^ r) := by
  induction n with
  | zero => simp [adE, qBinom]
  | succ n ih =>
    have e1 : S.E * S.adE a X n = ∑ r ∈ range (n + 1 + 1), ((-1) ^ r * pz q (r * (n - 1 - a)) * qBinom q n r) • (S.E ^ (n + 1 - r) * X * S.E ^ r) := by
      rw [sum_range_succ, qBinom_eq_zero q (Nat.lt_succ_self n), mul_zero, zero_smul, add_zero, ih, mul_sum]
      refine sum_congr rfl fun r hr => ?_
      rw [mul_smul_comm, show n + 1 - r = n - r + 1 by rw [mem_range] at hr; omega, pow_succ']; simp only [mul_assoc]
    have e2 : S.adE a X n * S.E = ∑ r ∈ range (n + 1), ((-1) ^ r * pz q (r * (n - 1 - a)) * qBinom q n r) • (S.E ^ (n - r) * X * S.E ^ (r + 1)) := by
      rw [ih, sum_mul]
      exact sum_congr rfl fun r _ => by rw [smul_mul_assoc, pow_succ, mul_assoc (_ * X)]
    rw [adE, e1, e2, sum_range_succ', sum_range_succ' _ (n + 1), smul_sum, add_sub_right_comm, ← sum_sub_distrib]
    congr 1
    · refine sum_congr rfl fun r hr => ?_
      rw [show n + 1 - (r + 1) = n - r by omega, smul_smul, ← sub_smul, pascal n r (by rw [mem_range] at hr; omega)]
      congr 1
      have h1 : pz q (((r + 1 : ℕ) : ℤ) * (((n + 1 : ℕ) : ℤ) - 1 - a)) * pz q (-(r + 1 : ℕ)) = pz q (((r + 1 : ℕ) : ℤ) * (n - 1 - a)) := by
        rw [← pz_add]; congr 1; push_cast; ring
      have h2 : pz q (((r + 1 : ℕ) : ℤ) * (((n + 1 : ℕ) : ℤ) - 1 - a)) * pz q (n - r) = pz q (2 * n - a) * pz q (r * (n - 1 - a)) := by
        rw [← pz_add, ← pz_add]; congr 1; push_cast; ring
      linear_combination (-(-1) ^ (r + 1) * qBinom q n (r + 1)) * h1 - ((-1) ^ (r + 1) * qBinom q n r) * h2
    · simp [qBinom]

/-- **The quantum Serre relation holds on every integrable module of quantum `sl₂`**: if `X` commutes with `F` and has weight `−a`. -/
theorem serre_of_comm {a : ℕ} {X : Module.End K V} (hk : S.k * X = pz q (-a) • (X * S.k)) (hF : S.F * X = X * S.F) :
    S.adE a X (a + 1) = 0 := by
  refine S.comm_zero G (b := a + 2) (by omega) ?_ ?_
  · rw [S.adE_F G hk hF, cc_top, zero_smul, add_zero]
  · rw [S.adE_k hk]; congr 2; push_cast; ring

theorem serre_low {a : ℕ} {X : Module.End K V} (hk : S.k * X = pz q (-a) • (X * S.k)) (hF : S.F * X = X * S.F) :
    QuantumWeight.serre q (a + 1) S.E X = 0 := by
  rw [← S.serre_of_comm G hk hF, adE_eq, QuantumWeight.serre]
  refine sum_congr rfl fun r _ => ?_
  rw [show (r : ℤ) * (((a + 1 : ℕ) : ℤ) - 1 - a) = 0 by push_cast; ring, pz_zero, mul_one]

theorem serre_high {a : ℕ} {X : Module.End K V} (hk : S.k * X = pz q a • (X * S.k)) (hE : S.E * X = X * S.E) :
    QuantumWeight.serre q (a + 1) S.F X = 0 :=
  S.swap.serre_low G (S.adE_l hk) hE

end IntSl2

namespace IntMod

variable {I : Type*} [DecidableEq I] {C : SymmCartan I} {V : Type*} [AddCommGroup V] [Module K V]

/-- **An integrable module, given without the quantum Serre relations.** -/
def of (G : Gen q) (g : Gens I (Module.End K V)) (kk : ∀ i j, Commute (g.k i) (g.k j))
    (ke : ∀ i j, Lusztig.Wt (g.k i) (q ^ ((C.d i : ℤ) * C.A i j)) (g.e j)) (kf : ∀ i j, Lusztig.Wt (g.k i) (q ^ (-((C.d i : ℤ) * C.A i j))) (g.f j))
    (ef : ∀ i j, g.e i * g.f j - g.f j * g.e i = if i = j then rr C q i • ((g.k i : Module.End K V) - ((g.k i)⁻¹ : (Module.End K V)ˣ)) else 0)
    (S : ∀ i, IntSl2 (q ^ C.d i) V) (hE : ∀ i, (S i).E = g.e i) (hF : ∀ i, (S i).F = g.f i) (hk : ∀ i, (S i).k = g.k i) : IntMod C q V where
  g := g
  rel := by
    have ha : ∀ {i j}, i ≠ j → ∃ a : ℕ, C.A i j = -a := fun {i j} h => ⟨(-C.A i j).toNat, by have := C.offDiag i j h; omega⟩
    have hl : ∀ {i j} {a : ℕ}, C.A i j = -a → C.serreLen i j = a + 1 := fun {i j a} h => by unfold SymmCartan.serreLen; omega
    refine ⟨kk, ke, kf, ef, fun i j hij => ?_, fun i j hij => ?_⟩ <;> obtain ⟨a, h⟩ := ha hij <;> rw [serreElt, hl h]
    · rw [← hE i]
      refine (S i).serre_low (G.i i) ?_ ?_
      · rw [hk, pz_pow, ← h]; exact ke i j
      · have := ef j i; rw [if_neg (Ne.symm hij), sub_eq_zero] at this; rw [hF]; exact this.symm
    · rw [← hF i]
      refine (S i).serre_high (G.i i) ?_ ?_
      · rw [hk, pz_pow, show (C.d i : ℤ) * a = -(C.d i * C.A i j) by rw [h]; ring]; exact kf i j
      · have := ef i j; rw [if_neg hij, sub_eq_zero] at this; rw [hE]; exact this
  span i x := by have := (S i).span x; rwa [hk] at this
  nilE i := hE i ▸ (S i).nilE
  nilF i := hF i ▸ (S i).nilF

end IntMod

end MathlibExt.QuantumCoordinate
