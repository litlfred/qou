import MathlibExt.PBWCrystal.StringLemma
import MathlibExt.PBWCrystal.TypeG2Left

/-!
# Strings for right multiplication

* `exists_strings_of_nil`: if `E F = p⁻² F E + 1` and `E` is locally nilpotent, then Kashiwara's operators `f̃`, `ẽ` for `F`, `E` exist.
* `Strings.intertwine`: a linear map that commutes with `F` and `E` commutes with `f̃` and `ẽ`.
* The module `Two.V h` has the basis `e_{a,k}` (`a ≥ 0`, `0 ≤ k ≤ h`), which stands for `F^{(a)} D^{(k)} v` in the notation of `StarOperators`, with `v ∈ ker E ∩ ker E*`
  and `K v = p^h v`. Right multiplication by `F_i` and its adjoint `E*` act by
  `G e_{a,k} = [k+1] e_{a,k+1} + p^{h-2k} [a+1] e_{a+1,k}` and `E* e_{a,k} = p^{1-k}(1 − p^{2(h-k+1)}) e_{a,k-1} + p^{1-a+h-2k} e_{a-1,k}`.

**Theorem** (`Two.data`). `V h` with the string length `max(k, a + 2k − h)` satisfies `StringData`. So `f̃* e_{a,k} ≡ e_{a,k+1}` if `a + k < h` and `≡ e_{a+1,k}`
otherwise. This is the tensor product rule for crystals.

-- Ref: Kashiwara, Duke Math. J. 63 (1991), Theorem 1 and Proposition 5.2.1 (the tensor product rule); Duke Math. J. 71 (1993), 839–858, §3.1
-/

namespace QuantumWeight.PBWCrystal

open Submodule UqSl2Mod G2

variable {K : Type*} [CommRing K]

/-! ### Existence and naturality of the string operators -/

section Exist

variable {V : Type*} [AddCommGroup V] [Module K V] {q : Kˣ} {F E : Module.End K V} (hu : ∀ n, IsUnit (qInt q (n + 1)))
  (comm : ∀ x, E (F x) = x + ((q⁻¹ : Kˣ) : K) ^ 2 • F (E x))
include hu comm

/-- `E^k F^{(k)} u = p^{-k(k-1)/2} u` for `E u = 0`. -/
theorem E_pow_dp (k : ℕ) {u : V} (h : E u = 0) : (E ^ k) (dp q F k u) = ((∏ i ∈ Finset.range k, q⁻¹ ^ i : Kˣ) : K) • u := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, Module.End.mul_apply, E_dp_aux hu comm, h, map_zero, smul_zero, add_zero, map_smul, ih, smul_smul, Finset.prod_range_succ, mul_comm]
    simp

theorem E_pow_dp_lt (k : ℕ) {u : V} (h : E u = 0) : (E ^ (k + 1)) (dp q F k u) = 0 := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    rw [pow_succ, Module.End.mul_apply, E_dp_aux hu comm, h, map_zero, smul_zero, add_zero, map_smul, ih, smul_zero]

