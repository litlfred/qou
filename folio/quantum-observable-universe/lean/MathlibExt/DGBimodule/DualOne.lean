import MathlibExt.DGBimodule.DehomFunctor
import MathlibExt.DGBimodule.Divide
import MathlibExt.DGBimodule.FiniteSub
import MathlibExt.DGBimodule.GradedModule

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Duality at `s = 1`, `t = 1`

`I` is a bounded complex of injectives over `S` with finitely generated cohomology, on which `s` and `t` act in the same
way, and `T = RHom_S (I, I)`. If `Y` is `I` at `s = 1`, `t = 1`, then `B = RHom_A (Y, Y)` (`IsDehom.dualLeft`).
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

/-- Statements about `(C_s)_0` can be checked on the classes of homogeneous elements of even degree. -/
theorem atOne_induction (hS : IsPointOne 𝒮 s πS) (C : BiCpx 𝒮 (gr₁ R)) {p : (C.atOne (𝒜 := 𝒜) hS).X → Prop} (p0 : p 0)
    (pa : ∀ x y, p x → p y → p (x + y)) (ph : ∀ (q n : ℤ), ∀ x ∈ C.gr (q, 2 * n), p (dc 𝒜 C hS x)) (z) : p z := by
  refine induction (BiCpx.internal _) p0 pa (fun i z hz => ?_) z
  obtain ⟨N, hN⟩ := (isDehom_dc (𝒜 := 𝒜) C hS).rep i.1 z hz
  obtain ⟨x, hx, rfl⟩ := hN N le_rfl
  exact ph _ _ x hx

/-- A map from `C` to a complex over `A` that is linear over `S` factors through `(C_s)_0`. -/
theorem exists_ofC (hS : IsPointOne 𝒮 s πS) {C : BiCpx 𝒮 (gr₁ R)} (hC : ∀ c : C.X, t₁ R • c = s • c) {Y : BiCpx 𝒜 ℬ}
    {g : C.X →ₗ[R] Y.X} (h1 : ∀ (u : S) c, g (u • c) = πS u • g c) {m : ℤ}
    (h2 : ∀ p n, ∀ c ∈ C.gr (p, n), g c ∈ Y.gr (p + m, ())) :
    ∃ g' : (C.atOne (𝒜 := 𝒜) hS).X →ₗ[R] Y.X, IsMap (C.atOne (𝒜 := 𝒜) hS) Y g' m () ∧
      ∀ (p n : ℤ), ∀ c ∈ C.gr (p, 2 * n), g' (dc 𝒜 C hS c) = g c := by
  have hev : ∀ x, evn C (s • t₁ R • x) = s • t₁ R • evn C x := fun x => by
    refine LinearMap.congr_fun (hom_ext C.internal (f := evn C ∘ₗ Algebra.lsmul R R C.X s ∘ₗ Algebra.lsmul R R C.X (t₁ R))
      (g := (Algebra.lsmul R R C.X s ∘ₗ Algebra.lsmul R R C.X (t₁ R)) ∘ₗ evn C) fun i x hx => ?_) x
    change evn C (s • t₁ R • x) = s • t₁ R • evn C x
    rw [evn_apply hx, evn_apply (i := (i.1, 1 + (1 + i.2))) (C.left_mem hS.mem (C.right_mem (pt₁ R).mem hx))]
    by_cases hi : i.2 % 2 = 0
    · rw [if_pos hi, if_pos (by change (1 + (1 + i.2)) % 2 = 0; omega)]
    · rw [if_neg hi, if_neg (by change ¬ (1 + (1 + i.2)) % 2 = 0; omega), smul_zero, smul_zero]
  have hk : Dehom.rel C s (t₁ R) ≤ LinearMap.ker (g ∘ₗ evn C) := Dehom.rel_le (fun x => by
      rw [LinearMap.mem_ker, LinearMap.comp_apply, map_sub, map_sub, hev, hC, h1, h1, hS.map_eq, one_smul, one_smul, sub_self])
    fun p n x hx => by
      rw [LinearMap.mem_ker, LinearMap.comp_apply, evn_apply hx, if_neg (by change ¬ (2 * n + 1) % 2 = 0; omega), map_zero]
  let f : (C.atOne (𝒜 := 𝒜) hS).X →ₗ[R] Y.X := (Dehom.rel C s (t₁ R)).liftQ _ hk
  have hf : ∀ {i : ℤ × ℤ}, ∀ x ∈ C.gr i, i.2 % 2 = 0 → f (dc 𝒜 C hS x) = g x := fun x hx hi => by
    change g (evn C x) = _
    rw [evn_apply hx, if_pos hi]
  refine ⟨f, ⟨fun a z => ?_, fun p _ z hz => ?_⟩, fun p n x hx => hf x hx (by change (2 * n) % 2 = 0; omega)⟩
  · refine atOne_induction hS C (p := fun z => f (a • z) = a • f z) (by simp only [smul_zero, map_zero])
      (fun x y hx hy => by simp only [smul_add, map_add, hx, hy]) (fun q n x hx => ?_) z
    obtain ⟨m, u, hu, rfl⟩ := hS.exists_homogeneous a
    rw [(isDehom_dc (𝒜 := 𝒜) C hS).left m u hu]
    have hp : ∀ (m : ℕ) (x : C.X), (t₁ R) ^ m • x = s ^ m • x := fun m x => by
      induction m with
      | zero => rw [pow_zero, pow_zero, one_smul, one_smul]
      | succ m ih => rw [pow_succ', pow_succ', mul_smul, mul_smul, ih, hC]
    rw [hp, hf (i := (q, m + (m + 2 * n))) _ (C.left_mem hu (C.left_mem (hS.pow_mem m) hx))
      (by change ((m : ℤ) + (m + 2 * n)) % 2 = 0; omega), hf (i := (q, 2 * n)) _ hx (by change (2 * n) % 2 = 0; omega),
      h1, h1, map_pow, hS.map_eq, one_pow, one_smul]
  · obtain ⟨N, hN⟩ := (isDehom_dc (𝒜 := 𝒜) C hS).rep p z hz
    obtain ⟨x, hx, rfl⟩ := hN N le_rfl
    rw [hf (i := (p, 2 * N)) x hx (by change (2 * N) % 2 = 0; omega)]
    exact h2 _ _ x hx

