import MathlibExt.PBWCrystal.StarMap

/-!
# Right multiplication keeps the crystal lattice and the crystal basis

Let `B` be a basis of `U_q^-` whose `S`-span is `L(∞)` and whose classes modulo `q` are `B(∞)`. We show that `f̃_i*`, the string operator of right multiplication by `F_i`, maps `L(∞)` and
`B(∞)` into themselves. The hypotheses are listed in `StarCrystal`: `f̃_i` permutes `B`, the other operators `f̃_j` permute `B` modulo `q` and
commute with `f̃_i*` and `ẽ_i*`, and every element of `B` is reached in this way.

**Theorem** (`StarCrystal.fs_lead`). For every `c` there is a `c'` with `f̃_i* B_c ≡ B_{c'}` modulo `q`.

*Proof.* Let `L_n` be the part of the lattice of height `n`. First, `ẽ* L_n ⊂ L_{n-1}` and `f̃* L_n ⊂ L_{n+1}`, by induction on `n`. If `B_c ≡ f̃_j B_{c'}`, use that `f̃_j` commutes with
`f̃*` and `ẽ*`. Otherwise `B_c = F^{(a)} y` with `a > 0` and `y ∈ ker E`. Then `y = Σ_k D^{(k)} w_k` with `w_k ∈ ker E ∩ ker E*` (`dec`), and `w_k` lies in the lattice, since up to a
unit it is `(ẽ*)^k` of a vector of the lattice. The tensor product rule gives `ẽ* B_c` and `f̃* B_c` as combinations of the vectors `F^{(a')} D^{(k')} w_k`, and
`D^{(k')} w_k = P₀ (f̃*)^{k'} w_k`, where `P₀` is the projection to `ker E`. All but one of these lie in the lattice by induction, and the last has a coefficient in `qS`.
Nakayama's lemma gives the claim.

Second, `B_c` has a string length for `*`: `P*_j B_c ≡ δ_{j,k} B_c` for one `k` (`pure`). This is clear for `B_c ≡ f̃_j B_{c'}`. For `B_c = F^{(a)} y` it follows for `y` that `y ≡ D^{(k)} w_k` with
one `k`, and the tensor product rule gives the claim for `B_c`, as well as the element `B_{c'}`. ∎

-- Ref: Kashiwara, Duke Math. J. 63 (1991), §5; Duke Math. J. 71 (1993), 839–858, Theorem 2.1.1 (`B(∞)* = B(∞)`), proved there by means of a global basis
-/

namespace QuantumWeight.PBWCrystal

open Submodule UqSl2Mod G2 StarOps

variable {K : Type*} [CommRing K] {S : Subring K} {q p : Kˣ} {U : Type*} [AddCommGroup U] [Module K U]

/-- **Nakayama**, in the form used here. -/
theorem nak (hS : AtZero S q) {s : Set U} (hs : s.Finite) {N : Submodule S U}
    (h : ∀ x ∈ s, ∃ y ∈ N, ∃ z ∈ span S s, x = y + (q : K) • z) : span S s ≤ N := by
  let Q : S := ⟨q, hS.mem⟩
  have hJ : Ideal.span {Q} ≤ (⊥ : Ideal S).jacobson := by
    rw [Ideal.span_singleton_le_iff_mem, Ideal.mem_jacobson_bot]
    intro y
    obtain ⟨b, hb, h1⟩ := hS.inv y y.2
    refine isUnit_of_mul_eq_one _ ⟨b, hb⟩ (Subtype.ext ?_)
    simp only [Q, Subring.coe_mul, Subring.coe_add, Subring.coe_one]
    linear_combination h1
  refine le_of_le_smul_of_le_jacobson_bot (fg_span hs) hJ ?_
  rw [span_le]
  intro x hx
  obtain ⟨y, hy, z, hz, rfl⟩ := h x hx
  exact add_mem (mem_sup_left hy) (mem_sup_right (smul_mem_smul (r := Q) (Ideal.mem_span_singleton_self Q) hz))

/-- If `ẽ^m y = 0` then `E^m y = 0`. -/
theorem Strings.E_pow_zero {F E f e : Module.End K U} (H : Strings p F E f e) (hu : ∀ n, IsUnit (qInt p (n + 1))) {m : ℕ} {y : U}
    (hy : (e ^ m) y = 0) : (E ^ m) y = 0 := by
  obtain ⟨n, hn⟩ := H.sum_Pr y
  have h1 : ∑ k ∈ Finset.range m, Pr f e k y = y := by
    conv_rhs => rw [← hn (n + m) (by omega)]
    refine Finset.sum_subset (Finset.range_subset_range.2 (by omega)) fun k _ hk => ?_
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le (show m ≤ k by simpa using hk)
    rw [Pr, Module.End.mul_apply, add_comm m i, pow_add e, Module.End.mul_apply (e ^ i), hy, map_zero, map_zero]
  rw [← h1, map_sum]
  refine Finset.sum_eq_zero fun k hk => ?_
  refine H.ext (g := E ^ m * Pr f e k) (h := 0) (fun j u h => ?_) y
  rw [Module.End.mul_apply, H.Pr_dp _ _ h]
  split_ifs with hj
  · subst hj
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_lt (Finset.mem_range.1 hk)
    rw [show j + i + 1 = i + (j + 1) by omega, pow_add, Module.End.mul_apply, E_pow_dp_lt hu H.comm j h, map_zero]; rfl
  · simp

/-- The converse of `cong_of`. -/
theorem cong_coord {J : Type*} [DecidableEq J] {b : Module.Basis J K U} {x y : U} (h : Cong p (latt S b) x y) (c : J) : Sm S p (b.repr x c - b.repr y c) := by
  obtain ⟨z, hz, rfl⟩ := h
  exact ⟨b.repr z c, repr_mem hz c, by simp⟩

/-- The hypotheses on the basis `B` and the operators. -/
structure StarCrystal {J : Type*} (S : Subring K) (q p : Kˣ) (F G E Es Kw f e fs es f2 : Module.End K U) (B : J → U) (ht : J → ℕ) (hz : J → ℤ)
    (up R : J → J) : Prop where
  hS : AtZero S q
  hSp : AtZero S p
  sm : ∀ a, Sm S p a → Sm S q a
  ops : StarOps p F G E Es Kw
  str : Strings p F E f e
  strs : Strings p G Es fs es
  fin : ∀ n, {c | ht c = n}.Finite
  K_B : ∀ c, Kw (B c) = v p (hz c) • B c
  nilD : ∀ t, E t = 0 → ∃ N, (DD F G Kw ^ N) t = 0
  f_B : ∀ c, f (B c) = B (up c)
  ht_up : ∀ c, ht (up c) = ht c + 1
  split : ∀ c, E (B c) = 0 ∨ ∃ c', c = up c'
  fs_f2 : ∀ x, fs (f2 x) = f2 (fs x)
  es_f2 : ∀ x, es (f2 x) = f2 (es x)
  f2_B : ∀ c, Cong q (Lh S B ht (ht c + 1)) (f2 (B c)) (B (R c))
  ht_R : ∀ c, ht (R c) = ht c + 1
  gen : ∀ c, E (B c) = 0 → (∃ c', c = R c') ∨ (ht c = 0 ∧ Es (B c) = 0 ∧ fs (B c) = B (up c))