/-- **The operators exist** if `E` is locally nilpotent. -/
theorem exists_strings_of_nil (nil : ∀ x, ∃ n, (E ^ n) x = 0) : ∃ f e, Strings q F E f e := by
  let W := LinearMap.ker E
  let Θ : (ℕ →₀ W) →ₗ[K] V := Finsupp.lsum K fun k => (dp q F k) ∘ₗ W.subtype
  have hΘ : ∀ k (u : V) (h : E u = 0), Θ (Finsupp.single k ⟨u, h⟩) = dp q F k u := fun k u h => by simp [Θ]
  have hsum : ∀ (n : ℕ) (g : ℕ →₀ W), (∀ k ≥ n, g k = 0) → Θ g = ∑ k ∈ Finset.range n, dp q F k (g k : V) := by
    intro n g hg
    simp only [Θ, Finsupp.lsum_apply]
    refine Finsupp.sum_of_support_subset _ (fun k hk => ?_) _ (fun k _ => by simp)
    by_contra h; exact Finsupp.mem_support_iff.1 hk (hg k (by simpa using h))
  have hinj : ∀ (n : ℕ) (g : ℕ →₀ W), (∀ k ≥ n, g k = 0) → Θ g = 0 → g = 0 := by
    intro n
    induction n with
    | zero => intro g hg _; exact Finsupp.ext fun k => hg k (by omega)
    | succ n ih =>
      intro g hg h0
      refine ih g (fun k hk => ?_) h0
      rcases Nat.lt_or_ge n k with h | h
      · exact hg k h
      obtain rfl : k = n := by omega
      have h1 := congrArg (E ^ k) (hsum (k + 1) g hg)
      rw [h0, map_zero, map_sum, Finset.sum_range_succ, Finset.sum_eq_zero, zero_add] at h1
      · rw [E_pow_dp hu comm k (LinearMap.mem_ker.1 (g k).2)] at h1
        exact Subtype.ext ((Units.isUnit _).smul_eq_zero.1 h1.symm)
      · intro i hi
        obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_lt (Finset.mem_range.1 hi)
        rw [show k = m + (i + 1) by omega, pow_add, Module.End.mul_apply, E_pow_dp_lt hu comm i (LinearMap.mem_ker.1 (g i).2), map_zero]
  have hsurj : ∀ (n : ℕ) (x : V), (E ^ n) x = 0 → ∃ g, Θ g = x := by
    intro n
    induction n with
    | zero => intro x hx; exact ⟨0, by rw [map_zero]; simpa using hx.symm⟩
    | succ n ih =>
      intro x hx
      let c : Kˣ := ∏ i ∈ Finset.range n, q⁻¹ ^ i
      have h1 : E (((c⁻¹ : Kˣ) : K) • (E ^ n) x) = 0 := by rw [map_smul, ← Module.End.mul_apply, ← pow_succ', hx, smul_zero]
      obtain ⟨g, hg⟩ := ih (x - dp q F n (((c⁻¹ : Kˣ) : K) • (E ^ n) x)) (by
        rw [map_sub, E_pow_dp hu comm n h1, smul_smul, Units.mul_inv, one_smul, sub_self])
      exact ⟨g + Finsupp.single n ⟨_, h1⟩, by rw [map_add, hg, hΘ, sub_add_cancel]⟩
  let L : (ℕ →₀ W) ≃ₗ[K] V := LinearEquiv.ofBijective Θ
    ⟨(injective_iff_map_eq_zero Θ).2 fun g hg => hinj (g.support.sup id + 1) g (fun k hk => by
        by_contra h
        have := Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 h)
        simp only [id] at this; omega) hg,
      fun x => by obtain ⟨n, hn⟩ := nil x; exact hsurj n x hn⟩
  have hL : ∀ k (u : V) (h : E u = 0), L.symm (dp q F k u) = Finsupp.single k ⟨u, h⟩ := fun k u h => by
    rw [LinearEquiv.symm_apply_eq]; exact (hΘ k u h).symm
  let up : (ℕ →₀ W) →ₗ[K] (ℕ →₀ W) := Finsupp.lsum K fun k => Finsupp.lsingle (k + 1)
  let dn : (ℕ →₀ W) →ₗ[K] (ℕ →₀ W) := Finsupp.lsum K fun k => match k with
    | 0 => 0
    | k + 1 => Finsupp.lsingle k
  refine ⟨Θ ∘ₗ up ∘ₗ L.symm.toLinearMap, Θ ∘ₗ dn ∘ₗ L.symm.toLinearMap, comm, fun x => ?_, fun k u h => ?_, fun k u h => ?_, fun u h => ?_⟩
  · obtain ⟨g, rfl⟩ := L.surjective x
    change Θ g ∈ _
    simp only [Θ, Finsupp.lsum_apply]
    exact sum_mem fun k _ => subset_span ⟨k, g k, LinearMap.mem_ker.1 (g k).2, rfl⟩
  · simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, hL k u h, up]
    rw [Finsupp.lsum_single, Finsupp.lsingle_apply, hΘ]
  · simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, hL (k + 1) u h, dn]
    rw [Finsupp.lsum_single, Finsupp.lsingle_apply, hΘ]
  · have h1 := hL 0 u h
    rw [dp_zero, Module.End.one_apply] at h1
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, h1, dn]
    rw [Finsupp.lsum_single]; simp

end Exist

