import MathlibExt.PBWCrystal.StarStable
import MathlibExt.PBWCrystal.StarUqMinus

/-!
# Saito's theorem in type `G₂`

Let `K` be a commutative ring, `q` a unit of `K`, and `S` a subring with `q ∈ S` and `1 + qS ⊆ Sˣ`. Let `B` and `B'` be the PBW bases of `U_q^-(G₂)` of the words
`(1,2,1,2,1,2)` and `(2,1,2,1,2,1)`.

**Theorem** (`saito`). There is a bijection `M` of the labels, with `M² = 1`, such that `B` and `B'` span the same `S`-lattice `L(∞)`, their classes modulo `q L(∞)` are the
elements of `B(∞)`, each once, and `B'_{M c} ≡ B_c`.

*Proof.* For `B` this is `saito_B`. The anti-automorphism `σ` with `σ F_i = F_i` maps `B` to `B'`, so we need `σ L(∞) = L(∞)` and `σ B(∞) = B(∞)` (`sig_lead`). An element of `B` that is not `1` is
congruent to `f̃_1 B_c` or `f̃_2 B_c`, and `σ f̃_i = f̃_i* σ`, so it is enough that `f̃_1*` and `f̃_2*` map `L(∞)` and `B(∞)` into themselves. For `f̃_2*` this is clear, since it adds one to the last
label. For `f̃_1*` it is `StarCrystal.fs_lead`, whose hypotheses are checked in `star`. ∎

There is no sign to determine, and nothing is assumed about positivity.

-- Ref: Saito, *PBW basis of quantized universal enveloping algebras*, Publ. RIMS 30 (1994); Kashiwara, Duke Math. J. 71 (1993), 839–858, Theorem 2.1.1
-/

namespace QuantumWeight.PBWCrystal.G2

open UqMinus UqSl2Mod Submodule

variable {K : Type*} [CommRing K] {q : Kˣ}

/-! ### The weight of a PBW monomial -/

theorem dp_smul {A : Type*} [Ring A] [Algebra K A] (p : Kˣ) (a : K) (x : A) (n : ℕ) : dp p (a • x) n = a ^ n • dp p x n := by
  rw [dp, dp, smul_pow, smul_comm]

theorem gr_B (w : Fin 2 → ℤ) (c : Dat) : gr cartan q w (B q c) = v q (w 0 * (wt c).1 + w 1 * (wt c).2) • B q c := by
  have h1 : gr cartan q w (x1 q) = v q (w 0) • x1 q := lift_F _ _ _ _ _
  have h2 : gr cartan q w (x2 q) = v q (w 1) • x2 q := lift_F _ _ _ _ _
  have h3 : v q (w 0 * (wt c).1 + w 1 * (wt c).2) = v q (w 0) ^ (wt c).1 * v q (w 1) ^ (wt c).2 := by
    rw [v_pow, v_pow, v_mul]; congr 1; ring
  rw [h3]
  revert h1 h2
  generalize v q (w 0) = r; generalize v q (w 1) = s
  intro h1 h2
  have h12 : gr cartan q w (x12 q) = (r * s) • x12 q := by
    simp only [x12, map_sub, map_smul, map_mul, h1, h2, smul_mul_assoc, mul_smul_comm]; module
  have h122 : gr cartan q w (x122 q) = (r * s ^ 2) • x122 q := by
    simp only [x122, map_sub, map_add, map_smul, map_mul, dp_map, dp_smul, h1, h2, smul_mul_assoc, mul_smul_comm]; module
  have h1222 : gr cartan q w (x1222 q) = (r * s ^ 3) • x1222 q := by
    simp only [x1222, map_sub, map_add, map_smul, map_mul, dp_map, dp_smul, h1, h2, smul_mul_assoc, mul_smul_comm]; module
  have h11222 : gr cartan q w (x11222 q) = (r ^ 2 * s ^ 3) • x11222 q := by
    simp only [x11222, map_sub, map_smul, map_mul, h12, h122, smul_mul_assoc, mul_smul_comm]; module
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ := c
  simp only [B, map_mul, dp_map, dp_smul, h1, h2, h12, h122, h1222, h11222, smul_mul_assoc, mul_smul_comm, smul_smul, wt]
  congr 1
  simp only [mul_pow, ← pow_mul, pow_add]; ring

