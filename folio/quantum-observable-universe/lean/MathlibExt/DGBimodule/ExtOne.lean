import Mathlib.Tactic.LinearCombination
import MathlibExt.DGBimodule.DualOne
import MathlibExt.DGBimodule.GradedLift

/-!
# `Ext` at `s = 1`, `t = 1`

`C` is a finitely generated graded `S`-module with `C / (s - 1) C = M`, and `Y` is `I` at `s = 1`, `t = 1`. A map
`Φ : C → I` of internal degree `g` gives the map `kap (2 g) ∘ Φ : M → Y`, and this is linear for the action of `T`.

* `exists_normal`: up to a coboundary, every cocycle `M → Y` comes from a cocycle `C → I`.
* `exists_coboundary`: if the cocycle `M → Y` of `Φ` is a coboundary, then so is `t^k Φ` for some `k`.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}
  {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {I : BiCpx 𝒮 𝒯} {Y : BiCpx 𝒜 ℬ} {δ : I.X →ₗ[R] Y.X}

theorem IsDehom.kap_rightZ (h : IsDehom hS hT I Y δ) {z g : ℤ} {v : T} (hv : v ∈ 𝒯 z) (x : I.X) :
    kap s t δ (2 * (z + g)) (v • x) = πT v • kap s t δ (2 * g) x := by
  obtain hz | hz := lt_or_ge z 0
  · rw [hT.nonneg z hz, Submodule.mem_bot] at hv
    rw [hv, zero_smul, map_zero, map_zero, zero_smul]
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hz
    rw [h.kap_right _ hv, show 2 * ((n : ℤ) + g) - 2 * n = 2 * g by ring]

variable {C : GrMod 𝒮} {M : Type u} [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M] {π : C.X →ₗ[R] M}

omit [IsScalarTower R A M] in
/-- A map on `C` that is linear over `S` and has values in an `A`-module factors through `M`. -/
theorem exists_descend (hS : IsPointOne 𝒮 s πS) (hπ : Function.Surjective π) (hl : ∀ (u : S) c, π (u • c) = πS u • π c)
    (hk : ∀ c, π c = 0 → ∃ c', c = s • c' - c') {V : Type u} [AddCommGroup V] [Module R V] [Module A V]
    {f : C.X →ₗ[R] V} (hf : ∀ (u : S) c, f (u • c) = πS u • f c) : ∃ χ : M →ₗ[A] V, ∀ c, χ (π c) = f c := by
  have h0 : ∀ c, π c = 0 → f c = 0 := fun c hc => by
    obtain ⟨c', rfl⟩ := hk c hc
    rw [map_sub, hf, hS.map_eq, one_smul, sub_self]
  have h1 : ∀ c c', π c = π c' → f c = f c' := fun c c' e =>
    sub_eq_zero.1 ((map_sub f c c').symm.trans (h0 _ (by rw [map_sub, e, sub_self])))
  choose σ hσ using hπ
  refine ⟨{ toFun := fun m => f (σ m), map_add' := fun m m' => ?_, map_smul' := fun a m => ?_ }, fun c => h1 _ _ (hσ _)⟩
  · rw [← map_add]; exact h1 _ _ (by rw [map_add, hσ, hσ, hσ])
  · obtain ⟨u, rfl⟩ := hS.surjective a
    rw [RingHom.id_apply, ← hf]; exact h1 _ _ (by rw [hl, hσ, hσ])

theorem mapDegree_isMap {Φ : C.X →ₗ[S] I.X} {q g : ℤ} (h : MapDegree C I Φ q g) :
    IsMap (ofGr hS C) I (Φ.restrictScalars R : C.X →ₗ[R] I.X) q g :=
  ⟨map_smul Φ, fun p k x hx => by
    obtain ⟨rfl, hx⟩ | rfl := mem_inZero (gr := C.gr) hx
    · rw [zero_add]; exact h k x hx
    · exact (map_zero Φ).symm ▸ zero_mem _⟩

theorem IsMap.exists_mapDegree {Φ : (ofGr hS C).X →ₗ[R] I.X} {q g : ℤ} (h : IsMap (ofGr hS C) I Φ q g) :
    ∃ Φ' : C.X →ₗ[S] I.X, MapDegree C I Φ' q g ∧ ∀ c, Φ' c = Φ c :=
  ⟨{ toFun := Φ, map_add' := map_add Φ, map_smul' := h.left }, fun k m hm => by
    have := h.deg 0 k m (by change m ∈ inZero C.gr (0, k); rw [inZero_zero]; exact hm)
    rwa [zero_add] at this, fun _ => rfl⟩

variable (h : IsDehom hS hT I Y δ)
include h

omit [IsScalarTower R A M] in
theorem IsDehom.kap_descend (hπ : Function.Surjective π) (hl : ∀ (u : S) c, π (u • c) = πS u • π c)
    (hk : ∀ c, π c = 0 → ∃ c', c = s • c' - c') {Φ : C.X →ₗ[S] I.X} {q g : ℤ} (hΦ : MapDegree C I Φ q g) (e : ℤ) :
    ∃ χ : M →ₗ[A] Y.X, (∀ m, χ m ∈ Y.gr (q, ())) ∧ ∀ c, χ (π c) = kap s t δ e (Φ c) := by
  obtain ⟨χ, hχ⟩ := exists_descend hS hπ hl hk (f := kap s t δ e ∘ₗ Φ.restrictScalars R) fun u c => by
    change kap s t δ e (Φ (u • c)) = _
    rw [map_smul, h.kap_left]; rfl
  refine ⟨χ, fun m => ?_, hχ⟩
  obtain ⟨c, rfl⟩ := hπ m
  rw [hχ]
  refine induction C.internal (p := fun c => kap s t δ e (Φ c) ∈ Y.gr (q, ()))
    (by simp only [map_zero]; exact zero_mem _) (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy)
    (fun k x hx => h.kap_mem (i := (q, k + g)) (hΦ k x hx)) c

variable [IsNoetherianRing S] [Module.Finite S C.X] (hI : I.InjectiveLeft) (hb : I.Bounded) (hst : Same I s t)
  (hd : I.DualLeft)
include hI hb hst hd

/-- **Every cocycle `M → Y` comes from a cocycle `C → I`, up to a coboundary.** -/
theorem IsDehom.exists_normal (hπ : Function.Surjective π) (hl : ∀ (u : S) c, π (u • c) = πS u • π c)
    (hk : ∀ c, π c = 0 → ∃ c', c = s • c' - c') {φ : M →ₗ[A] Y.X} {q : ℤ} (hφ : ∀ m, φ m ∈ Y.gr (q, ()))
    (hφd : ∀ m, Y.d (φ m) = 0) : ∃ g : ℕ, ∃ Φ : C.X →ₗ[S] I.X, MapDegree C I Φ q g ∧ (∀ c, I.d (Φ c) = 0) ∧
      ∃ χ : M →ₗ[A] Y.X, (∀ m, χ m ∈ Y.gr (q - 1, ())) ∧ ∀ c, kap s t δ (2 * g) (Φ c) = φ (π c) + Y.d (χ (π c)) := by
  haveI : Module.Finite S (ofGr hS C).X := inferInstanceAs (Module.Finite S C.X)
  obtain ⟨N, Φ, a1, a2, a3⟩ := h.exists_lift_cocycle (C := ofGr hS C) (m := q)
    (f := (φ.restrictScalars R ∘ₗ π : C.X →ₗ[R] Y.X))
    (fun u c => (congrArg φ (hl u c)).trans (map_smul φ _ _))
    (fun p n c hc => by
      obtain ⟨rfl, hc⟩ | rfl := mem_inZero (gr := C.gr) hc
      · rw [zero_add]; exact hφ _
      · exact (map_zero (φ.restrictScalars R ∘ₗ π)).symm ▸ zero_mem _) fun c => by
      refine (hφd _).trans ?_
      change _ = _ • (φ.restrictScalars R ∘ₗ π) 0
      rw [map_zero, smul_zero]
  have a2 : ∀ c, I.d (Φ c) = 0 := fun c => by
    rw [a2]; change _ • Φ 0 = 0; rw [map_zero, smul_zero]
  obtain ⟨b₀, d1, d2, ⟨ψ₀, d3, d4⟩, r, w, d5, d6⟩ := exists_divide hS.graded.internal hT.graded hI hb hd (hS.pow_mem N)
    (hS.pow_central N) (hT.pow_mem N) (hT.pow_central N) (hst.pow N)
  obtain ⟨Φ', b1, b2⟩ := IsMap.exists_mapDegree ((IsMap.right_mul d5).comp a1 (add_zero q) rfl)
  obtain ⟨Ψ, c1, c2⟩ := IsMap.exists_mapDegree ((IsMap.right_mul d5).comp (d3.comp a1 rfl rfl) (add_zero _) rfl)
  have b2 : ∀ c, Φ' c = w • Φ c := b2
  have c2 : ∀ c, Ψ c = w • ψ₀ (Φ c) := c2
  obtain ⟨χ, e1, e2⟩ := h.kap_descend hπ hl hk c1 (2 * (r * N + 2 * N : ℕ))
  refine ⟨r * N + 2 * N, Φ', ?_, fun c => by erw [b2, I.d_right, a2, smul_zero], χ, ?_, fun c => ?_⟩
  · rwa [show (2 * N : ℤ) + ((r * N : ℕ) : ℤ) = ((r * N + 2 * N : ℕ) : ℤ) by push_cast; ring] at b1
  · rwa [← sub_eq_add_neg] at e1
  · have f1 : kap s t δ (2 * N) (Φ c) = φ (π c) := a3 c
    have f2 : kap s t δ (2 * N) (Φ c) = kap s t δ (2 * (r * N + 2 * N : ℕ)) (t ^ (N * (r + 1)) • Φ c) := by
      rw [h.kap_right _ (hT.pow_mem _), map_pow, hT.map_eq, one_pow, one_smul,
        show 2 * ((r * N + 2 * N : ℕ) : ℤ) - 2 * ((N * (r + 1) : ℕ) : ℤ) = 2 * N by push_cast; ring]
    have f3 : t ^ (N * (r + 1)) • Φ c = s ^ N • w • Φ c - I.d (w • ψ₀ (Φ c)) := by
      have := d4 (Φ c)
      erw [a2, map_zero, add_zero] at this
      rw [pow_mul, d6, mul_smul, smul_comm (s ^ N) w, this, smul_add, I.d_right]; abel
    rw [e2, c2, b2, ← f1, f2, f3, map_sub, h.kap_d, h.kap_left, map_pow, hS.map_eq, one_pow, one_smul]; abel

/-- **If the cocycle `M → Y` of `Φ` is a coboundary, then so is `t^k Φ` for some `k`.** -/
theorem IsDehom.exists_coboundary (hl : ∀ (u : S) c, π (u • c) = πS u • π c) {Φ : C.X →ₗ[S] I.X} {q g : ℤ}
    (hΦ : MapDegree C I Φ q g) (hΦd : ∀ c, I.d (Φ c) = 0) {χ : M →ₗ[A] Y.X} (hχ : ∀ m, χ m ∈ Y.gr (q - 1, ()))
    (he : ∀ c, kap s t δ (2 * g) (Φ c) = Y.d (χ (π c))) :
    ∃ k : ℕ, ∃ Ψ : C.X →ₗ[S] I.X, MapDegree C I Ψ (q - 1) (k + g) ∧ ∀ c, t ^ k • Φ c = I.d (Ψ c) := by
  haveI : Module.Finite S (ofGr hS C).X := inferInstanceAs (Module.Finite S C.X)
  obtain ⟨N₀, hN⟩ := h.exists_lift (ofGr hS C) (m := q - 1) (f := (χ.restrictScalars R ∘ₗ π : C.X →ₗ[R] Y.X))
    (fun u c => (congrArg χ (hl u c)).trans (map_smul χ _ _))
    (fun p n c hc => by
      obtain ⟨rfl, hc⟩ | rfl := mem_inZero (gr := C.gr) hc
      · rw [zero_add]; exact hχ _
      · exact (map_zero (χ.restrictScalars R ∘ₗ π)).symm ▸ zero_mem _)
  obtain ⟨N, hN'⟩ := Int.eq_ofNat_of_zero_le (a := max N₀ (max 0 g)) (by omega)
  obtain ⟨c, hc⟩ := Int.eq_ofNat_of_zero_le (a := N - g) (by omega)
  obtain ⟨Ψ, a1, a2, a3⟩ := hN N (by omega)
  have hΨ : IsMap (ofGr hS C) I Ψ (q - 1) (2 * N) := ⟨a1, a2⟩
  have hΦ' : IsMap (ofGr hS C) I (Φ.restrictScalars R : C.X →ₗ[R] I.X) q g := mapDegree_isMap hΦ
  have hU : IsMap (ofGr hS C) I (Algebra.lsmul R R I.X (s ^ N) ∘ₗ Algebra.lsmul R R I.X (t ^ c) ∘ₗ
      (Φ.restrictScalars R : C.X →ₗ[R] I.X)) q (2 * N) := by
    have := (IsMap.right_mul (hT.pow_mem c)).comp hΦ' (add_zero q) rfl
    refine ⟨fun a x => ?_, fun p l x hx => ?_⟩
    · change s ^ N • t ^ c • Φ (a • x) = a • s ^ N • t ^ c • Φ x
      erw [Φ.map_smul]
      rw [← smul_comm a (t ^ c), smul_smul, smul_smul, hS.pow_central]
    · have := I.left_mem (hS.pow_mem N) (this.deg p l x hx)
      rwa [show (N : ℤ) + (l + (g + c)) = l + 2 * N by omega] at this
  obtain ⟨k, hk⟩ := h.exists_kill (ofGr hS C) (hU.sub ((IsMap.d I).comp hΨ (by ring) (add_zero _))).left
    (hU.sub ((IsMap.d I).comp hΨ (by ring) (add_zero _))).deg fun x => by
      change kap s t δ (2 * N) (s ^ N • t ^ c • Φ x - I.d (Ψ x)) = 0
      erw [map_sub, h.kap_left, map_pow, hS.map_eq, one_pow, one_smul, h.kap_right _ (hT.pow_mem c), map_pow, hT.map_eq,
        one_pow, one_smul, h.kap_d, a3, show 2 * (N : ℤ) - 2 * c = 2 * g by omega, he, sub_eq_zero]
      rfl
  obtain ⟨b₀, d1, d2, ⟨ψ₀, d3, d4⟩, r, w, d5, d6⟩ := exists_divide hS.graded.internal hT.graded hI hb hd
    (hS.pow_mem (N + k)) (hS.pow_central _) (hT.pow_mem (N + k)) (hT.pow_central _) (hst.pow _)
  have hP := (IsMap.right_mul d5).comp (IsMap.sub (g := 2 * ((N + k : ℕ) : ℤ)) (by
      have := isMap_st hS hT hΨ k; rw [← Nat.cast_add] at this; exact this) (by
      have := d3.comp ((IsMap.right_mul (hT.pow_mem (c + k))).comp hΦ' (add_zero q) rfl) (show q + -1 = q - 1 by ring) rfl
      rwa [show g + ((c + k : ℕ) : ℤ) + ((N + k : ℕ) : ℤ) = 2 * ((N + k : ℕ) : ℤ) by push_cast; omega] at this))
    (add_zero _) rfl
  obtain ⟨Ψ', e1, e2⟩ := IsMap.exists_mapDegree hP
  refine ⟨(N + k) * (r + 1) + (c + k), Ψ', ?_, fun x => ?_⟩
  · rwa [show 2 * ((N + k : ℕ) : ℤ) + ((r * (N + k) : ℕ) : ℤ) = (((N + k) * (r + 1) + (c + k) : ℕ) : ℤ) + g by
      push_cast; linear_combination hc] at e1
  · have e2 : Ψ' x = w • (s ^ k • t ^ k • Ψ x - ψ₀ (t ^ (c + k) • Φ x)) := e2 x
    have f1 : s ^ k • t ^ k • (s ^ N • t ^ c • Φ x - I.d (Ψ x)) = 0 := hk x
    have f2 := d4 (t ^ (c + k) • Φ x)
    rw [I.d_right, hΦd, smul_zero, map_zero, add_zero] at f2
    have f3 : s ^ (N + k) • t ^ (c + k) • Φ x = I.d (s ^ k • t ^ k • Ψ x) := by
      rw [smul_sub, smul_sub, sub_eq_zero] at f1
      rw [I.d_left, I.d_right, ← f1, ← smul_comm (s ^ N) (t ^ k), smul_smul, smul_smul (t ^ k), ← pow_add, ← pow_add,
        add_comm k, add_comm k]
    rw [e2, I.d_right, map_sub, ← f3, f2, add_sub_cancel_right, pow_add, pow_mul, d6, mul_smul, mul_smul]

end MathlibExt.DGBimodule