theorem map_dp {V V' : Type*} [AddCommGroup V] [Module K V] [AddCommGroup V'] [Module K V'] {q : Kˣ} {F : Module.End K V} {F' : Module.End K V'}
    {T : V →ₗ[K] V'} (hF : ∀ x, T (F x) = F' (T x)) (k : ℕ) (x : V) : T (dp q F k x) = dp q F' k (T x) := by
  have h : ∀ (k : ℕ) x, T ((F ^ k) x) = (F' ^ k) (T x) := fun k => by
    induction k with
    | zero => simp
    | succ k ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, hF]
  simp [dp, h]

/-- **Naturality.** -/
theorem Strings.intertwine {V V' : Type*} [AddCommGroup V] [Module K V] [AddCommGroup V'] [Module K V'] {q : Kˣ} {F E f e : Module.End K V}
    {F' E' f' e' : Module.End K V'} (H : Strings q F E f e) (H' : Strings q F' E' f' e') {T : V →ₗ[K] V'} (hF : ∀ x, T (F x) = F' (T x))
    (hE : ∀ x, T (E x) = E' (T x)) : (∀ x, T (f x) = f' (T x)) ∧ ∀ x, T (e x) = e' (T x) := by
  have h0 : ∀ u, E u = 0 → E' (T u) = 0 := fun u h => by rw [← hE, h, map_zero]
  constructor
  · exact H.ext (g := T ∘ₗ f) (h := f' ∘ₗ T) fun k u h => by
      simp only [LinearMap.comp_apply]
      rw [H.f_dp _ _ h, map_dp hF, map_dp hF, H'.f_dp _ _ (h0 u h)]
  · exact H.ext (g := T ∘ₗ e) (h := e' ∘ₗ T) fun k u h => by
      simp only [LinearMap.comp_apply]
      cases k with
      | zero => simp [H.e_zero _ h, H'.e_zero _ (h0 u h)]
      | succ k => rw [H.e_dp _ _ h, map_dp hF, map_dp hF, H'.e_dp _ _ (h0 u h)]

/-- `E^M y = p^{-M(M-1)/2} ẽ^M y` if `E^{M+1} y = 0`. -/
theorem Strings.E_pow_top {V : Type*} [AddCommGroup V] [Module K V] {q : Kˣ} {F E f e : Module.End K V} (H : Strings q F E f e)
    (hu : ∀ n, IsUnit (qInt q (n + 1))) (M : ℕ) {y : V} (hy : (E ^ (M + 1)) y = 0) :
    (E ^ M) y = ((∏ i ∈ Finset.range M, q⁻¹ ^ i : Kˣ) : K) • (e ^ M) y := by
  let c : Kˣ := ∏ i ∈ Finset.range M, q⁻¹ ^ i
  obtain ⟨n, hn⟩ := H.sum_Pr y
  have h1 : ∑ k ∈ Finset.range (M + 1), Pr f e k y = y := by
    conv_rhs => rw [← hn (n + (M + 1)) (by omega)]
    refine Finset.sum_subset (Finset.range_subset_range.2 (by omega)) fun k _ hk => H.Pr_eq_zero hu hy (by simpa using hk)
  have h2 : ∀ k ≤ M, ∀ x, (E ^ M) (Pr f e k x) = (c : K) • (e ^ M) (Pr f e k x) := fun k hk =>
    H.ext (g := E ^ M * Pr f e k) (h := (c : K) • (e ^ M * Pr f e k)) fun j u h => by
      rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, H.Pr_dp _ _ h]
      split_ifs with hj
      · subst hj
        rcases Nat.lt_or_ge j M with h3 | h3
        · rw [H.e_pow_lt _ _ h h3, smul_zero]
          obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt h3
          rw [show j + m + 1 = m + (j + 1) by omega, pow_add, Module.End.mul_apply, E_pow_dp_lt hu H.comm j h, map_zero]
        · obtain rfl : j = M := by omega
          have h4 := H.e_pow j 0 h
          rw [zero_add, dp_zero, Module.End.one_apply] at h4
          rw [h4, E_pow_dp hu H.comm j h]
      · simp
  conv_lhs => rw [← h1]
  conv_rhs => rw [← h1]
  rw [map_sum, map_sum, Finset.smul_sum]
  exact Finset.sum_congr rfl fun k hk => h2 k (by have := Finset.mem_range.1 hk; omega) y

/-- `ẽ b_y` is homogeneous. -/
theorem StringData.e_wt {V J W : Type*} [DecidableEq J] [Add W] [AddCommGroup V] [Module K V] {b : Module.Basis J K V} {N : J → K} {S : Subring K}
    {q : Kˣ} {F E f e : Module.End K V} {ε : J → ℕ} {R : J → J} {wt : J → W} {s : W} {ht : W → ℕ} (D : StringData S q b N F E ε R wt s ht)
    (H : Strings q F E f e) (hS : AtZero S q) {y d : J} (h : b.repr (e (b y)) d ≠ 0) : wt y = wt d + s := by
  by_contra h1
  refine h ?_
  obtain ⟨m, hm⟩ := H.sum_Pr (b y)
  have h0 : e (Pr f e 0 (b y)) = 0 :=
    H.ext (g := e * Pr f e 0) (h := 0) (fun k u h => by
      rw [Module.End.mul_apply, H.Pr_dp _ _ h]
      split_ifs with hk
      · subst hk; simpa using H.e_zero _ h
      · simp) (b y)
  rw [← hm (m + 1) (by omega), Finset.sum_range_succ', map_add, h0, add_zero, map_sum, map_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  by_cases hy : ht (wt y) = 0
  · have h2 : E (b y) = 0 := b.repr.injective (Finsupp.ext fun d => by
      by_contra h; have := D.deg_E y d (by simpa using h); omega)
    have h3 := H.Pr_dp (k + 1) 0 h2
    rw [dp_zero, Module.End.one_apply, if_neg (by omega)] at h3
    simp [h3]
  · obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hy
    by_contra h2
    exact h1 ((D.e_coord H hS (fun z _ => D.good H hS z) k y hn d).2 h2)

/-! ### The module `V h` -/

namespace Two

/-- The labels `(a, k)` with `k ≤ h`. -/
abbrev J (h : ℕ) : Type := {x : ℕ × ℕ // x.2 ≤ h}

/-- The free module on the labels. -/
abbrev V (K : Type*) [CommRing K] (h : ℕ) : Type _ := J h →₀ K

/-- The basis `e_{a,k}`. -/
noncomputable def b (h : ℕ) : Module.Basis (J h) K (V K h) := Finsupp.basisSingleOne

/-- `e_{a,k}`, which is zero for `k > h`. -/
noncomputable def E' (h a k : ℕ) : V K h := if H : k ≤ h then b h ⟨(a, k), H⟩ else 0

variable (p : Kˣ) (h : ℕ)

/-- Right multiplication by `F_i`. -/
noncomputable def G : Module.End K (V K h) :=
  (b h).constr K fun x => qInt p (x.1.2 + 1) • E' h x.1.1 (x.1.2 + 1) + (v p (h - 2 * x.1.2) * qInt p (x.1.1 + 1)) • E' h (x.1.1 + 1) x.1.2

/-- The operator `E*`. -/
noncomputable def Es : Module.End K (V K h) :=
  (b h).constr K fun x => (match x.1.2 with
    | 0 => 0
    | k + 1 => (v p (-k) * (1 - v p (2 * (h - k)))) • E' h x.1.1 k) + match x.1.1 with
    | 0 => 0
    | a + 1 => v p (h - 2 * x.1.2 - a) • E' h a x.1.2

variable {p h}

theorem G_E' (a k : ℕ) (hk : k ≤ h) : G p h (E' h a k) = qInt p (k + 1) • E' h a (k + 1) + (v p (h - 2 * k) * qInt p (a + 1)) • E' h (a + 1) k := by
  rw [E', dif_pos hk, G, Module.Basis.constr_basis]

theorem Es_E' (a k : ℕ) (hk : k ≤ h) : Es p h (E' h a k) = (match k with
    | 0 => 0
    | k + 1 => (v p (-k) * (1 - v p (2 * (h - k)))) • E' h a k) + match a with
    | 0 => 0
    | a + 1 => v p (h - 2 * k - a) • E' h a k := by
  rw [E', dif_pos hk, Es, Module.Basis.constr_basis]
  cases k <;> cases a <;> rfl

theorem br_mul (n : ℕ) : v p n - v p (-n) = (v p 1 - v p (-1)) * qInt p n := by
  have := br_nat p n; simpa [br] using this

/-- `p^{-n} [n+1] − p^{-1-n} [n] = 1`. -/
theorem qi (n : ℕ) : v p (-n) * qInt p (n + 1) = 1 + v p (-1 - n) * qInt p n := by
  have h1 := qInt_add (q := p) n 1
  rw [show qInt p 1 = 1 by simp [qInt], pow_one] at h1
  have h2 : (p : K) = v p 1 := by simp [v]
  have h3 : ((p⁻¹ : Kˣ) : K) ^ n = v p (-n) := by simp [v]
  rw [h1, h2, h3]
  have h4 := br_mul (p := p) n
  have h5 : v p (-n) * v p n = 1 := by rw [v_mul]; simp [v]
  have h6 : v p (-1 - n) = v p (-n) * v p (-1) := by rw [v_mul]; congr 1; ring
  rw [h6]; linear_combination (-v p (-n)) * h4 + h5

/-- The coefficient of `e_{a,k}` in `E* G − p⁻² G E*` is `1`. -/
theorem coef (a k : ℕ) (h : ℤ) : qInt p (k + 1) * (v p (-k) * (1 - v p (2 * (h - k)))) + v p (h - 2 * k) * qInt p (a + 1) * v p (h - 2 * k - a) =
    1 + v p (-2) * (v p (1 - k) * (1 - v p (2 * (h - k + 1))) * qInt p k + v p (h - 2 * k - a + 1) * (v p (h - 2 * k) * qInt p a)) := by
  have c1 := qi (p := p) k
  have c2 := qi (p := p) a
  have c3 := br_mul (p := p) k
  revert c1 c2 c3
  generalize qInt p (k + 1) = nk'; generalize qInt p k = nk; generalize qInt p (a + 1) = na'; generalize qInt p a = na
  generalize (k : ℤ) = k; generalize (a : ℤ) = a
  intro c1 c2 c3
  have e1 : v p (h - 2 * k) * na' * v p (h - 2 * k - a) = v p (2 * (h - 2 * k)) * (v p (-a) * na') := by v_ring p [h, k, a, 1]
  have e2 : nk' * (v p (-k) * (1 - v p (2 * (h - k)))) = (1 - v p (2 * (h - k))) * (v p (-k) * nk') := by ring
  have c3' : v p (2 * h - 3 * k) * (v p k - v p (-k)) = v p (2 * h - 3 * k) * ((v p 1 - v p (-1)) * nk) := by rw [c3]
  rw [e1, e2, c1, c2]
  revert c3'
  v_ring p [h, k, a, 1]

theorem comm_b (a k : ℕ) (hk : k ≤ h) : Es p h (G p h (E' h a k)) = E' h a k + ((p⁻¹ : Kˣ) : K) ^ 2 • G p h (Es p h (E' h a k)) := by
  have hp : ((p⁻¹ : Kˣ) : K) ^ 2 = v p (-2) := by rw [show ((p⁻¹ : Kˣ) : K) = v p (-1) by simp [v], v_pow]; rfl
  rw [hp, G_E' a k hk, map_add, map_smul, map_smul, Es_E' a k hk, Es_E' (a + 1) k hk, map_add]
  have e1 : Es p h (E' h a (k + 1)) = (v p (-k) * (1 - v p (2 * (h - k)))) • E' h a k + (match a with
      | 0 => 0
      | a + 1 => v p (h - 2 * (k + 1) - a) • E' h a (k + 1)) := by
    by_cases hk' : k + 1 ≤ h
    · rw [Es_E' a (k + 1) hk']; push_cast; rfl
    · obtain rfl : k = h := by omega
      have h0 : ∀ a, E' (K := K) k a (k + 1) = 0 := fun a => by rw [E', dif_neg hk']
      cases a <;> simp [h0, v]
  rw [e1]
  have c := coef (p := p) a k h
  cases k with
  | zero =>
    cases a with
    | zero =>
      have q0 : qInt p 0 = 0 := rfl
      simp only [q0, mul_zero, add_zero] at c
      simp only [zero_add, smul_zero, map_zero, add_zero]
      linear_combination (norm := (push_cast; module)) c • E' (K := K) h 0 0
    | succ a =>
      have q0 : qInt p 0 = 0 := rfl
      simp only [q0, mul_zero, zero_add] at c
      simp only [zero_add (_ • _), map_zero, map_smul, G_E' a 0 hk]
      have d1 : v p (h - 2 * (((0 : ℕ) : ℤ) + 1) - a) = v p (-2) * v p (h - 2 * ((0 : ℕ) : ℤ) - a) := by rw [v_mul]; congr 1; ring
      have d2 : v p (h - 2 * ((0 : ℕ) : ℤ) - (a + 1 : ℕ) + 1) = v p (h - 2 * ((0 : ℕ) : ℤ) - a) := by congr 1; push_cast; ring
      rw [d2] at c
      rw [d1]
      linear_combination (norm := module) c • E' (K := K) h (a + 1) 0
  | succ k =>
    have d3 : v p (h - 2 * ((k : ℕ) : ℤ)) = v p 2 * v p (h - 2 * ((k + 1 : ℕ) : ℤ)) := by rw [v_mul]; congr 1; push_cast; ring
    have d4 : v p (-2) * v p 2 = 1 := by rw [v_mul]; simp [v]
    have d5 : v p (1 - ((k + 1 : ℕ) : ℤ)) = v p (-k) := by congr 1; push_cast; ring
    have d6 : v p (2 * (h - ((k + 1 : ℕ) : ℤ) + 1)) = v p (2 * (h - k)) := by congr 1; push_cast; ring
    rw [d5, d6] at c
    cases a with
    | zero =>
      have q0 : qInt p 0 = 0 := rfl
      simp only [q0, mul_zero, add_zero] at c
      simp only [add_zero, map_zero, map_smul, G_E' 0 k (by omega : k ≤ h), d3]
      linear_combination (norm := module) c • E' (K := K) h 0 (k + 1) - (d4 * (v p (h - 2 * ((k + 1 : ℕ) : ℤ)) * qInt p (0 + 1) * (v p (-k) * (1 - v p (2 * (h - k)))))) • E' (K := K) h (0 + 1) k
    | succ a =>
      have d1 : v p (h - 2 * (((k + 1 : ℕ) : ℤ) + 1) - a) = v p (-2) * v p (h - 2 * ((k + 1 : ℕ) : ℤ) - a) := by rw [v_mul]; congr 1; ring
      have d2 : v p (h - 2 * ((k + 1 : ℕ) : ℤ) - (a + 1 : ℕ) + 1) = v p (h - 2 * ((k + 1 : ℕ) : ℤ) - a) := by congr 1; push_cast; ring
      rw [d2] at c
      simp only [map_smul, G_E' (a + 1) k (by omega : k ≤ h), G_E' a (k + 1) hk, d3, d1]
      linear_combination (norm := module) c • E' (K := K) h (a + 1) (k + 1) - (d4 * (v p (h - 2 * ((k + 1 : ℕ) : ℤ)) * qInt p (a + 1 + 1) * (v p (-k) * (1 - v p (2 * (h - k)))))) • E' (K := K) h (a + 1 + 1) k

theorem comm (x : V K h) : Es p h (G p h x) = x + ((p⁻¹ : Kˣ) : K) ^ 2 • G p h (Es p h x) := by
  refine LinearMap.congr_fun ((b h).ext (f₁ := Es p h * G p h) (f₂ := 1 + ((p⁻¹ : Kˣ) : K) ^ 2 • (G p h * Es p h)) fun ⟨⟨a, k⟩, hk⟩ => ?_) x
  have := comm_b (p := p) a k hk
  rwa [E', dif_pos hk] at this

/-! ### Matrix entries and norms -/

theorem repr_E' (a k : ℕ) (y : J h) : (b h).repr (E' (K := K) h a k) y = if y.1 = (a, k) then 1 else 0 := by
  unfold E'
  split_ifs with H h1 h1
  · obtain ⟨y, hy⟩ := y; subst h1; simp
  · rw [Module.Basis.repr_self, Finsupp.single_apply, if_neg]
    rintro rfl; exact h1 rfl
  · exact absurd (by have := y.2; rwa [h1] at this) H
  · simp

theorem b_eq (x : J h) : b (K := K) h x = E' h x.1.1 x.1.2 := by rw [E', dif_pos x.2]

theorem G_repr (x y : J h) : (b h).repr (G p h (b h x)) y = (if y.1 = (x.1.1, x.1.2 + 1) then qInt p (x.1.2 + 1) else 0) +
    if y.1 = (x.1.1 + 1, x.1.2) then v p (h - 2 * x.1.2) * qInt p (x.1.1 + 1) else 0 := by
  rw [b_eq, G_E' _ _ x.2]
  simp only [map_add, map_smul, Finsupp.add_apply, Finsupp.smul_apply, repr_E', smul_eq_mul, mul_ite, mul_one, mul_zero]

theorem Es_repr (y x : J h) : (b h).repr (Es p h (b h y)) x =
    (if y.1 = (x.1.1, x.1.2 + 1) then v p (-x.1.2) * (1 - v p (2 * (h - x.1.2))) else 0) +
    if y.1 = (x.1.1 + 1, x.1.2) then v p (h - 2 * x.1.2 - x.1.1) else 0 := by
  obtain ⟨⟨a, k⟩, hk⟩ := y
  obtain ⟨⟨c, d⟩, hd⟩ := x
  rw [b_eq, Es_E' _ _ hk]
  simp only [Prod.mk.injEq] at hk hd ⊢
  cases k <;> cases a <;>
    simp only [map_add, map_smul, map_zero, Finsupp.add_apply, Finsupp.smul_apply, Finsupp.zero_apply, repr_E', smul_eq_mul, mul_ite, mul_one,
      mul_zero, Prod.mk.injEq]
  all_goals congr 1
  all_goals split_ifs with h1 h2 h2
  all_goals first
    | rfl
    | (exfalso; omega)
    | (obtain ⟨rfl, rfl⟩ := h1; rfl)
    | exact absurd h2.2 id

variable (p h) in
/-- `∏_{i<k} (1 − p^{2(h-i)})`. -/
def nA : ℕ → K
  | 0 => 1
  | k + 1 => nA k * (1 - v p (2 * (h - k)))

variable (p) in
/-- `∏_{i<n} p^i [i+1]`. -/
def nQ : ℕ → K
  | 0 => 1
  | n + 1 => nQ n * qn p (n + 1)

variable (p h) in
/-- The norms of the basis. -/
noncomputable def N (x : J h) : K := nA p h x.1.2 * Ring.inverse (nQ p x.1.2 * nQ p x.1.1)

section S

variable {S : Subring K} (hS : AtZero S p)
include hS

theorem one_qn (n : ℕ) : G2.One S p (qn p (n + 1)) := by
  rw [G2.One, qn_succ, add_sub_cancel_left, pow_two, mul_assoc]
  exact Sm.q_mul (S.mul_mem hS.mem (qn_mem hS n))

theorem one_nQ (n : ℕ) : G2.One S p (nQ p n) := by
  induction n with
  | zero => exact G2.One.one
  | succ n ih => exact ih.mul hS (one_qn hS n)

theorem one_nA (k : ℕ) (hk : k ≤ h) : G2.One S p (nA p h k) := by
  induction k with
  | zero => exact G2.One.one
  | succ k ih => exact (ih (by omega)).mul hS (one_v hS (by omega))

theorem one_N (x : J h) : G2.One S p (N p h x) := (one_nA hS _ x.2).mul hS (((one_nQ hS _).mul hS (one_nQ hS _)).inv hS).2

omit hS in
theorem qInt_eq (n : ℕ) : qInt p (n + 1) = v p (-n) * qn p (n + 1) := by
  rw [← pow_mul_qInt, pow_v, ← mul_assoc, v_mul]; simp [v]

theorem adj (x y : J h) : (b h).repr (G p h (b h x)) y * N p h y = (b h).repr (Es p h (b h y)) x * N p h x := by
  rw [G_repr, Es_repr]
  obtain ⟨⟨a, k⟩, hk⟩ := x
  obtain ⟨⟨c, d⟩, hd⟩ := y
  have hi : ∀ n, qn p (n + 1) * Ring.inverse (qn p (n + 1)) = 1 := fun n => Ring.mul_inverse_cancel _ ((one_qn hS n).inv hS).1
  by_cases h1 : (c, d) = (a, k + 1)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h1
    have h2 : ¬((c, k + 1) = (c + 1, k)) := by simp
    simp only [h2, if_true, if_false, add_zero]
    simp only [N, nA, nQ, qInt_eq, Ring.mul_inverse_rev]
    linear_combination (v p (-k) * nA p h k * (1 - v p (2 * (h - k))) * Ring.inverse (nQ p k) * Ring.inverse (nQ p c)) * hi k
  · by_cases h2 : (c, d) = (a + 1, k)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h2
      simp only [h1, if_true, if_false, zero_add]
      simp only [N, nQ, qInt_eq, Ring.mul_inverse_rev]
      have h3 : v p (h - 2 * d - a) = v p (h - 2 * d) * v p (-a) := by rw [v_mul]; congr 1
      rw [h3]
      linear_combination (v p (h - 2 * d) * v p (-a) * nA p h d * Ring.inverse (nQ p d) * Ring.inverse (nQ p a)) * hi a
    · simp only [h1, h2, if_false, add_zero, zero_mul]

end S

/-! ### The data -/

/-- The string length `max(k, a + 2k − h)`. -/
def eps (x : J h) : ℕ := max x.1.2 (x.1.1 + 2 * x.1.2 - h)

/-- The rule: raise `k` if `a + k < h`, otherwise raise `a`. -/
def R (x : J h) : J h := if H : x.1.1 + x.1.2 < h then ⟨(x.1.1, x.1.2 + 1), by simp only; omega⟩ else ⟨(x.1.1 + 1, x.1.2), x.2⟩

theorem R_cases (x : J h) : (x.1.1 + x.1.2 < h ∧ (R x).1 = (x.1.1, x.1.2 + 1)) ∨ (h ≤ x.1.1 + x.1.2 ∧ (R x).1 = (x.1.1 + 1, x.1.2)) := by
  unfold R; split_ifs with H
  · exact .inl ⟨H, rfl⟩
  · exact .inr ⟨by omega, rfl⟩

theorem Es_cases (y x : J h) :
    (y.1 = (x.1.1, x.1.2 + 1) ∧ (b h).repr (Es p h (b h y)) x = v p (-x.1.2) * (1 - v p (2 * (h - x.1.2)))) ∨
    (y.1 = (x.1.1 + 1, x.1.2) ∧ (b h).repr (Es p h (b h y)) x = v p (h - 2 * x.1.2 - x.1.1)) ∨
    ((y.1 ≠ (x.1.1, x.1.2 + 1) ∧ y.1 ≠ (x.1.1 + 1, x.1.2)) ∧ (b h).repr (Es p h (b h y)) x = 0) := by
  rw [Es_repr]
  by_cases h1 : y.1 = (x.1.1, x.1.2 + 1)
  · left; refine ⟨h1, ?_⟩
    rw [if_pos h1, h1, if_neg (by simp), add_zero]
  · by_cases h2 : y.1 = (x.1.1 + 1, x.1.2)
    · right; left; refine ⟨h2, ?_⟩
      rw [if_neg h1, if_pos h2, zero_add]
    · right; right; exact ⟨⟨h1, h2⟩, by rw [if_neg h1, if_neg h2, zero_add]⟩

/-- The entries of `E*`, multiplied by `p^{ε y}`, lie in `pS`. -/
theorem Es_sm {S : Subring K} (hS : AtZero S p) (y d : J h) : Sm S p ((p : K) ^ eps y * (b h).repr (Es p h (b h y)) d) := by
  have hy := y.2
  rw [pow_v]
  rcases Es_cases (p := p) y d with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h2]
  · rw [h1] at hy
    simp only at hy
    rw [← mul_assoc, v_mul]
    refine Sm.mul_right (v_sm hS ?_) (G2.One.mem hS (one_v hS (by omega)))
    simp only [eps, h1]; omega
  · rw [v_mul]
    refine v_sm hS ?_
    simp only [eps, h1]; omega
  · rw [mul_zero]; exact Sm.zero

/-- **The tensor product rule.** -/
theorem data {S : Subring K} (hS : AtZero S p) :
    StringData S p (b h) (N p h) (G p h) (Es p h) eps R (fun x => x.1.1 + x.1.2) 1 (fun n => n) := by
  have hE := Es_repr (p := p) (h := h)
  refine ⟨one_N hS, adj hS, fun _ => rfl, fun μ ν h => by omega, fun y d hd => ?_, fun x => ?_, fun x => ?_, fun x y hxy => ?_, fun y hy => ?_,
    fun y d => (Es_sm hS y d).mem hS, fun y d _ => Es_sm hS y d, fun z => .inl ?_⟩
  · rw [hE] at hd
    obtain ⟨⟨a, k⟩, hk⟩ := y
    obtain ⟨⟨c, d⟩, hd'⟩ := d
    simp only [Prod.mk.injEq] at hd ⊢
    by_contra h1
    exact hd (by rw [if_neg (by omega), if_neg (by omega), add_zero])
  · rcases R_cases x with ⟨_, h2⟩ | ⟨_, h2⟩ <;> rw [h2] <;> simp only <;> omega
  · have := x.2
    rcases R_cases x with ⟨_, h2⟩ | ⟨_, h2⟩ <;> simp only [eps, h2] <;> omega
  · have h3 := congrArg Subtype.val hxy
    obtain ⟨⟨a, k⟩, hk⟩ := x
    obtain ⟨⟨c, d⟩, hd'⟩ := y
    rcases R_cases ⟨(a, k), hk⟩ with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases R_cases ⟨(c, d), hd'⟩ with ⟨h4, h5⟩ | ⟨h4, h5⟩ <;>
      rw [h2, h5, Prod.mk.injEq] at h3 <;> simp only at h1 h4 h3 hk hd' <;> simp only [Subtype.mk.injEq, Prod.mk.injEq] <;> omega
  · obtain ⟨⟨a, k⟩, hk⟩ := y
    simp only [eps] at hy hk
    by_cases h1 : 1 ≤ k ∧ a + k ≤ h
    · refine ⟨⟨(a, k - 1), by simp only; omega⟩, Subtype.ext ?_⟩
      rcases R_cases (h := h) ⟨(a, k - 1), by simp only; omega⟩ with ⟨h2, h3⟩ | ⟨h2, h3⟩ <;> simp only at h2 h3 <;>
        rw [h3, Prod.mk.injEq] <;> omega
    · refine ⟨⟨(a - 1, k), hk⟩, Subtype.ext ?_⟩
      rcases R_cases (h := h) ⟨(a - 1, k), hk⟩ with ⟨h2, h3⟩ | ⟨h2, h3⟩ <;> simp only at h2 h3 <;>
        rw [h3, Prod.mk.injEq] <;> omega
  · obtain ⟨⟨a, k⟩, hk⟩ := z
    have key : ∀ d, (d = ⟨(a, k), hk⟩ → Sm S p ((p : K) ^ eps (h := h) ⟨(a, k), hk⟩ * (b h).repr (Es p h (b h (R ⟨(a, k), hk⟩))) d - 1)) ∧
        (p : K) ^ eps (h := h) ⟨(a, k), hk⟩ * (b h).repr (Es p h (b h (R ⟨(a, k), hk⟩))) d ∈ S ∧ (d ≠ ⟨(a, k), hk⟩ → eps d = eps (h := h) ⟨(a, k), hk⟩ →
          Sm S p ((p : K) ^ eps (h := h) ⟨(a, k), hk⟩ * (b h).repr (Es p h (b h (R ⟨(a, k), hk⟩))) d)) := by
      rintro ⟨⟨c, d⟩, hd⟩
      rw [pow_v]
      simp only [eps, ne_eq, Subtype.mk.injEq, Prod.mk.injEq]
      simp only at hk hd
      rcases Es_cases (p := p) (R ⟨(a, k), hk⟩) ⟨(c, d), hd⟩ with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h2] <;>
        rcases R_cases (h := h) ⟨(a, k), hk⟩ with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · rw [h4, Prod.mk.injEq] at h1
        simp only at h1 h3 ⊢
        obtain ⟨rfl, h1⟩ := h1
        obtain rfl : k = d := by omega
        have h5 : v p ((max k (a + 2 * k - h) : ℕ) : ℤ) * (v p (-k) * (1 - v p (2 * (h - k)))) = 1 - v p (2 * (h - k)) := by
          rw [← mul_assoc, v_mul, show ((max k (a + 2 * k - h) : ℕ) : ℤ) + -k = 0 by omega, v_zero, one_mul]
        rw [h5]
        have h6 := one_v (n := 2 * (h - k)) hS (by omega)
        exact ⟨fun _ => h6, h6.mem hS, fun h => absurd ⟨rfl, rfl⟩ h⟩
      · rw [h4, Prod.mk.injEq] at h1
        simp only at h1 h3 ⊢
        rw [← mul_assoc, v_mul]
        have h6 := Sm.mul_right (v_sm (n := ((max k (a + 2 * k - h) : ℕ) : ℤ) + -d) hS (by omega)) ((one_v (n := 2 * (h - d)) hS (by omega)).mem hS)
        exact ⟨fun h => by omega, h6.mem hS, fun _ _ => h6⟩
      · rw [h4, Prod.mk.injEq] at h1
        simp only at h1 h3 ⊢
        rw [v_mul]
        exact ⟨fun h => by omega, v_mem hS (by omega), fun _ h => by omega⟩
      · rw [h4, Prod.mk.injEq] at h1
        simp only at h1 h3 ⊢
        obtain ⟨h0, rfl⟩ := h1
        obtain rfl : a = c := by omega
        rw [v_mul, show ((max k (a + 2 * k - h) : ℕ) : ℤ) + (h - 2 * k - a) = 0 by omega, v_zero, sub_self]
        exact ⟨fun _ => Sm.zero, S.one_mem, fun h => absurd ⟨rfl, rfl⟩ h⟩
      all_goals
        rw [h4] at h1
        simp only [ne_eq, Prod.mk.injEq] at h1 h3 ⊢
        rw [mul_zero]
        exact ⟨fun h5 => by omega, S.zero_mem, fun _ _ => Sm.zero⟩
    exact ⟨fun d => (key d).2.1, fun d hd hd' => (key d).2.2 hd hd', (key _).1 rfl⟩

/-- Kashiwara's operators exist on `V h`. -/
theorem strings {S : Subring K} (hS : AtZero S p) : ∃ f e, Strings p (G p h) (Es p h) f e := by
  refine exists_strings_of_nil (isUnit_qInt hS) comm fun x => ⟨((b h).repr x).support.sup (fun y => y.1.1 + y.1.2) + 1, ?_⟩
  refine (data hS).E_nil _ x fun c hc => ?_
  have := Finset.le_sup (f := fun y : J h => y.1.1 + y.1.2) (Finsupp.mem_support_iff.2 hc)
  simp only at this; omega

end Two

end QuantumWeight.PBWCrystal