namespace IsDehom

variable {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {I : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : I.X →ₗ[R] Y.X}

theorem bounded (h : IsDehom hS hT I Y δ) (hb : I.Bounded) : Y.Bounded := by
  obtain ⟨n, hn⟩ := hb
  refine ⟨n, fun p _ hp => ?_⟩
  rw [eq_bot_iff]
  intro y hy
  obtain ⟨N, hN⟩ := h.rep p y hy
  obtain ⟨x, hx, rfl⟩ := hN N le_rfl
  rw [hn p _ hp, Submodule.mem_bot] at hx
  rw [hx, map_zero]; exact zero_mem _

/-- Multiplication by `s^k t^k`, as a map of degree `2 k`. -/
theorem isMap_st {T₁ : Type u} [Ring T₁] [Algebra R T₁] {𝒯₁ : ℤ → Submodule R T₁} {C : BiCpx 𝒮 𝒯₁} (hS : IsPointOne 𝒮 s πS)
    (hT : IsPointOne 𝒯 t πT) {Φ : C.X →ₗ[R] I.X} {m N : ℤ} (hΦ : IsMap C I Φ m (2 * N)) (k : ℕ) :
    IsMap C I (Algebra.lsmul R R I.X (s ^ k) ∘ₗ Algebra.lsmul R R I.X (t ^ k) ∘ₗ Φ) m (2 * (N + k)) where
  left a x := by
    change s ^ k • t ^ k • Φ (a • x) = a • s ^ k • t ^ k • Φ x
    rw [hΦ.left, ← smul_comm a (t ^ k), smul_smul, smul_smul, hS.pow_central]
  deg p l x hx := by
    have := I.left_mem (hS.pow_mem k) (I.right_mem (hT.pow_mem k) (hΦ.deg p l x hx))
    rwa [show (k : ℤ) + (k + (l + 2 * N)) = l + 2 * (N + k) by ring] at this

variable (h : IsDehom hS hT I Y δ)
include h

/-- A cocycle of `Hom_S (C, Y)` lifts to a cocycle of `Hom_S (C, I)`, for `C` finitely generated. -/
theorem exists_lift_cocycle [IsNoetherianRing S] {T₁ : Type u} [Ring T₁] [Algebra R T₁] {𝒯₁ : ℤ → Submodule R T₁}
    {C : BiCpx 𝒮 𝒯₁} [Module.Finite S C.X] {m : ℤ} {f : C.X →ₗ[R] Y.X} (h1 : ∀ (u : S) c, f (u • c) = πS u • f c)
    (h2 : ∀ p n, ∀ c ∈ C.gr (p, n), f c ∈ Y.gr (p + m, ())) (hd : ∀ x, Y.d (f x) = (eps m : R) • f (C.d x)) :
    ∃ N : ℕ, ∃ Φ : C.X →ₗ[R] I.X, IsMap C I Φ m (2 * N) ∧ (∀ x, I.d (Φ x) = (eps m : R) • Φ (C.d x)) ∧
      ∀ c, kap s t δ (2 * N) (Φ c) = f c := by
  obtain ⟨N₀, hN⟩ := h.exists_lift C h1 h2
  obtain ⟨Φ, a1, a2, a3⟩ := hN (max N₀ 0) (le_max_left _ _)
  obtain ⟨N, hNN⟩ := Int.eq_ofNat_of_zero_le (le_max_right N₀ 0)
  rw [hNN] at a2 a3
  have hΦ : IsMap C I Φ m (2 * N) := ⟨a1, a2⟩
  have hE := ((IsMap.d I).comp hΦ rfl (add_zero _)).sub
    ((hΦ.comp (IsMap.d C) (by ring : 1 + m = m + 1) (zero_add _)).smul (eps m : R))
  obtain ⟨k, hk⟩ := h.exists_kill C hE.left hE.deg fun c => by
    change kap s t δ (2 * N) (I.d (Φ c) - (eps m : R) • Φ (C.d c)) = 0
    rw [map_sub, map_smul, h.kap_d, a3, a3, hd, sub_self]
  refine ⟨N + k, _, by push_cast; exact isMap_st hS hT hΦ k, fun x => ?_, fun c => ?_⟩
  · change I.d (s ^ k • t ^ k • Φ x) = (eps m : R) • s ^ k • t ^ k • Φ (C.d x)
    have := hk x
    change s ^ k • t ^ k • (I.d (Φ x) - (eps m : R) • Φ (C.d x)) = 0 at this
    rw [smul_sub, smul_sub, sub_eq_zero] at this
    rw [I.d_left, I.d_right, this, smul_comm (t ^ k), smul_comm (s ^ k) (eps m : R)]
  · change kap s t δ (2 * (N + k : ℕ)) (s ^ k • t ^ k • Φ c) = f c
    rw [← a3, show (2 * ((N + k : ℕ) : ℤ)) = 2 * N + 2 * k by push_cast; ring, h.kap_st]

/-- **Duality at `s = 1`, `t = 1`.** -/
theorem dualLeft [IsNoetherianRing S] (hA : ∀ a, a ∈ 𝒜 ()) (hB : ∀ b, b ∈ ℬ ()) (hI : I.InjectiveLeft) (hb : I.Bounded)
    (hfg : I.FGLeft) (hst : Same I s t) (hd : I.DualLeft) : Y.DualLeft := by
  have hSi := hS.graded.internal
  have hAi : IsInternal 𝒜 := isInternal_of_proj (eq_top_iff.2 fun a _ => Submodule.mem_iSup_of_mem () (hA a))
    (fun _ => LinearMap.id) (fun _ _ _ => rfl) fun _ _ h => (h rfl).elim
  have hYi := h.injectiveLeft hA hI
  have hYb := h.bounded hb
  obtain ⟨C, hCf, hCt, ι, hι⟩ := exists_finite_subcomplex hS hb hfg
  let ρ : BiCpx.Hom (C.atOne (𝒜 := 𝒜) hS) Y.overR := h.toY.comp (dehomMap hS (pt₁ R) ι)
  have hρ : ρ.IsQuasiIso := (h.toY_isQuasiIso hst).comp (dehomMap_isQuasiIso hS (pt₁ R) hι)
  have hρc : ∀ (p n : ℤ), ∀ c ∈ C.gr (p, 2 * n), ρ.f (dc 𝒜 C hS c) = kap s t δ 0 (ι.f c) := fun p n c hc => by
    change h.toY.f (dc 𝒜 (I.viaS hS) hS (ι.f c)) = _
    exact h.toY_dc (ι.mem hc)
  have hιM : ∀ {φ : I.X →ₗ[R] I.X} {m : ℤ} {g : ℤ}, IsMap I I φ m g → IsMap C I (φ ∘ₗ ι.f) m g := fun hφ =>
    ⟨fun a c => (congrArg _ (ι.left a c)).trans (hφ.left a _), fun p l c hc => hφ.deg p l _ (ι.mem hc)⟩
  -- a map with values in `Y` from a map with values in `I`
  have hkM : ∀ {φ : C.X →ₗ[R] I.X} {m e : ℤ} {g : ℤ}, IsMap C I φ m g →
      (∀ (u : S) c, (kap s t δ e ∘ₗ φ) (u • c) = πS u • (kap s t δ e ∘ₗ φ) c) ∧
        ∀ p n, ∀ c ∈ C.gr (p, n), (kap s t δ e ∘ₗ φ) c ∈ Y.gr (p + m, ()) := fun {φ m e g} hφ =>
    ⟨fun u c => (congrArg _ (hφ.left u c)).trans (h.kap_left e u _), fun p n c hc =>
      h.kap_mem (i := (p + m, n + g)) (hφ.deg p n c hc)⟩
  have hid : IsMap C I ι.f 0 0 := ⟨ι.left, fun p l c hc => by rw [add_zero, add_zero]; exact ι.mem hc⟩
  -- the end of both parts: a homotopy on `C` gives a homotopy on `Y`
  have fin : ∀ {m : ℤ} {φ : Y.X →ₗ[R] Y.X}, IsMap Y Y φ m () → (∀ x, Y.d (φ x) = (eps m : R) • φ (Y.d x)) →
      ∀ {g : C.X →ₗ[R] Y.X}, (∀ (u : S) c, g (u • c) = πS u • g c) →
        (∀ p n, ∀ c ∈ C.gr (p, n), g c ∈ Y.gr (p + (m - 1), ())) →
        (∀ c, φ (kap s t δ 0 (ι.f c)) = Y.d (g c) + (eps m : R) • g (C.d c)) →
        ∃ ψ : Y.X →ₗ[R] Y.X, IsMap Y Y ψ (m - 1) () ∧ ∀ x, φ x = Y.d (ψ x) + (eps m : R) • ψ (Y.d x) := by
    intro m φ hφ hφd g g1 g2 g3
    obtain ⟨g', b1, b2⟩ := exists_ofC (𝒜 := 𝒜) hS hCt g1 g2
    obtain ⟨ψ, c1, c2⟩ := inj_homotopic (J := Y) (ρ := ρ) (φ := φ) (m := m) (g := ()) hAi hYi hYb hρ
      ⟨hφ.left, hφ.deg⟩ hφd b1 fun z => by
        refine atOne_induction hS C (p := fun z => φ (ρ.f z) = Y.d (g' z) + (eps m : R) • g' (BiCpx.d _ z)) ?_ ?_ ?_ z
        · simp only [map_zero, smul_zero, add_zero]
        · intro x y hx hy
          simp only [map_add, smul_add, hx, hy]; abel
        · intro p n c hc
          rw [(isDehom_dc (𝒜 := 𝒜) C hS).d, b2 p n c hc, b2 (p + 1) n _ (C.d_mem hc), hρc p n c hc]
          exact g3 c
    exact ⟨ψ, ⟨c1.left, c1.deg⟩, c2⟩
  have heps : ∀ (m : ℤ) (x : Y.X), m.negOnePow • x = (eps m : R) • x := fun m x => by
    rw [eps, Int.cast_smul_eq_zsmul]; rfl
  refine ⟨fun m g φ hφ hφd => ?_, fun g b _ hψ => ?_⟩
  · -- every cocycle is the action of an element of `B`
    let φR : Y.X →ₗ[R] Y.X := φ.restrictScalars R
    have hφR : IsMap Y Y φR m () := ⟨map_smul φ, fun p l x hx => hφ p l x hx⟩
    have hφd' : ∀ x, Y.d (φR x) = (eps m : R) • φR (Y.d x) := fun x => by rw [← heps]; exact hφd x
    obtain ⟨f1, f2⟩ := hkM (e := 0) hid
    obtain ⟨N, Φ, a1, a2, a3⟩ := h.exists_lift_cocycle (C := C) (m := m) (f := φR ∘ₗ kap s t δ 0 ∘ₗ ι.f)
      (fun u c => (congrArg φ (f1 u c)).trans (map_smul φ _ _))
      (fun p n c hc => by have := f2 p n c hc; rw [add_zero] at this; exact hφ p () _ this)
      fun c => by
        change Y.d (φR (kap s t δ 0 (ι.f c))) = (eps m : R) • φR (kap s t δ 0 (ι.f (C.d c)))
        rw [hφd', ← h.kap_d]; exact congrArg (fun z => (eps m : R) • φR (kap s t δ 0 z)) (ι.comm c).symm
    obtain ⟨Φ₁, b1, b2, χ, b3, b4⟩ := extend_cocycle (J := I) hSi hI hb hι a1 a2
    obtain ⟨b, hb', hm, ψ, c1, c2⟩ := hd.exists_right (φ := Φ₁) ⟨b1.left, b1.deg⟩ b2
    obtain ⟨b₀, d1, d2, ⟨ψ₀, d3, d4⟩, r, w, d5, d6⟩ := exists_divide hSi hT.graded hI hb hd (hS.pow_mem N) (hS.pow_central N)
      (hT.pow_mem N) (hT.pow_central N) (hst.pow N)
    have hbn : b ∈ 𝒯 (2 * N : ℕ) := by push_cast; exact hb'
    have hwb : w * b ∈ 𝒯 (r * N + 2 * N : ℕ) := by rw [Nat.cast_add]; exact hT.graded.mul_mem d5 hbn
    -- the element of `B`
    set e : ℤ := 2 * (r * N + 2 * N : ℕ) with he
    have k1 : ∀ x : I.X, πT (w * b) • kap s t δ 0 x = kap s t δ e ((w * b) • x) := fun x => by
      rw [h.kap_right e hwb, he, sub_self]
    let ξ : I.X →ₗ[R] I.X := ψ₀ ∘ₗ Algebra.lsmul R R I.X (w * b)
    have hξ : IsMap I I ξ (-1) (((r * N + 2 * N : ℕ) : ℤ) + N) := d3.comp (IsMap.right_mul hwb) (zero_add _) rfl
    have k2 : ∀ x : I.X, kap s t δ (2 * N) (b • x) = kap s t δ e ((w * b) • x) -
        (Y.d (kap s t δ e (ξ x)) + kap s t δ e (ξ (I.d x))) := fun x => by
      have e1 : kap s t δ (2 * N) (b • x) = kap s t δ e (t ^ (N * (r + 1)) • b • x) := by
        rw [h.kap_right e (hT.pow_mem _), map_pow, hT.map_eq, one_pow, one_smul,
          show e - 2 * ((N * (r + 1) : ℕ) : ℤ) = 2 * N by rw [he]; push_cast; ring]
      have e2 : t ^ (N * (r + 1)) • b • x = b₀ • (w * b) • x := by
        rw [pow_mul, d6, smul_smul, smul_smul, mul_assoc, ← mul_assoc b₀, d2 w, mul_assoc]
      have e3 : kap s t δ e ((w * b) • x) = kap s t δ e (s ^ N • (w * b) • x) := by
        rw [h.kap_left, map_pow, hS.map_eq, one_pow, one_smul]
      rw [e1, e2, e3, d4, map_add, map_add, h.kap_d, I.d_right]
      change _ = _ + (_ + _) - (Y.d (kap s t δ e (ψ₀ ((w * b) • x))) + kap s t δ e (ψ₀ ((w * b) • I.d x)))
      abel
    let b' : B := πT (w * b)
    have hm' : (m = 0) ∨ ((w * b) = 0) := by
      by_cases h0 : m = 0
      · exact .inl h0
      · exact .inr (by rw [hm h0, mul_zero])
    have hξm : IsMap I I ξ (m - 1) (((r * N + 2 * N : ℕ) : ℤ) + N) := by
      obtain h0 | h0 := hm'
      · subst h0; exact hξ
      · have : ξ = 0 := LinearMap.ext fun x => by
          change ψ₀ ((w * b) • x) = 0
          rw [h0, zero_smul, map_zero]
        rw [this]; exact IsMap.zero _ _ _ _
    have hξe : ∀ x, kap s t δ e (ξ x) = (eps m : R) • kap s t δ e (ξ x) := fun x => by
      obtain h0 | h0 := hm'
      · rw [h0, eps_zero, one_smul]
      · have : ξ x = 0 := by
          change ψ₀ ((w * b) • x) = 0
          rw [h0, zero_smul, map_zero]
        rw [this, map_zero, smul_zero]
    let βR : Y.X →ₗ[R] Y.X := Algebra.lsmul R R Y.X b'
    have hβ : IsMap Y Y βR m () := by
      obtain h0 | h0 := hm'
      · subst h0; exact IsMap.right_mul (hB b')
      · have : βR = 0 := LinearMap.ext fun x => by
          change πT (w * b) • x = 0
          rw [h0, map_zero, zero_smul]
        rw [this]; exact IsMap.zero _ _ _ _
    have hβe : ∀ x : Y.X, b' • x = (eps m : R) • b' • x := fun x => by
      obtain h0 | h0 := hm'
      · rw [h0, eps_zero, one_smul]
      · have : b' = 0 := by change πT (w * b) = 0; rw [h0, map_zero]
        rw [this, zero_smul, smul_zero]
    let ψS : I.X →ₗ[R] I.X := ψ
    have hψS : IsMap I I ψS (m - 1) (2 * N) := ⟨c1.left, c1.deg⟩
    obtain ⟨g1, g2⟩ := hkM (e := 2 * N) (b3.add (hιM hψS))
    obtain ⟨g3, g4⟩ := hkM (e := e) (hιM hξm)
    obtain ⟨ψ', p1, p2⟩ := fin (m := m) (φ := φR - βR) (hφR.sub hβ) (fun x => by
        change Y.d (φR x - b' • x) = (eps m : R) • (φR (Y.d x) - b' • Y.d x)
        rw [map_sub, hφd', smul_sub, ← hβe, Y.d_right])
      (g := kap s t δ (2 * N) ∘ₗ (χ + ψS ∘ₗ ι.f) - kap s t δ e ∘ₗ (ξ ∘ₗ ι.f))
      (fun u c => by
        rw [LinearMap.sub_apply, g1, g3, ← smul_sub]; rfl)
      (fun p n c hc => sub_mem (g2 p n c hc) (g4 p n c hc)) fun c => by
        change φR (kap s t δ 0 (ι.f c)) - b' • kap s t δ 0 (ι.f c) =
          Y.d (kap s t δ (2 * N) (χ c + ψ (ι.f c)) - kap s t δ e (ξ (ι.f c))) +
            (eps m : R) • (kap s t δ (2 * N) (χ (C.d c) + ψ (ι.f (C.d c))) - kap s t δ e (ξ (ι.f (C.d c))))
        have q1 : φR (kap s t δ 0 (ι.f c)) = kap s t δ (2 * N) (Φ c) := (a3 c).symm
        have q2 : Φ₁ (ι.f c) = _ := c2 (ι.f c)
        have q3 : ι.f (C.d c) = I.d (ι.f c) := ι.comm c
        rw [q1, b4, q2, q3, k1]
        simp only [map_add, map_sub, map_smul, smul_add, smul_sub, h.kap_d, k2, ← hξe]
        abel
    refine ⟨b', hB b', fun h0 => ?_, ⟨⟨ψ', map_add ψ'⟩, p1.left⟩, p1.deg, fun x => ?_⟩
    · change πT (w * b) = 0
      rw [hm h0, mul_zero, map_zero]
    · rw [heps]
      exact sub_eq_iff_eq_add'.1 (p2 x)
  · -- an element of `B` that is homotopic to zero is zero
    obtain ⟨ψ, hψ1, hψ2⟩ := hψ
    obtain ⟨M, u, hu, rfl⟩ := hT.exists_homogeneous b
    let ψR : Y.X →ₗ[R] Y.X := ψ.restrictScalars R
    obtain ⟨f1, f2⟩ := hkM (e := 0) hid
    obtain ⟨N₀, hN⟩ := h.exists_lift C (m := -1) (f := ψR ∘ₗ kap s t δ 0 ∘ₗ ι.f)
      (fun u c => (congrArg ψ (f1 u c)).trans (map_smul ψ _ _))
      (fun p n c hc => by have := f2 p n c hc; rw [add_zero] at this; exact hψ1 p () _ this)
    obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (le_max_right N₀ 0)
    obtain ⟨Ψ, a1, a2, a3⟩ := hN ((M + j : ℕ) : ℤ) (by have := le_max_left N₀ 0; push_cast; omega)
    have hΨ : IsMap C I Ψ (-1) (2 * ((M + j : ℕ) : ℤ)) := ⟨a1, a2⟩
    -- `s^N t^(N-M) u`
    have hU : ∀ k : ℕ, IsMap I I (Algebra.lsmul R R I.X (s ^ (M + j + k)) ∘ₗ Algebra.lsmul R R I.X (t ^ (j + k) * u)) 0
        (2 * ((M + j + k : ℕ) : ℤ)) := fun k =>
      ⟨fun a x => by
        change s ^ (M + j + k) • (t ^ (j + k) * u) • a • x = a • s ^ (M + j + k) • (t ^ (j + k) * u) • x
        rw [← smul_comm a, smul_smul, smul_smul, hS.pow_central],
      fun p l x hx => by
        have := I.left_mem (hS.pow_mem (M + j + k)) (I.right_mem (hT.graded.mul_mem (hT.pow_mem (j + k)) hu) hx)
        rwa [show ((M + j + k : ℕ) : ℤ) + (((j + k : ℕ) : ℤ) + M + l) = l + 2 * ((M + j + k : ℕ) : ℤ) by push_cast; ring,
          ← add_zero p] at this⟩
    have hE := (((IsMap.d I).comp hΨ (by ring : -1 + 1 = (0 : ℤ)) (add_zero _)).add
      (hΨ.comp (IsMap.d C) (by ring : 1 + -1 = (0 : ℤ)) (zero_add _))).sub (hιM (hU 0))
    obtain ⟨k, hk⟩ := h.exists_kill C hE.left hE.deg fun c => by
      change kap s t δ (2 * ((M + j : ℕ) : ℤ)) (I.d (Ψ c) + Ψ (C.d c) - s ^ (M + j + 0) • (t ^ (j + 0) * u) • (show I.X from ι.f c)) = 0
      have q3 : ι.f (C.d c) = I.d (ι.f c) := ι.comm c
      have q4 : kap s t δ (2 * ((M + j : ℕ) : ℤ)) (s ^ (M + j + 0) • (t ^ (j + 0) * u) • (show I.X from ι.f c)) =
          πT u • kap s t δ 0 (ι.f c) := by
        rw [h.kap_left, map_pow, hS.map_eq, one_pow, one_smul, mul_smul, h.kap_right _ (hT.pow_mem _), map_pow, hT.map_eq,
          one_pow, one_smul, h.kap_right _ hu]
        rw [show 2 * ((M + j : ℕ) : ℤ) - 2 * ((j + 0 : ℕ) : ℤ) - 2 * (M : ℤ) = 0 by push_cast; ring]
      rw [map_sub, map_add, h.kap_d, a3, a3, q4]
      change Y.d (ψ (kap s t δ 0 (ι.f c))) + ψ (kap s t δ 0 (ι.f (C.d c))) - _ = 0
      rw [q3, h.kap_d, hψ2, sub_self]
    obtain ⟨ψ₁', p1, p2⟩ := inj_homotopic (J := I) hSi hI hb hι (m := 0) (φ := Algebra.lsmul R R I.X (s ^ (M + j + k)) ∘ₗ
      Algebra.lsmul R R I.X (t ^ (j + k) * u)) ⟨(hU k).left, (hU k).deg⟩ (fun (x : I.X) => by
        change I.d (s ^ (M + j + k) • (t ^ (j + k) * u) • x) = (eps 0 : R) • s ^ (M + j + k) • (t ^ (j + k) * u) • I.d x
        rw [eps_zero, one_smul, I.d_left, I.d_right])
      (by have := isMap_st hS hT hΨ k; rw [← Nat.cast_add] at this; exact this) fun c => by
        change s ^ (M + j + k) • (t ^ (j + k) * u) • (show I.X from ι.f c) =
          I.d (s ^ k • t ^ k • Ψ c) + (eps 0 : R) • s ^ k • t ^ k • Ψ (C.d c)
        have := hk c
        change s ^ k • t ^ k • (I.d (Ψ c) + Ψ (C.d c) - s ^ (M + j + 0) • (t ^ (j + 0) * u) • (show I.X from ι.f c)) = 0 at this
        rw [smul_sub, smul_sub, sub_eq_zero, smul_add, smul_add, add_zero, add_zero] at this
        rw [eps_zero, one_smul, I.d_left, I.d_right, this, ← smul_comm (s ^ (M + j)) (t ^ k), smul_smul, smul_smul,
          ← pow_add, ← mul_assoc, ← pow_add, add_comm k, add_comm k]
    let ψ₁ : I.X →ₗ[R] I.X := ψ₁'
    obtain ⟨b₀, d1, d2, ⟨ψ₀, d3, d4⟩, r, w, d5, d6⟩ := exists_divide hSi hT.graded hI hb hd (hS.pow_mem (M + j + k))
      (hS.pow_central _) (hT.pow_mem (M + j + k)) (hT.pow_central _) (hst.pow _)
    have hv : t ^ (j + k) * u ∈ 𝒯 ((j + k : ℕ) + M) := hT.graded.mul_mem (hT.pow_mem _) hu
    have h0 : b₀ * (t ^ (j + k) * u) = 0 := by
      have e2 := d3.comp (IsMap.right_mul (Y := I) hv) (zero_add _) rfl
      refine hd.eq_zero (g := ((M + j + k : ℕ) : ℤ) + ((j + k : ℕ) + M)) (hT.graded.mul_mem d1 hv)
        (ψ := ψ₁ - ψ₀ ∘ₗ Algebra.lsmul R R I.X (t ^ (j + k) * u)) (IsMap.sub ?_ ?_) fun x => ?_
      · have : IsMap I I ψ₁ _ _ := ⟨p1.left, p1.deg⟩
        rwa [zero_sub, show 2 * ((M + j + k : ℕ) : ℤ) = ((M + j + k : ℕ) : ℤ) + ((j + k : ℕ) + M) by push_cast; ring] at this
      · rwa [add_comm (((j + k : ℕ) : ℤ) + M)] at e2
      · have e3 : s ^ (M + j + k) • (t ^ (j + k) * u) • x = I.d (ψ₁ x) + (eps 0 : R) • ψ₁ (I.d x) := p2 x
        rw [d4, eps_zero, one_smul] at e3
        change _ = I.d (ψ₁ x - ψ₀ ((t ^ (j + k) * u) • x)) + (ψ₁ (I.d x) - ψ₀ ((t ^ (j + k) * u) • I.d x))
        rw [mul_smul, map_sub, eq_sub_of_add_eq e3, I.d_right]; abel
    have h1 : πT ((t ^ (M + j + k)) ^ (r + 1) * (t ^ (j + k) * u)) = 0 := by rw [d6, mul_assoc, h0, mul_zero, map_zero]
    rwa [map_mul, map_mul, map_pow, map_pow, map_pow, hT.map_eq, one_pow, one_pow, one_pow, one_mul, one_mul] at h1

end IsDehom

end MathlibExt.DGBimodule