namespace StarCrystal

variable {J : Type*} {F G E Es Kw f e fs es f2 : Module.End K U} {B : J → U} {ht : J → ℕ} {hz : J → ℤ} {up R : J → J}
  (A : StarCrystal S q p F G E Es Kw f e fs es f2 B ht hz up R)
include A

theorem hu (n : ℕ) : IsUnit (qInt p (n + 1)) := isUnit_qInt A.hSp n

theorem f_mem {n : ℕ} {x : U} (hx : x ∈ Lh S B ht n) : f x ∈ Lh S B ht (n + 1) := by
  refine map_span f ?_ x hx
  rintro _ ⟨c, rfl, rfl⟩
  rw [A.f_B, ← A.ht_up]; exact B_mem_Lh S B ht _

theorem f2_mem {n : ℕ} {x : U} (hx : x ∈ Lh S B ht n) : f2 x ∈ Lh S B ht (n + 1) := by
  refine map_span f2 ?_ x hx
  rintro _ ⟨c, rfl, rfl⟩
  exact (A.f2_B c).mem A.hS (A.ht_R c ▸ B_mem_Lh S B ht _)

theorem f_pow_mem {n : ℕ} {x : U} (hx : x ∈ Lh S B ht n) (a : ℕ) : (f ^ a) x ∈ Lh S B ht (n + a) := by
  induction a with
  | zero => simpa using hx
  | succ a ih => rw [pow_succ', Module.End.mul_apply]; exact A.f_mem ih

theorem dpF_eq {x : U} (h : E x = 0) (a : ℕ) : dp p F a x = (f ^ a) x := by
  have := A.str.f_pow a 0 h
  rw [dp_zero, Module.End.one_apply, zero_add] at this; exact this.symm

theorem dpF_mem {n : ℕ} {x : U} (hx : x ∈ Lh S B ht n) (h : E x = 0) (a : ℕ) : dp p F a x ∈ Lh S B ht (n + a) := by
  rw [A.dpF_eq h]; exact A.f_pow_mem hx a

/-- The projection to `ker E`. -/
theorem P0_mem {n : ℕ} {x : U} (hx : x ∈ Lh S B ht n) : (1 - f * e) x ∈ Lh S B ht n := by
  refine map_span (1 - f * e) ?_ x hx
  rintro _ ⟨c, rfl, rfl⟩
  rw [LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply]
  rcases A.split c with h | ⟨c', rfl⟩
  · rw [A.str.e_zero _ h, map_zero, sub_zero]; exact B_mem_Lh S B ht c
  · rw [← A.f_B, A.str.e_f, sub_self]; exact zero_mem _

theorem P0_ker {x : U} (h : E x = 0) : (1 - f * e) x = x := by
  rw [LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply, A.str.e_zero _ h, map_zero, sub_zero]

theorem P0_F (x : U) : (1 - f * e) (F x) = 0 := by
  refine A.str.ext (g := (1 - f * e) * F) (h := 0) (fun k u h => ?_) x
  rw [Module.End.mul_apply, ← step A.hu k u, map_smul, LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply, A.str.e_dp _ _ h,
    A.str.f_dp _ _ h, sub_self, smul_zero]; rfl

theorem P0_P0 (x : U) : (1 - f * e) ((1 - f * e) x) = (1 - f * e) x := by
  simp only [LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply, map_sub, A.str.e_f]; abel

/-- Every `B_c` is `F^{(a)} B_{c₀}` with `E B_{c₀} = 0`. -/
theorem top (c : J) : ∃ (a : ℕ) (c₀ : J), E (B c₀) = 0 ∧ ht c = ht c₀ + a ∧ B c = dp p F a (B c₀) ∧ (a = 0 → c = c₀) := by
  induction hn : ht c generalizing c with
  | zero =>
    rcases A.split c with h | ⟨c', rfl⟩
    · exact ⟨0, c, h, by omega, by simp, fun _ => rfl⟩
    · rw [A.ht_up] at hn; omega
  | succ n ih =>
    rcases A.split c with h | ⟨c', rfl⟩
    · exact ⟨0, c, h, by omega, by simp, fun _ => rfl⟩
    · rw [A.ht_up] at hn
      obtain ⟨a, c₀, h1, h2, h3, -⟩ := ih c' (by omega)
      exact ⟨a + 1, c₀, h1, by omega, by rw [← A.f_B, h3, A.str.f_dp _ _ h1], by simp⟩

/-! ### Vectors of `ker E ∩ ker E*` -/

/-- `D^{(j)} w = P₀ (f̃*)^j w`. -/
theorem dpD_eq {n : ℤ} {w : U} (hw : Wt (p := p) E Kw n w) (h0 : Es w = 0) (j : ℕ) :
    dp p (DD F G Kw) j w = (1 - f * e) ((fs ^ j) w) := by
  have h1 := A.strs.f_pow j 0 h0
  rw [dp_zero, Module.End.one_apply, zero_add] at h1
  have h2 : ∃ z, (G ^ j) w = (DD F G Kw ^ j) w + F z := by
    induction j with
    | zero => exact ⟨0, by simp⟩
    | succ j ih =>
      obtain ⟨z, hz⟩ := ih (by
        have h1 := A.strs.f_pow j 0 h0
        rwa [dp_zero, Module.End.one_apply, zero_add] at h1)
      refine ⟨Kw ((DD F G Kw ^ j) w) + G z, ?_⟩
      rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, hz, map_add, A.ops.F_G, DD_apply, map_add]; abel
  obtain ⟨z, hz⟩ := h2
  rw [h1, dp, dp, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, hz, map_add, A.P0_F, add_zero, A.P0_ker (Wt.D_pow A.ops hw j).1]