section Main

variable {S : Subring K} (hS : AtZero S q) (hn : IsUnit (br q 1)) (k : ∀ i, KashiwaraOps cartan q i)

/-- The height of a label. -/
def hgt (c : Dat) : ℕ := (wt c).1 + (wt c).2

include hS in
theorem v_sub {m n : ℤ} (h : m ≠ n) {x : K} (hx : v q m * x = v q n * x) : x = 0 := by
  have key : ∀ {m n : ℤ}, m < n → v q m * x = v q n * x → x = 0 := fun {m n} h hx => by
    have h1 := (One.inv hS (one_v hS (n := n - m) (by omega))).1
    refine h1.mul_right_eq_zero.1 ((Units.isUnit (q ^ m)).mul_right_eq_zero.1 ?_)
    have h2 : v q n = v q m * v q (n - m) := by rw [v_mul]; congr 1; ring
    change v q m * _ = 0
    rw [h2] at hx; linear_combination hx
  rcases lt_or_gt_of_ne h with h | h
  · exact key h hx
  · exact key h hx.symm

include hS hn in
/-- The coordinates of a homogeneous vector. -/
theorem coord_gr (w : Fin 2 → ℤ) {x : Uq q} {m : ℤ} (hx : gr cartan q w x = v q m • x) {d : Dat} (hd : m ≠ w 0 * (wt d).1 + w 1 * (wt d).2) :
    (bas hS hn).repr x d = 0 := by
  have h1 : (bas hS hn).coord d ∘ₗ (gr cartan q w).toLinearMap = v q (w 0 * (wt d).1 + w 1 * (wt d).2) • (bas hS hn).coord d := by
    refine (bas hS hn).ext fun c => ?_
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.smul_apply, Module.Basis.coord_apply]
    rw [Coords.basis_apply, gr_B, map_smul, ← Coords.basis_apply (coords (isUnit_qInt hS) hn), Module.Basis.repr_self, Finsupp.smul_apply, Finsupp.single_apply]
    by_cases h : c = d
    · rw [h]
    · simp [h]
  have h2 := LinearMap.congr_fun h1 x
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.smul_apply, Module.Basis.coord_apply, hx, map_smul, smul_eq_mul] at h2
  exact v_sub hS hd h2

/-! ### Kashiwara's operators for `F₁` -/

theorem e0_B (hu : ∀ n, IsUnit (qInt q (n + 1))) (r : ℕ × ℕ × ℕ × ℕ × ℕ) : (k 0).e (B q (0, r)) = 0 := by
  obtain ⟨b, c, d, e, g⟩ := r
  have h := e0_vanish hu (k 0).e_one (fun x => by have := (k 0).e_F_mul 0 x; rw [if_pos rfl] at this; rw [← chi, chi00] at this; exact this)
    (fun x => by have := (k 0).e_F_mul 1 x; rw [if_neg (by decide), zero_add] at this; rw [← chi, chi01] at this; exact this) b c d e g
  simpa [B] using h

theorem dp_mulLeft (p : Kˣ) (x u : Uq q) (n : ℕ) : dp p (LinearMap.mulLeft K x) n u = dp p x n * u := by
  rw [show LinearMap.mulLeft K x = Algebra.lmul K (Uq q) x from rfl, ← dp_map]; rfl

theorem p_sq (p : Kˣ) : ((p⁻¹ : Kˣ) : K) ^ 2 = v p (-2) := by rw [show ((p⁻¹ : Kˣ) : K) = v p (-1) by simp [v], v_pow]; rfl

include hS hn in
theorem strings0 : ∃ e, Strings (q ^ 3) (LinearMap.mulLeft K (x1 q)) (k 0).e (k 0).f e := by
  have hu := isUnit_qInt hS
  refine exists_strings (hu3 hu hn) (fun x => ?_) (bas hS hn) (fun n r => ?_) (fun r => ?_) fun n u h => ?_
  · rw [p_sq]; exact (starOps (k 0)).comm x
  · rw [Coords.basis_apply, Coords.basis_apply, dp_mulLeft]; simp [B]
  · rw [Coords.basis_apply]; exact e0_B k hu r
  · rw [dp_mulLeft, dp_mulLeft]; exact (k 0).f_dp n u h

/-- The label with one more `F₁`. -/
def up (c : Dat) : Dat := (c.1 + 1, c.2)

theorem f0_up (hu : ∀ n, IsUnit (qInt q (n + 1))) (c : Dat) : (k 0).f (B q c) = B q (up c) := by
  obtain ⟨a, b, c, d, e, g⟩ := c; exact f0_B hu (k 0) a b c d e g

theorem hgt_up (c : Dat) : hgt (up c) = hgt c + 1 := by simp only [hgt, up, wt]; omega

theorem KK_B (c : Dat) : (KK cartan q 0).toLinearMap (B q c) = v (q ^ 3) ((wt c).2 - 2 * (wt c).1) • B q c := by
  rw [AlgHom.toLinearMap_apply, KK, gr_B]
  congr 1
  rw [v, v, ← zpow_natCast, ← zpow_mul]
  congr 2
  simp [cartan]; ring

/-- `D = G − F K`. -/
noncomputable abbrev D0 (q : Kˣ) : Module.End K (Uq q) :=
  StarOps.DD (LinearMap.mulLeft K (x1 q)) (LinearMap.mulRight K (x1 q)) (KK cartan q 0).toLinearMap

theorem gr_D (w : Fin 2 → ℤ) (x : Uq q) : gr cartan q w (D0 q x) = v q (w 0) • D0 q (gr cartan q w x) := by
  simp only [D0, StarOps.DD_apply, map_sub, LinearMap.mulLeft_apply, LinearMap.mulRight_apply, AlgHom.toLinearMap_apply, smul_sub]
  rw [show x1 q = F cartan q 0 from rfl, gr_mul_F, gr_F_mul, KK, gr_gr]