omit A in
theorem fs_pow_mem {m : ℕ} {x : U} (hx : x ∈ Lh S B ht m) (j : ℕ) (h : ∀ i < j, ∀ x ∈ Lh S B ht (m + i), fs x ∈ Lh S B ht (m + i + 1)) :
    (fs ^ j) x ∈ Lh S B ht (m + j) := by
  induction j with
  | zero => simpa using hx
  | succ j ih => rw [pow_succ', Module.End.mul_apply]; exact h j (by omega) _ (ih fun i hi => h i (by omega))

theorem dpD_mem {n : ℤ} {w : U} (hw : Wt (p := p) E Kw n w) (h0 : Es w = 0) {m : ℕ} (hx : w ∈ Lh S B ht m) (j : ℕ)
    (h : ∀ i < j, ∀ x ∈ Lh S B ht (m + i), fs x ∈ Lh S B ht (m + i + 1)) : dp p (DD F G Kw) j w ∈ Lh S B ht (m + j) := by
  rw [A.dpD_eq hw h0]; exact A.P0_mem (fs_pow_mem hx j h)

theorem fd_mem {n : ℤ} {w : U} (hw : Wt (p := p) E Kw n w) (h0 : Es w = 0) {m : ℕ} (hx : w ∈ Lh S B ht m) (a j : ℕ)
    (h : ∀ i < j, ∀ x ∈ Lh S B ht (m + i), fs x ∈ Lh S B ht (m + i + 1)) : dp p F a (dp p (DD F G Kw) j w) ∈ Lh S B ht (m + (a + j)) := by
  have := A.dpF_mem (A.dpD_mem hw h0 hx j h) (Wt.dpD A.ops A.hu hw j).1 a
  rwa [show m + (a + j) = m + j + a by omega]

/-- `(E*)^M D^{(M)} w` is a unit times `w`. -/
theorem Es_pow_dpD {h : ℕ} {w : U} (hw : Wt (p := p) E Kw h w) (h0 : Es w = 0) (M : ℕ) :
    (Es ^ M) (dp p (DD F G Kw) M w) = (((∏ i ∈ Finset.range M, p⁻¹ ^ i : Kˣ) : K) * Two.nA p h M) • w := by
  induction M with
  | zero => simp [Two.nA]
  | succ M ih =>
    rw [pow_succ, Module.End.mul_apply, Es_dpD A.ops A.hu hw h0, map_smul, ih, smul_smul, Finset.prod_range_succ, Two.nA]
    congr 1
    have : v p (-(M : ℤ)) = ((p⁻¹ ^ M : Kˣ) : K) := by simp [v]
    rw [this]; push_cast; ring

/-- `ẽ*` maps `L_n` to `L_{n-1}`. -/
def IE (_ : StarCrystal S q p F G E Es Kw f e fs es f2 B ht hz up R) (n : ℕ) : Prop :=
  ∀ x ∈ Lh S B ht n, (n = 0 → es x = 0) ∧ ∀ m, n = m + 1 → es x ∈ Lh S B ht m

/-- `f̃*` maps `L_n` to `L_{n+1}`. -/
def IF (_ : StarCrystal S q p F G E Es Kw f e fs es f2 B ht hz up R) (n : ℕ) : Prop := ∀ x ∈ Lh S B ht n, fs x ∈ Lh S B ht (n + 1)

theorem es_pow_mem {n : ℕ} (hE : ∀ m ≤ n, A.IE m) {x : U} (hx : x ∈ Lh S B ht n) (M : ℕ) (hM : M ≤ n) : (es ^ M) x ∈ Lh S B ht (n - M) := by
  induction M with
  | zero => simpa using hx
  | succ M ih => rw [pow_succ', Module.End.mul_apply]; exact (hE (n - M) (by omega) _ (ih (by omega))).2 _ (by omega)

theorem es_pow_zero {n : ℕ} (hE : ∀ m ≤ n, A.IE m) {x : U} (hx : x ∈ Lh S B ht n) : (es ^ (n + 1)) x = 0 := by
  rw [pow_succ', Module.End.mul_apply]
  have := A.es_pow_mem hE hx n le_rfl
  rw [Nat.sub_self] at this
  exact (hE 0 (by omega) _ this).1 rfl

/-- What is known about the components `w_k` of a vector of `ker E` of height `n` and weight `z`. -/
def Cp (_ : StarCrystal S q p F G E Es Kw f e fs es f2 B ht hz up R) (n : ℕ) (k : ℕ) (w : U) : Prop :=
  w = 0 ∨ ∃ h : ℕ, k ≤ h ∧ Wt (p := p) E Kw h w ∧ Es w = 0 ∧ w ∈ Lh S B ht (n - k)

/-- **The decomposition** `y = Σ_k D^{(k)} w_k` of a vector of `ker E`. -/
theorem dec_aux {n : ℕ} (hE : ∀ m ≤ n, A.IE m) (hF : ∀ m < n, A.IF m) {z : ℤ} (M : ℕ) : M ≤ n + 1 → ∀ y ∈ Lh S B ht n, Wt (p := p) E Kw z y →
    (Es ^ M) y = 0 → ∃ w : ℕ → U, y = ∑ k ∈ Finset.range M, dp p (DD F G Kw) k (w k) ∧ ∀ k < M, A.Cp n k (w k) := by
  induction M with
  | zero => intro _ y _ _ h; exact ⟨fun _ => 0, by simpa using h, by simp⟩
  | succ M ih =>
    intro hM y hy hz h
    have ext : ∀ x w', y = x + dp p (DD F G Kw) M w' → A.Cp n M w' → x ∈ Lh S B ht n → Wt (p := p) E Kw z x → (Es ^ M) x = 0 →
        ∃ w : ℕ → U, y = ∑ k ∈ Finset.range (M + 1), dp p (DD F G Kw) k (w k) ∧ ∀ k < M + 1, A.Cp n k (w k) := by
      intro x w' h1 h2 h3 h4 h5
      obtain ⟨w, h6, h7⟩ := ih (by omega) x h3 h4 h5
      refine ⟨fun k => if k = M then w' else w k, ?_, fun k hk => ?_⟩
      · rw [Finset.sum_range_succ]
        simp only [if_true]
        rw [h1]
        conv_lhs => rw [h6]
        congr 1
        exact Finset.sum_congr rfl fun k hk => by rw [if_neg (Finset.mem_range.1 hk).ne]
      · dsimp only
        split_ifs with h8
        · subst h8; exact h2
        · exact h7 k (by omega)
    have ht0 : Es ((Es ^ M) y) = 0 := by rw [← Module.End.mul_apply, ← pow_succ', h]
    have ht1 := Wt.Es_pow A.ops hz M
    by_cases hlt : z + 2 * M < M
    · obtain ⟨N, hN⟩ := A.nilD y hz.1
      have h1 := no_long A.ops A.hSp N (h := z + 2 * M) (j := M) (t := y) (by rwa [show z + 2 * (M : ℤ) - 2 * M = z by ring]) hN h hlt
      exact ext y 0 (by simp) (.inl rfl) hy hz h1
    · obtain ⟨H, hH⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ z + 2 * M by omega)
      let c : Kˣ := ∏ i ∈ Finset.range M, p⁻¹ ^ i
      have h1 : (Es ^ M) y = (c : K) • (es ^ M) y := A.strs.E_pow_top A.hu M h
      have h2 : (es ^ M) y = ((c⁻¹ : Kˣ) : K) • (Es ^ M) y := by rw [h1, smul_smul, Units.inv_mul, one_smul]
      obtain ⟨u1, u2⟩ := (Two.one_nA A.hSp M (by omega : M ≤ H)).inv A.hSp
      let w := Ring.inverse (Two.nA p H M) • (es ^ M) y
      have w1 : Wt (p := p) E Kw H w := by
        have := (ht1.smul ((c⁻¹ : Kˣ) : K)).smul (Ring.inverse (Two.nA p H M))
        rw [← h2, hH] at this; exact this
      have w2 : Es w = 0 := by simp only [w]; rw [map_smul, h2, map_smul, ht0, smul_zero, smul_zero]
      have w3 : w ∈ Lh S B ht (n - M) := smul_mem' _ (u2.mem A.hSp) (A.es_pow_mem hE hy M (by omega))
      have w4 : (Es ^ M) (dp p (DD F G Kw) M w) = (Es ^ M) y := by
        rw [A.Es_pow_dpD w1 w2, h1]
        simp only [w, smul_smul]
        rw [mul_assoc, Ring.mul_inverse_cancel _ u1, mul_one]
      have w5 := A.dpD_mem w1 w2 w3 M fun i hi => hF (n - M + i) (by omega)
      rw [show n - M + M = n by omega] at w5
      have w6 := Wt.dpD A.ops A.hu w1 M
      rw [← hH, show z + 2 * (M : ℤ) - 2 * M = z by ring] at w6
      exact ext (y - dp p (DD F G Kw) M w) w (by abel) (.inr ⟨H, by omega, w1, w2, w3⟩) (sub_mem hy w5) (hz.sub w6) (by rw [map_sub, w4, sub_self])

theorem dec {n : ℕ} (hE : ∀ m ≤ n, A.IE m) (hF : ∀ m < n, A.IF m) {c : J} (hc : ht c = n) (h0 : E (B c) = 0) :
    ∃ w : ℕ → U, B c = ∑ k ∈ Finset.range (n + 1), dp p (DD F G Kw) k (w k) ∧ ∀ k < n + 1, A.Cp n k (w k) := by
  have h1 : B c ∈ Lh S B ht n := hc ▸ B_mem_Lh S B ht c
  exact A.dec_aux hE hF (n + 1) le_rfl _ h1 ⟨h0, A.K_B c⟩ (A.strs.E_pow_zero A.hu (A.es_pow_zero hE h1))

/-! ### The tensor product rule in `U` -/

/-- `Φ` maps vectors with coordinates in `S` to the lattice. -/
theorem phi_mem {h : ℕ} {w : U} (hw : Wt (p := p) E Kw h w) (h0 : Es w = 0) {m T : ℕ} (hx : w ∈ Lh S B ht m) (hF : ∀ i < T, A.IF (m + i))
    {x : Two.V K h} (h1 : ∀ y, (Two.b h).repr x y ∈ S) (h2 : ∀ y, (Two.b h).repr x y ≠ 0 → y.1.1 + y.1.2 = T) :
    Phi p F G Kw h w x ∈ Lh S B ht (m + T) := by
  rw [← (Two.b h).linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
  refine sum_mem fun y hy => ?_
  rw [map_smul, Phi_b]
  have h3 := h2 y (Finsupp.mem_support_iff.1 hy)
  exact smul_mem' _ (h1 y) (h3 ▸ A.fd_mem hw h0 hx y.1.1 y.1.2 fun i hi => hF i (by omega))

theorem phi_small {h : ℕ} {w : U} (hw : Wt (p := p) E Kw h w) (h0 : Es w = 0) {m T : ℕ} (hx : w ∈ Lh S B ht m) (hF : ∀ i < T, A.IF (m + i))
    {x x' : Two.V K h} (h1 : ∀ y, Sm S p ((Two.b h).repr x y - (Two.b h).repr x' y))
    (h2 : ∀ y, (Two.b h).repr x y - (Two.b h).repr x' y ≠ 0 → y.1.1 + y.1.2 = T) :
    Cong q (Lh S B ht (m + T)) (Phi p F G Kw h w x) (Phi p F G Kw h w x') := by
  have h3 : ∀ y, (Two.b h).repr (((q⁻¹ : Kˣ) : K) • (x - x')) y = ((q⁻¹ : Kˣ) : K) * ((Two.b h).repr x y - (Two.b h).repr x' y) := fun y => by
    rw [map_smul, map_sub]; rfl
  refine ⟨Phi p F G Kw h w (((q⁻¹ : Kˣ) : K) • (x - x')), A.phi_mem hw h0 hx hF (fun y => ?_) (fun y hy => h2 y fun h4 => hy (by rw [h3, h4, mul_zero])), ?_⟩
  · obtain ⟨s, hs, h4⟩ := A.sm _ (h1 y)
    rw [h3, h4, Units.inv_mul_cancel_left]; exact hs
  · rw [map_smul, smul_smul, Units.mul_inv, one_smul, map_sub]; abel

/-- `ẽ*` on a component. -/
theorem es_comp {n₀ a m k : ℕ} (ha : a ≠ 0) (hn : n₀ + a = m + 1) (hF : ∀ i < m, A.IF i) (hk : k ≤ n₀) {w : U} (hw : A.Cp n₀ k w) :
    es (dp p F a (dp p (DD F G Kw) k w)) ∈ Lh S B ht m := by
  rcases hw with rfl | ⟨h, hh, w1, w2, w3⟩
  · simp
  · obtain ⟨f', e', H⟩ := Two.strings (h := h) A.hSp
    have D := Two.data (h := h) A.hSp
    have h1 := (H.intertwine A.strs (Phi_G A.ops A.hSp A.nilD w1 w2) (Phi_Es A.ops A.hSp A.nilD w1 w2)).2
    have h2 := Phi_b (p := p) (F := F) (G := G) (Kw := Kw) h w ⟨(a, k), hh⟩
    simp only at h2
    rw [← h2, ← h1]
    have h3 := A.phi_mem w1 w2 (T := a + k - 1) w3 (fun i hi => hF _ (by omega)) (x := e' (Two.b h ⟨(a, k), hh⟩)) (fun y => ?_) (fun y hy => ?_)
    · rwa [show n₀ - k + (a + k - 1) = m by omega] at h3
    · exact repr_mem (D.e_mem H A.hSp (B_mem_latt S _ _)) y
    · have := D.e_wt H A.hSp hy
      simp only at this; omega

/-- `f̃*` on a component, up to the multiples of `q`. -/
theorem fs_comp {n₀ a n k : ℕ} (ha : a ≠ 0) (hn : n₀ + a = n) (hF : ∀ i < n, A.IF i) (hk : k ≤ n₀) {w : U} (hw : A.Cp n₀ k w) {M : Submodule S U}
    (hM : ∀ x ∈ Lh S B ht n, (1 - f * e) (fs x) ∈ M) :
    ∃ y ∈ Lh S B ht (n + 1), ∃ z ∈ M, fs (dp p F a (dp p (DD F G Kw) k w)) = y + (q : K) • z := by
  rcases hw with rfl | ⟨h, hh, w1, w2, w3⟩
  · exact ⟨0, zero_mem _, 0, zero_mem _, by simp⟩
  · obtain ⟨f', e', H⟩ := Two.strings (h := h) A.hSp
    have D := Two.data (h := h) A.hSp
    have h1 := (H.intertwine A.strs (Phi_G A.ops A.hSp A.nilD w1 w2) (Phi_Es A.ops A.hSp A.nilD w1 w2)).1
    have h2 := Phi_b (p := p) (F := F) (G := G) (Kw := Kw) h w ⟨(a, k), hh⟩
    simp only at h2
    rw [← h2, ← h1, ← (Two.b h).linearCombination_repr (f' _), Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
    refine Finset.sum_induction _ (fun x => ∃ y ∈ Lh S B ht (n + 1), ∃ z ∈ M, x = y + (q : K) • z) ?_ ⟨0, zero_mem _, 0, zero_mem _, by simp⟩ ?_
    · rintro _ _ ⟨y, hy, z, hz, rfl⟩ ⟨y', hy', z', hz', rfl⟩
      exact ⟨y + y', add_mem hy hy', z + z', add_mem hz hz', by module⟩
    · intro y hy
      have h3 := D.f_wt H A.hSp _ y (Finsupp.mem_support_iff.1 hy)
      simp only at h3
      have h4 : (Two.b h).repr (f' (Two.b h ⟨(a, k), hh⟩)) y ∈ S := repr_mem (D.f_mem H A.hSp (B_mem_latt S _ _)) y
      rw [map_smul, Phi_b]
      by_cases hy0 : y.1.1 = 0
      · have h5 := cong_coord (D.f_lead H A.hSp ⟨(a, k), hh⟩) y
        have h6 : Two.R (h := h) ⟨(a, k), hh⟩ ≠ y := by
          rintro rfl
          rcases Two.R_cases (h := h) ⟨(a, k), hh⟩ with ⟨_, h6⟩ | ⟨_, h6⟩ <;> rw [h6] at hy0 <;> simp only at hy0 <;> omega
        rw [Module.Basis.repr_self, Finsupp.single_eq_of_ne h6.symm, sub_zero] at h5
        obtain ⟨s, hs, h7⟩ := A.sm _ h5
        refine ⟨0, zero_mem _, s • dp p (DD F G Kw) y.1.2 w, smul_mem' _ hs ?_, by rw [h7, hy0, zero_add, smul_smul]; simp⟩
        rw [A.dpD_eq w1 w2, show y.1.2 = (a + k) + 1 by omega, pow_succ', Module.End.mul_apply]
        have h8 := fs_pow_mem w3 (fs := fs) (a + k) fun i hi => hF _ (by omega)
        rw [show n₀ - k + (a + k) = n by omega] at h8
        exact hM _ h8
      · have h5 := A.fd_mem w1 w2 w3 y.1.1 y.1.2 fun i hi => hF _ (by omega)
        rw [show n₀ - k + (y.1.1 + y.1.2) = n + 1 by omega] at h5
        exact ⟨_, smul_mem' _ h4 h5, 0, zero_mem _, by simp⟩

omit A in
theorem mem_span_map (T : U →ₗ[K] U) {n : ℕ} {x : U} (hx : x ∈ Lh S B ht n) : T x ∈ span S ((fun c => T (B c)) '' {c | ht c = n}) :=
  map_span T (by rintro _ ⟨c, hc, rfl⟩; exact subset_span ⟨c, hc, rfl⟩) x hx

/-- **`f̃*` and `ẽ*` keep the lattice.** -/
theorem ie_if (n : ℕ) : A.IE n ∧ A.IF n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  -- the operator `ẽ*`
  have hE : A.IE n := by
    intro x hx
    refine ⟨fun hn => ?_, fun m hm => ?_⟩
    · subst hn
      refine (Submodule.mem_bot S).1 (map_span (L' := ⊥) es ?_ x hx)
      rintro _ ⟨c, hc, rfl⟩
      rw [Set.mem_setOf_eq] at hc
      rcases A.split c with h | ⟨c', rfl⟩
      · rcases A.gen c h with ⟨c', rfl⟩ | ⟨-, h1, -⟩
        · rw [A.ht_R] at hc; omega
        · rw [Submodule.mem_bot]; exact A.strs.e_zero _ h1
      · rw [A.ht_up] at hc; omega
    · subst hm
      refine nak A.hS ((A.fin (m + 1)).image fun c => es (B c)) ?_ (mem_span_map es hx)
      rintro _ ⟨c, hc, rfl⟩
      rw [Set.mem_setOf_eq] at hc
      obtain ⟨a, c₀, h1, h2, h3, h4⟩ := A.top c
      by_cases ha : a = 0
      · obtain rfl := h4 ha
        rcases A.gen c h1 with ⟨c', rfl⟩ | ⟨h, -⟩
        · rw [A.ht_R] at hc
          obtain ⟨z, hz, h5⟩ := A.f2_B c'
          rw [hc] at hz
          refine ⟨f2 (es (B c')), ?_, -es z, neg_mem (mem_span_map es hz), ?_⟩
          · have h6 := (ih (ht c') (by omega)).1 _ (B_mem_Lh S B ht c')
            cases m with
            | zero => rw [h6.1 (by omega), map_zero]; exact zero_mem _
            | succ m => exact A.f2_mem (h6.2 m (by omega))
          · rw [← A.es_f2, h5, map_add, map_smul]; module
        · omega
      · refine ⟨es (B c), ?_, 0, zero_mem _, by simp⟩
        obtain ⟨w, h5, h6⟩ := A.dec (n := ht c₀) (fun i hi => (ih i (by omega)).1) (fun i hi => (ih i (by omega)).2) rfl h1
        rw [h3, h5, map_sum, map_sum]
        exact sum_mem fun k hk => A.es_comp ha (by omega) (fun i hi => (ih i (by omega)).2) (by have := Finset.mem_range.1 hk; omega)
          (h6 k (Finset.mem_range.1 hk))
  refine ⟨hE, fun x hx => ?_⟩
  -- the operator `f̃*`
  let P := 1 - f * e
  let s : Set U := (fun c => fs (B c)) '' {c | ht c = n} ∪ (fun c => (P * fs) (B c)) '' {c | ht c = n}
  have hs1 : ∀ x ∈ Lh S B ht n, fs x ∈ span S s := fun x hx => span_mono Set.subset_union_left (mem_span_map fs hx)
  have hs2 : ∀ x ∈ Lh S B ht n, P (fs x) ∈ span S s := fun x hx => span_mono Set.subset_union_right (mem_span_map (P * fs) hx)
  have hs3 : ∀ x ∈ span S s, P x ∈ span S s := by
    refine map_span P ?_
    rintro _ (⟨c, hc, rfl⟩ | ⟨c, hc, rfl⟩)
    · exact subset_span (.inr ⟨c, hc, rfl⟩)
    · simp only [Module.End.mul_apply]; rw [A.P0_P0]; exact subset_span (.inr ⟨c, hc, rfl⟩)
  have key : ∀ c, ht c = n → ∃ y ∈ Lh S B ht (n + 1), ∃ z ∈ span S s, fs (B c) = y + (q : K) • z := by
    intro c hc
    obtain ⟨a, c₀, h1, h2, h3, h4⟩ := A.top c
    by_cases ha : a = 0
    · obtain rfl := h4 ha
      rcases A.gen c h1 with ⟨c', rfl⟩ | ⟨-, -, h⟩
      · rw [A.ht_R] at hc
        obtain ⟨z, hz, h5⟩ := A.f2_B c'
        rw [hc] at hz
        refine ⟨f2 (fs (B c')), ?_, -fs z, neg_mem (hs1 z hz), ?_⟩
        · have h6 := (ih (ht c') (by omega)).2 _ (B_mem_Lh S B ht c')
          rw [hc] at h6; exact A.f2_mem h6
        · rw [← A.fs_f2, h5, map_add, map_smul]; module
      · refine ⟨_, ?_, 0, zero_mem _, by rw [h, smul_zero, add_zero]⟩
        rw [← hc, ← A.ht_up]; exact B_mem_Lh S B ht _
    · obtain ⟨w, h5, h6⟩ := A.dec (n := ht c₀) (fun i hi => (ih i (by omega)).1) (fun i hi => (ih i (by omega)).2) rfl h1
      rw [h3, h5, map_sum, map_sum]
      refine Finset.sum_induction _ (fun x => ∃ y ∈ Lh S B ht (n + 1), ∃ z ∈ span S s, x = y + (q : K) • z) ?_ ⟨0, zero_mem _, 0, zero_mem _, by simp⟩ ?_
      · rintro _ _ ⟨y, hy, z, hz, rfl⟩ ⟨y', hy', z', hz', rfl⟩
        exact ⟨y + y', add_mem hy hy', z + z', add_mem hz hz', by module⟩
      · intro k hk
        exact A.fs_comp ha (by omega) (fun i hi => (ih i (by omega)).2) (by have := Finset.mem_range.1 hk; omega) (h6 k (Finset.mem_range.1 hk)) hs2
  refine nak A.hS (((A.fin n).image _).union ((A.fin n).image _)) ?_ (hs1 x hx)
  rintro _ (⟨c, hc, rfl⟩ | ⟨c, hc, rfl⟩)
  · exact key c hc
  · obtain ⟨y, hy, z, hz, h⟩ := key c hc
    refine ⟨P y, A.P0_mem hy, P z, hs3 z hz, ?_⟩
    simp only [Module.End.mul_apply]
    rw [h, map_add, map_smul]

/-! ### The crystal basis -/

theorem if_ (n : ℕ) : A.IF n := (A.ie_if n).2
theorem ie (n : ℕ) : A.IE n := (A.ie_if n).1

omit A in
theorem cong_sum {ι : Type*} {L : Submodule S U} {t : Finset ι} {x y : ι → U} (h : ∀ i ∈ t, Cong q L (x i) (y i)) :
    Cong q L (∑ i ∈ t, x i) (∑ i ∈ t, y i) := by
  choose! z hz h1 using h
  refine ⟨∑ i ∈ t, z i, sum_mem fun i hi => hz i hi, ?_⟩
  rw [Finset.smul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl h1

theorem Pr_mem (j : ℕ) {n : ℕ} {x : U} (hx : x ∈ Lh S B ht n) : Pr fs es j x ∈ Lh S B ht n := by
  rw [Pr, Module.End.mul_apply, Module.End.mul_apply]
  by_cases hj : j ≤ n
  · have h1 := A.es_pow_mem (fun m _ => A.ie m) hx j hj
    have h2 : (1 - fs * es) ((es ^ j) x) ∈ Lh S B ht (n - j) := by
      rw [LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply]
      refine sub_mem h1 ?_
      rcases Nat.eq_zero_or_pos (n - j) with h3 | h3
      · rw [(A.ie _ _ h1).1 h3, map_zero]; exact zero_mem _
      · have h4 := A.if_ _ _ ((A.ie _ _ h1).2 (n - j - 1) (by omega))
        rwa [show n - j - 1 + 1 = n - j by omega] at h4
    have h3 := fs_pow_mem h2 (fs := fs) j fun i _ => A.if_ _
    rwa [show n - j + j = n by omega] at h3
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_lt (not_le.1 hj)
    rw [show n + i + 1 = i + (n + 1) by omega, pow_add es, Module.End.mul_apply (es ^ i), A.es_pow_zero (fun m _ => A.ie m) hx, map_zero, map_zero, map_zero]
    exact zero_mem _

/-- Each component `F^{(a)} D^{(k)} w` has one string length for `*`. -/
theorem Pr_comp {n₀ k : ℕ} (hk : k ≤ n₀) {w : U} (hw : A.Cp n₀ k w) (a : ℕ) : ∃ ε : ℕ, (a = 0 → ε = k) ∧ ∀ j,
    Cong q (Lh S B ht (n₀ + a)) (Pr fs es j (dp p F a (dp p (DD F G Kw) k w))) (if j = ε then dp p F a (dp p (DD F G Kw) k w) else 0) := by
  rcases hw with rfl | ⟨h, hh, w1, w2, w3⟩
  · exact ⟨k, fun _ => rfl, fun j => by simpa using Cong.refl _ _⟩
  · obtain ⟨f', e', H⟩ := Two.strings (h := h) A.hSp
    have D := Two.data (h := h) A.hSp
    obtain ⟨hf, he⟩ := H.intertwine A.strs (Phi_G A.ops A.hSp A.nilD w1 w2) (Phi_Es A.ops A.hSp A.nilD w1 w2)
    have h2 := Phi_b (p := p) (F := F) (G := G) (Kw := Kw) h w ⟨(a, k), hh⟩
    simp only at h2
    refine ⟨Two.eps (h := h) ⟨(a, k), hh⟩, fun ha => by simp only [Two.eps]; omega, fun j => ?_⟩
    have hfp : ∀ (j : ℕ) x, Phi p F G Kw h w ((f' ^ j) x) = (fs ^ j) (Phi p F G Kw h w x) := fun j => by
      induction j with
      | zero => simp
      | succ j ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, hf]
    have hep : ∀ (j : ℕ) x, Phi p F G Kw h w ((e' ^ j) x) = (es ^ j) (Phi p F G Kw h w x) := fun j => by
      induction j with
      | zero => simp
      | succ j ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, he]
    have h3 : Pr fs es j (Phi p F G Kw h w (Two.b h ⟨(a, k), hh⟩)) = Phi p F G Kw h w (Pr f' e' j (Two.b h ⟨(a, k), hh⟩)) := by
      simp only [Pr, Module.End.mul_apply, LinearMap.sub_apply, Module.End.one_apply, hfp, map_sub, hf, he, hep]
    have h4 : (if j = Two.eps (h := h) ⟨(a, k), hh⟩ then Phi p F G Kw h w (Two.b h ⟨(a, k), hh⟩) else 0) =
        Phi p F G Kw h w (if j = Two.eps (h := h) ⟨(a, k), hh⟩ then Two.b h ⟨(a, k), hh⟩ else 0) := by split_ifs <;> simp
    rw [← h2, h3, h4]
    have h5 := D.good H A.hSp ⟨(a, k), hh⟩ j
    have h6 : ∀ y, (Two.b h).repr (if j = Two.eps (h := h) ⟨(a, k), hh⟩ then Two.b h ⟨(a, k), hh⟩ else 0) y =
        if j = Two.eps (h := h) ⟨(a, k), hh⟩ ∧ y = ⟨(a, k), hh⟩ then (1 : K) else 0 := fun y => by
      by_cases h7 : j = Two.eps (h := h) ⟨(a, k), hh⟩
      · simp only [h7, if_true, true_and, Module.Basis.repr_self, Finsupp.single_apply, eq_comm]
      · simp [h7]
    have h7 := A.phi_small w1 w2 (T := a + k) w3 (fun i _ => A.if_ _) (x := Pr f' e' j (Two.b h ⟨(a, k), hh⟩))
      (x' := if j = Two.eps (h := h) ⟨(a, k), hh⟩ then Two.b h ⟨(a, k), hh⟩ else 0) (fun y => by rw [h6]; exact (h5 y).1) (fun y hy => by
        rw [h6] at hy
        by_cases h8 : y = ⟨(a, k), hh⟩
        · rw [h8]
        · rw [if_neg (fun h => h8 h.2), sub_zero] at hy
          exact (h5 y).2 hy)
    rwa [show n₀ - k + (a + k) = n₀ + a by omega] at h7

/-- **The rule for `f̃*`** on a component. -/
theorem fs_comp' {n₀ k : ℕ} (hk : k ≤ n₀) {w : U} (hw : A.Cp n₀ k w) (a : ℕ) :
    (E (dp p (DD F G Kw) (k + 1) w) = 0 ∧ dp p (DD F G Kw) (k + 1) w ∈ Lh S B ht (n₀ + 1) ∧ ∀ a' ≤ a, Cong q (Lh S B ht (n₀ + a' + 1))
      (fs (dp p F a' (dp p (DD F G Kw) k w))) (dp p F a' (dp p (DD F G Kw) (k + 1) w))) ∨
    Cong q (Lh S B ht (n₀ + a + 1)) (fs (dp p F a (dp p (DD F G Kw) k w))) (dp p F (a + 1) (dp p (DD F G Kw) k w)) := by
  rcases hw with rfl | ⟨h, hh, w1, w2, w3⟩
  · right; simpa using Cong.refl _ _
  · obtain ⟨f', e', H⟩ := Two.strings (h := h) A.hSp
    have D := Two.data (h := h) A.hSp
    have hf := (H.intertwine A.strs (Phi_G A.ops A.hSp A.nilD w1 w2) (Phi_Es A.ops A.hSp A.nilD w1 w2)).1
    have key : ∀ a, Cong q (Lh S B ht (n₀ + a + 1)) (fs (dp p F a (dp p (DD F G Kw) k w)))
        (Phi p F G Kw h w (Two.b h (Two.R (h := h) ⟨(a, k), hh⟩))) := by
      intro a
      have h2 := Phi_b (p := p) (F := F) (G := G) (Kw := Kw) h w ⟨(a, k), hh⟩
      simp only at h2
      rw [← h2, ← hf]
      have h3 := D.wt_R ⟨(a, k), hh⟩
      simp only at h3
      have h7 := A.phi_small w1 w2 (T := a + k + 1) w3 (fun i _ => A.if_ _) (x := f' (Two.b h ⟨(a, k), hh⟩))
        (x' := Two.b h (Two.R (h := h) ⟨(a, k), hh⟩)) (fun y => cong_coord (D.f_lead H A.hSp _) y) (fun y hy => by
          by_cases h8 : Two.R (h := h) ⟨(a, k), hh⟩ = y
          · rw [← h8]; exact h3
          · rw [Module.Basis.repr_self, Finsupp.single_eq_of_ne (Ne.symm h8), sub_zero] at hy
            exact D.f_wt H A.hSp _ y hy)
      rwa [show n₀ - k + (a + k + 1) = n₀ + a + 1 by omega] at h7
    by_cases hlt : a + k < h
    · left
      have h1 := A.dpD_mem w1 w2 w3 (k + 1) fun i _ => A.if_ _
      rw [show n₀ - k + (k + 1) = n₀ + 1 by omega] at h1
      refine ⟨(Wt.dpD A.ops A.hu w1 (k + 1)).1, h1, fun a' ha' => ?_⟩
      have h2 := key a'
      rcases Two.R_cases (h := h) ⟨(a', k), hh⟩ with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · rwa [Phi_b, h4] at h2
      · simp only at h3; omega
    · right
      have h2 := key a
      rcases Two.R_cases (h := h) ⟨(a, k), hh⟩ with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · simp only at h3; omega
      · rwa [Phi_b, h4] at h2

/-- If `B_c ∈ ker E` has one string length for `*`, then `B_c ≡ D^{(k)} w` for one component. -/
theorem form {c : J} (h0 : E (B c) = 0) {k : ℕ} (h : ∀ j, Cong q (Lh S B ht (ht c)) (Pr fs es j (B c)) (if j = k then B c else 0)) :
    ∃ (i : ℕ) (w : U), i ≤ ht c ∧ A.Cp (ht c) i w ∧ Cong q (Lh S B ht (ht c)) (B c) (dp p (DD F G Kw) i w) := by
  obtain ⟨w, h1, h2⟩ := A.dec (n := ht c) (fun i _ => A.ie i) (fun i _ => A.if_ i) rfl h0
  have h3 := h k
  rw [if_pos rfl] at h3
  have h4 : Cong q (Lh S B ht (ht c)) (Pr fs es k (B c)) (∑ i ∈ Finset.range (ht c + 1), if k = i then dp p (DD F G Kw) i (w i) else 0) := by
    conv => arg 3; rw [h1]
    rw [map_sum]
    refine cong_sum fun i hi => ?_
    have hi := Finset.mem_range.1 hi
    obtain ⟨ε, h5, h6⟩ := A.Pr_comp (by omega) (h2 i hi) 0
    have h7 := h6 k
    rw [h5 rfl] at h7
    simpa using h7
  rw [Finset.sum_ite_eq] at h4
  split_ifs at h4 with h5
  · have h5 := Finset.mem_range.1 h5
    exact ⟨k, w k, by omega, h2 k h5, h3.symm.trans h4⟩
  · exact ⟨0, 0, by omega, .inl rfl, by simpa using h3.symm.trans h4⟩

/-- **Every `B_c` has one string length for `*`**, modulo `q`. -/
theorem pure (c : J) : ∃ k, ∀ j, Cong q (Lh S B ht (ht c)) (Pr fs es j (B c)) (if j = k then B c else 0) := by
  induction hn : ht c using Nat.strong_induction_on generalizing c with
  | _ n ih =>
  subst hn
  obtain ⟨a, c₀, h1, h2, h3, h4⟩ := A.top c
  by_cases ha : a = 0
  · obtain rfl := h4 ha
    rcases A.gen c h1 with ⟨c', rfl⟩ | ⟨-, h, -⟩
    · obtain ⟨k, hk⟩ := ih (ht c') (by rw [A.ht_R]; omega) c' rfl
      have h5 := A.f2_B c'
      rw [← A.ht_R] at h5
      have hfp : ∀ (j : ℕ) x, f2 ((fs ^ j) x) = (fs ^ j) (f2 x) := fun j => by
        induction j with
        | zero => simp
        | succ j ih => intro x; rw [pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, A.fs_f2]
      have hep : ∀ (j : ℕ) x, f2 ((es ^ j) x) = (es ^ j) (f2 x) := fun j => by
        induction j with
        | zero => simp
        | succ j ih => intro x; rw [pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, A.es_f2]
      refine ⟨k, fun j => ?_⟩
      have h6 : Pr fs es j (f2 (B c')) = f2 (Pr fs es j (B c')) := by
        simp only [Pr, Module.End.mul_apply, LinearMap.sub_apply, Module.End.one_apply, hfp, map_sub, ← A.fs_f2, ← A.es_f2, hep]
      have h7 := (h5.map (Pr fs es j) fun u hu => A.Pr_mem j hu).symm
      rw [h6] at h7
      have h8 := (hk j).map f2 (L' := Lh S B ht (ht (R c'))) fun u hu => A.ht_R c' ▸ A.f2_mem hu
      refine (h7.trans h8).trans ?_
      split_ifs
      · exact h5
      · rw [map_zero]; exact Cong.refl _ _
    · refine ⟨0, fun j => ?_⟩
      have h5 := A.strs.Pr_dp j 0 h
      rw [dp_zero, Module.End.one_apply] at h5
      rw [h5]; simp only [eq_comm]; exact Cong.refl _ _
  · obtain ⟨k, hk⟩ := ih (ht c₀) (by omega) c₀ rfl
    obtain ⟨i, w, h5, h6, h7⟩ := A.form h1 hk
    have h8 := h7.map (f ^ a) (L' := Lh S B ht (ht c)) fun u hu => h2 ▸ A.f_pow_mem hu a
    have h9 : E (dp p (DD F G Kw) i w) = 0 := by
      rcases h6 with rfl | ⟨h, hh, w1, w2, w3⟩
      · simp
      · exact (Wt.dpD A.ops A.hu w1 i).1
    rw [← A.dpF_eq h1, ← A.dpF_eq h9, ← h3] at h8
    obtain ⟨ε, -, h10⟩ := A.Pr_comp h5 h6 a
    refine ⟨ε, fun j => ?_⟩
    have h11 := h10 j
    rw [← h2] at h11
    refine ((h8.map (Pr fs es j) fun u hu => A.Pr_mem j hu).trans h11).trans ?_
    split_ifs
    · exact h8.symm
    · exact Cong.refl _ _

theorem f_pow_B (c : J) (a : ℕ) : (f ^ a) (B c) = B (up^[a] c) ∧ ht (up^[a] c) = ht c + a := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ', Module.End.mul_apply, ih.1, Function.iterate_succ_apply', A.f_B, A.ht_up, ih.2]
    exact ⟨rfl, by omega⟩

/-- **`f̃*` maps `B(∞)` to itself**: `f̃* B_c ≡ B_{c'}`. -/
theorem fs_lead (c : J) : ∃ c', ht c' = ht c + 1 ∧ Cong q (Lh S B ht (ht c + 1)) (fs (B c)) (B c') := by
  induction hn : ht c using Nat.strong_induction_on generalizing c with
  | _ n ih =>
  subst hn
  obtain ⟨a, c₀, h1, h2, h3, h4⟩ := A.top c
  by_cases ha : a = 0
  · obtain rfl := h4 ha
    rcases A.gen c h1 with ⟨c', rfl⟩ | ⟨-, -, h⟩
    · obtain ⟨d, hd, h5⟩ := ih (ht c') (by rw [A.ht_R]; omega) c' rfl
      have h6 := A.f2_B c'
      rw [← A.ht_R] at h6
      have h7 := (h6.map fs fun u hu => A.if_ _ u hu).symm
      rw [A.fs_f2] at h7
      have h8 := h5.map f2 (L' := Lh S B ht (ht (R c') + 1)) fun u hu => A.ht_R c' ▸ A.f2_mem hu
      have h9 := A.f2_B d
      rw [hd, ← A.ht_R] at h9
      exact ⟨R d, by rw [A.ht_R, hd, A.ht_R], (h7.trans h8).trans h9⟩
    · exact ⟨up c, A.ht_up c, h ▸ Cong.refl _ _⟩
  · obtain ⟨k, hk⟩ := A.pure c₀
    obtain ⟨i, w, h5, h6, h7⟩ := A.form h1 hk
    have h9 : E (dp p (DD F G Kw) i w) = 0 := by
      rcases h6 with rfl | ⟨h, hh, w1, w2, w3⟩
      · simp
      · exact (Wt.dpD A.ops A.hu w1 i).1
    have h8 := h7.map (f ^ a) (L' := Lh S B ht (ht c)) fun u hu => h2 ▸ A.f_pow_mem hu a
    rw [← A.dpF_eq h1, ← A.dpF_eq h9, ← h3] at h8
    have h10 := h8.map fs fun u hu => A.if_ _ u hu
    rcases A.fs_comp' h5 h6 a with ⟨h11, h12, h13⟩ | h11
    · obtain ⟨d, hd, h14⟩ := ih (ht c₀) (by omega) c₀ rfl
      have h15 := h13 0 (by omega)
      simp only [dp_zero, Module.End.one_apply, add_zero] at h15
      have h16 := (h15.symm.trans ((h7.map fs fun u hu => A.if_ _ u hu).symm)).trans h14
      have h17 := h16.map (f ^ a) (L' := Lh S B ht (ht c + 1)) fun u hu => by
        have := A.f_pow_mem hu a
        rwa [show ht c₀ + 1 + a = ht c + 1 by omega] at this
      rw [← A.dpF_eq h11, (A.f_pow_B d a).1] at h17
      have h18 := h13 a le_rfl
      rw [← h2] at h18
      exact ⟨up^[a] d, by rw [(A.f_pow_B d a).2]; omega, (h10.trans h18).trans h17⟩
    · rw [← h2] at h11
      have h12 := h8.symm.map f fun u hu => A.f_mem hu
      rw [A.str.f_dp _ _ h9, A.f_B] at h12
      exact ⟨up c, A.ht_up c, (h10.trans h11).trans h12⟩

end StarCrystal

end QuantumWeight.PBWCrystal