theorem gr_D_pow (w : Fin 2 → ℤ) (c : Dat) (N : ℕ) :
    gr cartan q w ((D0 q ^ N) (B q c)) = v q (N * w 0 + (w 0 * (wt c).1 + w 1 * (wt c).2)) • (D0 q ^ N) (B q c) := by
  induction N with
  | zero => simpa using gr_B w c
  | succ N ih =>
    rw [pow_succ', Module.End.mul_apply, gr_D, ih, map_smul, smul_smul, v_mul]
    congr 2; push_cast; ring

include hS hn k

theorem nil_B (r : ℕ × ℕ × ℕ × ℕ × ℕ) : ∃ N, (D0 q ^ N) (B q (0, r)) = 0 := by
  have hu := isUnit_qInt hS
  obtain ⟨e, H⟩ := strings0 hS hn k
  have O := starOps (k 0)
  have hb : ∀ c, bas hS hn c = B q c := fun c => Coords.basis_apply _ c
  refine ⟨(wt (0, r)).2 + 1, (bas hS hn).repr.injective (Finsupp.ext fun d => ?_)⟩
  rw [map_zero, Finsupp.zero_apply]
  have hE := (StarOps.Wt.D_pow O (n := (wt (0, r)).2 - 2 * (wt (0, r)).1) ⟨e0_B k hu r, KK_B (0, r)⟩ ((wt (0, r)).2 + 1)).1
  obtain ⟨a, r'⟩ := d
  cases a with
  | succ a =>
    have h1 : (bas hS hn).coord (a + 1, r') ∘ₗ (1 - (k 0).f * e : Module.End K (Uq q)) = 0 := by
      refine (bas hS hn).ext fun c => ?_
      obtain ⟨a', c⟩ := c
      rw [LinearMap.comp_apply, hb, LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply]
      cases a' with
      | zero =>
        rw [H.e_zero _ (e0_B k hu c), map_zero, sub_zero, ← hb, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply, if_neg (by simp)]; rfl
      | succ a' => rw [show (a' + 1, c) = up (a', c) from rfl, ← f0_up k hu, H.e_f, sub_self]; simp
    have h2 := LinearMap.congr_fun h1 ((D0 q ^ ((wt (0, r)).2 + 1)) (B q (0, r)))
    rw [LinearMap.comp_apply, LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply] at h2
    have h3 : e ((D0 q ^ ((wt (0, r)).2 + 1)) (B q (0, r))) = 0 := H.e_zero _ hE
    rw [h3, map_zero, sub_zero] at h2
    exact h2
  | zero =>
    have hw : (wt (0, r')).1 ≤ (wt (0, r')).2 := by simp only [wt]; omega
    by_cases h : (wt (0, r')).2 = (wt (0, r)).2
    · refine coord_gr hS hn ![1, 0] (gr_D_pow _ _ _) ?_
      simp; omega
    · refine coord_gr hS hn ![0, 1] (gr_D_pow _ _ _) ?_
      simp; omega

/-- `D` is locally nilpotent on `ker e'₁`. -/
theorem nilD (t : Uq q) (ht : (k 0).e t = 0) : ∃ N, (D0 q ^ N) t = 0 := by
  have hu := isUnit_qInt hS
  obtain ⟨e, H⟩ := strings0 hS hn k
  have key : ∀ x ∈ span K (Set.range (B q)), ∃ N, (D0 q ^ N) ((1 - (k 0).f * e : Module.End K (Uq q)) x) = 0 := by
    intro x hx
    induction hx using span_induction with
    | mem x hx =>
      obtain ⟨⟨a, c⟩, rfl⟩ := hx
      rw [LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply]
      cases a with
      | zero => rw [H.e_zero _ (e0_B k hu c), map_zero, sub_zero]; exact nil_B hS hn k c
      | succ a => exact ⟨0, by rw [show (a + 1, c) = up (a, c) from rfl, ← f0_up k hu, H.e_f, sub_self]; simp⟩
    | zero => exact ⟨0, by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨m, hm⟩ := hx; obtain ⟨n, hn⟩ := hy
      refine ⟨m + n, ?_⟩
      rw [map_add, map_add]
      conv_lhs => arg 1; rw [add_comm m n]
      rw [pow_add, pow_add, Module.End.mul_apply, Module.End.mul_apply, hm, hn, map_zero, map_zero, add_zero]
    | smul r x _ hx => obtain ⟨m, hm⟩ := hx; exact ⟨m, by rw [map_smul, map_smul, hm, smul_zero]⟩
  obtain ⟨N, hN⟩ := key t ((coords hu hn).spans ▸ mem_top)
  rw [LinearMap.sub_apply, Module.End.one_apply, Module.End.mul_apply, H.e_zero _ ht, map_zero, sub_zero] at hN
  exact ⟨N, hN⟩

omit hS hn k in
theorem _root_.QuantumWeight.PBWCrystal.Strings.conj {V : Type*} [AddCommGroup V] [Module K V] {p : Kˣ} {F E f e F' E' T : Module.End K V}
    (H : Strings p F E f e) (hT : ∀ x, T (T x) = x) (hF : ∀ x, T (F x) = F' (T x)) (hE : ∀ x, T (E x) = E' (T x)) :
    Strings p F' E' (T * f * T) (T * e * T) := by
  have h0 : ∀ u, E' u = 0 → E (T u) = 0 := fun u h => by rw [← hT (E (T u)), hE, hT, h, map_zero]
  have h1 : ∀ k u, T (dp p F' k u) = dp p F k (T u) := fun k u => by
    rw [← hT (dp p F k (T u)), map_dp hF, hT]
  refine ⟨fun x => ?_, fun x => ?_, fun k u h => ?_, fun k u h => ?_, fun u h => ?_⟩
  · have := congrArg T (H.comm (T x))
    rwa [hE, hF, hT, map_add, map_smul, hF, hE, hT] at this
  · have h2 := H.spans (T x)
    rw [← hT x]
    generalize T x = y at h2
    induction h2 using span_induction with
    | mem y hy =>
      obtain ⟨k, u, hu, rfl⟩ := hy
      exact subset_span ⟨k, T u, by rw [← hE, hu, map_zero], map_dp hF k u⟩
    | zero => simp
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | smul r x _ hx => rw [map_smul]; exact smul_mem _ _ hx
  · simp only [Module.End.mul_apply]; rw [h1, H.f_dp _ _ (h0 u h), map_dp hF, hT]
  · simp only [Module.End.mul_apply]; rw [h1, H.e_dp _ _ (h0 u h), map_dp hF, hT]
  · simp only [Module.End.mul_apply]; rw [H.e_zero _ (h0 u h), map_zero]

omit hS hn k in
theorem Lh_wt_le {μ : ℕ × ℕ} {n : ℕ} (h : μ.1 + μ.2 = n) : Lh S (B q) wt μ ≤ Lh S (B q) hgt n := by
  refine span_mono ?_
  rintro _ ⟨c, hc, rfl⟩
  exact ⟨c, by rw [Set.mem_setOf_eq] at hc ⊢; rw [hgt, hc, h], rfl⟩

omit hS hn k in
theorem hgt_finite (n : ℕ) : {c | hgt c = n}.Finite := by
  refine (((Set.finite_Iic n).prod (Set.finite_Iic n)).biUnion fun μ _ => wt_finite μ).subset fun c hc => ?_
  rw [Set.mem_setOf_eq, hgt] at hc
  refine Set.mem_biUnion (x := wt c) ?_ rfl
  simp only [Set.mem_prod, Set.mem_Iic]; omega

theorem wt_R (c : Dat) : wt (R c) = wt c + (0, 1) := (stringData hS hn k).wt_R c

theorem hgt_R (c : Dat) : hgt (R c) = hgt c + 1 := by rw [hgt, wt_R hS hn k, hgt]; simp only [Prod.fst_add, Prod.snd_add]; omega

/-- **The hypotheses of `StarCrystal` hold** for `F₁` and the basis `B`. -/
theorem star [Nontrivial K] : ∃ e es', StarCrystal S q (q ^ 3) (LinearMap.mulLeft K (x1 q)) (LinearMap.mulRight K (x1 q)) (k 0).e (es (k 0))
    (KK cartan q 0).toLinearMap (k 0).f e (sig cartan q * (k 0).f * sig cartan q) es' (k 1).f (B q) hgt
    (fun c => (wt c).2 - 2 * (wt c).1) up R := by
  have hu := isUnit_qInt hS
  obtain ⟨e, H⟩ := strings0 hS hn k
  obtain ⟨e2, H2⟩ := strings hS hn k
  have Hs := H.conj (T := sig cartan q) (F' := LinearMap.mulRight K (x1 q)) (E' := es (k 0)) (sig_sig cartan q)
    (fun x => by simp only [LinearMap.mulLeft_apply, LinearMap.mulRight_apply]; rw [sig_mul, show x1 q = F cartan q 0 from rfl, sig_F])
    (fun x => by rw [es_apply, sig_sig])
  have c1 := (H2.intertwine H2 (T := LinearMap.mulRight K (x1 q)) (fun x => mul_assoc _ _ _) (fun x => by
    simp only [LinearMap.mulRight_apply]
    have := e_mul_F (k 1) 0 x
    rw [if_neg (by decide), add_zero] at this; exact this.symm)).1
  have c2 := (H2.intertwine H2 (T := es (k 0)) (fun x => by
    have := es_F_mul (k 0) 1 x
    rw [if_neg (by decide), add_zero] at this; exact this) (fun x => (e_es (k 1) (k 0) x).symm)).1
  obtain ⟨c3, c4⟩ := Hs.intertwine Hs (T := (k 1).f) (fun x => (c1 x).symm) (fun x => (c2 x).symm)
  refine ⟨e, _, ⟨hS, hS.pow (by norm_num), ?_, starOps (k 0), H, Hs, hgt_finite, KK_B, nilD hS hn k, f0_up k hu, hgt_up, ?_,
    fun x => (c3 x).symm, fun x => (c4 x).symm, ?_, hgt_R hS hn k, ?_⟩⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨(q : K) ^ 2 * s, S.mul_mem (hS.pow_mem 2) hs, by push_cast; ring⟩
  · rintro ⟨a, c⟩
    cases a with
    | zero => exact .inl (e0_B k hu c)
    | succ a => exact .inr ⟨(a, c), rfl⟩
  · intro c
    refine (f1_lead hS hn k c).mono (Lh_wt_le ?_)
    have := hgt_R hS hn k c
    rwa [hgt] at this
  · intro c hc
    by_cases he : eps c = 0
    · right
      obtain ⟨a, r⟩ := c
      cases a with
      | succ a =>
        have h1 : B q (a, r) = 0 := by
          rw [← H.e_f (B q (a, r)), f0_up k hu]; exact H.e_zero _ hc
        have h2 : (1 : K) = 0 := by
          have := congrFun (co_B hu hn (a, r)) (a, r)
          rw [h1, map_zero, Pi.single_eq_same] at this; exact this.symm
        exact absurd h2 one_ne_zero
      | zero =>
        obtain ⟨b, c, d, e, g⟩ := r
        have h2 := eps_spec 0 b c d e g
        obtain rfl : b = 0 := by omega
        obtain rfl : c = 0 := by omega
        obtain rfl : d = 0 := by omega
        obtain rfl : e = 0 := by omega
        obtain rfl : g = 0 := by omega
        have h1 : B q (0, 0, 0, 0, 0, 0) = 1 := by simp [B]
        have h3 : B q (up (0, 0, 0, 0, 0, 0)) = x1 q := by
          have := qInt_smul_dp (hu3 hu hn) (x1 q) 0
          simp only [zero_add, UqSl2Mod.qInt_one, one_smul, dp_zero, mul_one] at this
          simp [B, up, this]
        refine ⟨rfl, by rw [h1, es_apply]; simp [(k 0).e_one], ?_⟩
        rw [Module.End.mul_apply, Module.End.mul_apply, h1, sig_one, ← h1, f0_up k hu, h3]
        exact sig_F cartan q 0
    · exact .inl (R_surj c he)

/-! ### The anti-automorphism `σ` -/

omit hn in
/-- `σ f̃₂ σ` adds one to the last label. -/
theorem f1s_B (a b c d e g : ℕ) : sig cartan q ((k 1).f (sig cartan q (B q (a, b, c, d, e, g)))) = B q (a, b, c, d, e, g + 1) := by
  rw [sig_B, f1_B' (isUnit_qInt hS) (k 1), ← sig_B, sig_sig]

variable [Nontrivial K]

/-- `σ` keeps the lattice of each height. -/
theorem sig_mem (n : ℕ) : ∀ x ∈ Lh S (B q) hgt n, sig cartan q x ∈ Lh S (B q) hgt n := by
  have hu := isUnit_qInt hS
  obtain ⟨e, es', A⟩ := star hS hn k
  induction n with
  | zero =>
    refine map_span _ ?_
    rintro _ ⟨⟨a, b, c, d, e, g⟩, hc, rfl⟩
    simp only [Set.mem_setOf_eq, hgt, wt] at hc
    obtain rfl : a = 0 := by omega
    obtain rfl : b = 0 := by omega
    obtain rfl : c = 0 := by omega
    obtain rfl : d = 0 := by omega
    obtain rfl : e = 0 := by omega
    obtain rfl : g = 0 := by omega
    have h1 : B q (0, 0, 0, 0, 0, 0) = 1 := by simp [B]
    rw [h1, sig_one, ← h1]
    exact B_mem_Lh S (B q) hgt (0, 0, 0, 0, 0, 0)
  | succ n ih =>
    intro x hx
    refine nak hS ((hgt_finite (n + 1)).image fun c => sig cartan q (B q c)) ?_ (StarCrystal.mem_span_map (sig cartan q) hx)
    rintro _ ⟨c, hc, rfl⟩
    rw [Set.mem_setOf_eq] at hc
    rcases A.split c with h | ⟨c', rfl⟩
    · rcases A.gen c h with ⟨c', rfl⟩ | ⟨h1, -⟩
      · rw [hgt_R hS hn k] at hc
        obtain ⟨z, hz, h2⟩ := A.f2_B c'
        rw [hc] at hz
        have h3 := ih _ ((show hgt c' = n by omega) ▸ B_mem_Lh S (B q) hgt c')
        refine ⟨sig cartan q ((k 1).f (B q c')), ?_, -sig cartan q z, neg_mem (StarCrystal.mem_span_map (sig cartan q) hz), ?_⟩
        · have h4 : ∀ y ∈ Lh S (B q) hgt n, (sig cartan q * (k 1).f * sig cartan q) y ∈ Lh S (B q) hgt (n + 1) := by
            refine map_span _ ?_
            rintro _ ⟨⟨a, b, c, d, e, g⟩, hd, rfl⟩
            rw [Module.End.mul_apply, Module.End.mul_apply, f1s_B hS k]
            refine subset_span ⟨_, ?_, rfl⟩
            simp only [Set.mem_setOf_eq, hgt, wt] at hd ⊢; omega
          have h5 := h4 _ h3
          rwa [Module.End.mul_apply, Module.End.mul_apply, sig_sig] at h5
        · rw [h2, map_add, map_smul]; module
      · omega
    · rw [hgt_up] at hc
      have h3 := ih _ ((show hgt c' = n by omega) ▸ B_mem_Lh S (B q) hgt c')
      refine ⟨_, ?_, 0, zero_mem _, by rw [smul_zero, add_zero]⟩
      have h4 := A.if_ n _ h3
      rwa [Module.End.mul_apply, Module.End.mul_apply, sig_sig, f0_up k hu] at h4

/-- **`σ B(∞) = B(∞)`**: every `σ(B_c)` is congruent to one `B_{c'}`. -/
theorem sig_lead (c : Dat) : ∃ c', hgt c' = hgt c ∧ Cong q (Lh S (B q) hgt (hgt c)) (sig cartan q (B q c)) (B q c') := by
  have hu := isUnit_qInt hS
  obtain ⟨e, es', A⟩ := star hS hn k
  induction hm : hgt c generalizing c with
  | zero =>
    obtain ⟨a, b, c, d, e, g⟩ := c
    simp only [hgt, wt] at hm
    obtain rfl : a = 0 := by omega
    obtain rfl : b = 0 := by omega
    obtain rfl : c = 0 := by omega
    obtain rfl : d = 0 := by omega
    obtain rfl : e = 0 := by omega
    obtain rfl : g = 0 := by omega
    have h1 : B q (0, 0, 0, 0, 0, 0) = 1 := by simp [B]
    exact ⟨(0, 0, 0, 0, 0, 0), rfl, by rw [h1, sig_one]; exact Cong.refl _ _⟩
  | succ n ih =>
    rcases A.split c with h | ⟨c', rfl⟩
    · rcases A.gen c h with ⟨c', rfl⟩ | ⟨h1, -⟩
      · rw [hgt_R hS hn k] at hm
        obtain ⟨⟨a, b, c, d, e, g⟩, h1, h2⟩ := ih c' (by omega)
        have h3 := A.f2_B c'
        rw [hm] at h3
        have h4 := h3.symm.map (sig cartan q) (sig_mem hS hn k (n + 1))
        have h5 := h2.map (sig cartan q * (k 1).f * sig cartan q) (L' := Lh S (B q) hgt (n + 1)) fun u hu => by
          rw [Module.End.mul_apply, Module.End.mul_apply]
          exact sig_mem hS hn k _ _ (A.f2_mem (sig_mem hS hn k _ _ hu))
        simp only [Module.End.mul_apply, f1s_B hS k, sig_sig] at h5
        exact ⟨(a, b, c, d, e, g + 1), by simp only [hgt, wt] at h1 ⊢; omega, h4.trans h5⟩
      · omega
    · rw [hgt_up] at hm
      obtain ⟨d, h1, h2⟩ := ih c' (by omega)
      have h3 := h2.map _ (A.if_ n)
      rw [Module.End.mul_apply, Module.End.mul_apply, sig_sig, f0_up k hu] at h3
      obtain ⟨d', h4, h5⟩ := A.fs_lead d
      rw [h1] at h4 h5
      exact ⟨d', h4, h3.trans h5⟩

/-- **Saito's theorem in type `G₂`, for both words.** Both PBW bases span `L(∞)`, their classes modulo `q` are the elements of `B(∞)`, each once,
and an involution `M` relates the two labels of an element of `B(∞)`.
Cited result: arxiv-1606.01978v2#theorem:2.12 (part; missing:
the types other than `G₂`) -/
theorem saito : ∃ M : Dat → Dat, Function.Involutive M ∧ IsCrystalPair S q (fun i => (k i).f) 1 (B q) (B' q) M := by
  have hu := isUnit_qInt hS
  have hB := (coords hu hn).linearIndependent
  obtain ⟨e1, hbij⟩ := saito_B hS hn k
  choose M hM hM' using sig_lead hS hn k
  have hM1 : ∀ c, Cong q (latt S (B q)) (B' q c) (B q (M c)) := fun c => sig_B q c ▸ (hM' c).mono (Lh_le_latt _)
  have hL : ∀ x ∈ latt S (B q), sig cartan q x ∈ latt S (B q) := by
    refine map_span _ ?_
    rintro _ ⟨c, rfl⟩
    exact Lh_le_latt _ (sig_mem hS hn k _ _ (B_mem_Lh S (B q) hgt c))
  have hM2 : ∀ c, Cong q (latt S (B q)) (B' q (M c)) (B q c) := fun c => by
    have := (hM1 c).symm.map (sig cartan q) hL
    rwa [sig_B, ← sig_B q c, sig_sig] at this
  have hinv : Function.Involutive M := fun c => lead_injective hS hB ((hM1 (M c)).symm.trans (hM2 c))
  have e2 : latt S (B' q) = latt S (B q) := by
    refine le_antisymm (latt_le fun c => (hM1 c).mem hS (B_mem_latt S _ _)) (latt_le fun c => ?_)
    have h1 : ∀ x ∈ latt S (B q), sig cartan q x ∈ latt S (B' q) := by
      refine map_span _ ?_
      rintro _ ⟨c, rfl⟩
      rw [sig_B]; exact B_mem_latt S _ c
    have h2 := h1 _ (hL _ (B_mem_latt S (B q) c))
    rwa [sig_sig] at h2
  have hc : ∀ c, cls S q (fun i => (k i).f) 1 (B' q c) = cls S q (fun i => (k i).f) 1 (B q (M c)) := fun c =>
    cls_eq_iff.2 (e1 ▸ hM1 c)
  have hbij' : Set.BijOn (fun c => cls S q (fun i => (k i).f) 1 (B' q c)) Set.univ (Binf S q (fun i => (k i).f) 1) := by
    have := hbij.comp (f := M) (s := Set.univ) (Set.bijective_iff_bijOn_univ.1 hinv.bijective)
    exact this.congr fun c _ => (hc c).symm
  refine ⟨M, hinv, e1, e2.trans e1, hbij, hbij', ?_⟩
  rintro b - c c' h h'
  rw [hc, ← h] at h'
  have h1 : M c' = c := hbij.2.1 (Set.mem_univ _) (Set.mem_univ _) h'
  rw [← h1, hinv]

end Main

end QuantumWeight.PBWCrystal.G2
