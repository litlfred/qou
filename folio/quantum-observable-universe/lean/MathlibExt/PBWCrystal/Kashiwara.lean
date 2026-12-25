import MathlibExt.PBWCrystal.DividedPower

/-!
# Kashiwara's operators, `L(∞)` and `B(∞)`

Let `U = U_q^-(C)`. For a vertex `i`, Kashiwara's operator `e'_i` is the `K`-linear map with

  `e'_i(1) = 0`,  `e'_i(F_j x) = δ_{ij} x + q^{−(α_i, α_j)} F_j e'_i(x)`,

and `f̃_i` is the `K`-linear map with `f̃_i(F_i^{(n)} u) = F_i^{(n+1)} u` whenever `e'_i(u) = 0`
(`KashiwaraOps`). Then

* `Linf S q f̃` is the `S`-span of all `f̃_{i₁} ⋯ f̃_{i_r} · 1`: this is `L(∞)`;
* `Binf S q f̃` is the set of the classes of these elements in `U / q L(∞)`: this is `B(∞)`.

`crystal_of_compare` is the general rank-two argument. Take two bases `B`, `B'` of `U` that span the same
lattice and agree modulo `q` through a bijection `M` of labels. If `f̃_1` adds `1` to one label of `B`
and `f̃_2` adds `1` to one label of `B'`, and every nonzero label is reached this way, then the
common lattice is `L(∞)`, and the classes of `B` (and of `B'`) are `B(∞)`, each element once.

-- Ref: Kashiwara, *On crystal bases of the q-analogue of universal enveloping algebras*, §3
-/

namespace QuantumWeight.PBWCrystal

open Submodule UqMinus

section Def

variable {I : Type*} [DecidableEq I] {K : Type*} [CommRing K]

/-- Kashiwara's operators `e'_i` and `f̃_i` on `U_q^-(C)`. -/
structure KashiwaraOps (C : SymmCartan I) (q : Kˣ) (i : I) where
  /-- `e'_i`. -/
  e : UqMinus C q →ₗ[K] UqMinus C q
  /-- `f̃_i`. -/
  f : UqMinus C q →ₗ[K] UqMinus C q
  e_one : e 1 = 0
  e_F_mul : ∀ j x, e (F C q j * x) =
    (if i = j then x else 0) + ((q ^ (-((C.d i : ℤ) * C.A i j)) : Kˣ) : K) • (F C q j * e x)
  f_dp : ∀ n u, e u = 0 →
    f (dp (q ^ C.d i) (F C q i) n * u) = dp (q ^ C.d i) (F C q i) (n + 1) * u

end Def

variable {I K : Type*} [CommRing K] {U : Type*} [AddCommGroup U] [Module K U]

/-- `f̃_{i₁} ⋯ f̃_{i_r} · x₀`. -/
def word (ft : I → U →ₗ[K] U) (x₀ : U) : List I → U
  | [] => x₀
  | i :: w => ft i (word ft x₀ w)

/-- `q L`. -/
def qLat {S : Subring K} (q : Kˣ) (L : Submodule S U) : Submodule S U :=
  L.map ((LinearMap.lsmul K U (q : K)).restrictScalars S)

/-- `L(∞)`: the `S`-span of all `f̃_{i₁} ⋯ f̃_{i_r} · x₀`. -/
def Linf (S : Subring K) (ft : I → U →ₗ[K] U) (x₀ : U) : Submodule S U :=
  span S (Set.range (word ft x₀))

/-- The class of `x` modulo `q L(∞)`. -/
def cls (S : Subring K) (q : Kˣ) (ft : I → U →ₗ[K] U) (x₀ : U) (x : U) :
    U ⧸ qLat q (Linf S ft x₀) := Submodule.Quotient.mk x

/-- `B(∞)`: the classes of all `f̃_{i₁} ⋯ f̃_{i_r} · x₀` modulo `q L(∞)`. -/
def Binf (S : Subring K) (q : Kˣ) (ft : I → U →ₗ[K] U) (x₀ : U) :
    Set (U ⧸ qLat q (Linf S ft x₀)) :=
  Set.range fun w => cls S q ft x₀ (word ft x₀ w)

variable {S : Subring K} {q : Kˣ}

theorem cls_eq_iff {ft : I → U →ₗ[K] U} {x₀ x y : U} :
    cls S q ft x₀ x = cls S q ft x₀ y ↔ Cong q (Linf S ft x₀) x y := by
  rw [cls, cls, Submodule.Quotient.eq]
  constructor
  · rintro ⟨z, hz, h⟩
    refine ⟨z, hz, ?_⟩
    have : (q : K) • z = x - y := h
    rw [this]; abel
  · rintro ⟨z, hz, h⟩
    refine ⟨z, hz, ?_⟩
    change (q : K) • z = x - y
    rw [h]; abel

/-- What the rank-two argument proves: `L(∞)` is the lattice of both bases, and each element of `B(∞)`
has exactly one label in each basis, the second being `M` of the first. -/
structure IsCrystalPair {ι : Type*} (S : Subring K) (q : Kˣ) (ft : I → U →ₗ[K] U) (x₀ : U)
    (B B' : ι → U) (M : ι → ι) : Prop where
  /-- Saito's theorem for the first word: `L(∞)` is the `S`-span of the PBW basis. -/
  latt_eq : latt S B = Linf S ft x₀
  /-- Saito's theorem for the second word. -/
  latt_eq' : latt S B' = Linf S ft x₀
  /-- Every element of `B(∞)` is the class of one PBW monomial of the first word. -/
  bijOn : Set.BijOn (fun c => cls S q ft x₀ (B c)) Set.univ (Binf S q ft x₀)
  /-- Every element of `B(∞)` is the class of one PBW monomial of the second word. -/
  bijOn' : Set.BijOn (fun c => cls S q ft x₀ (B' c)) Set.univ (Binf S q ft x₀)
  /-- The two labels of one element of `B(∞)` are related by `M`. -/
  transition : ∀ b ∈ Binf S q ft x₀, ∀ c c', cls S q ft x₀ (B c) = b → cls S q ft x₀ (B' c') = b →
    c' = M c

theorem lead_iff {ι W : Type*} {B B' : ι → U} {wt : ι → W} {M : ι → ι}
    (hL : ∀ μ, Lh S B' wt μ = Lh S B wt μ) (hwt : ∀ c, wt (M c) = wt c)
    (hc : ∀ c, Lead S q B wt (B' (M c)) c) {θ : U} {c : ι} :
    Lead S q B' wt θ (M c) ↔ Lead S q B wt θ c := by
  have h := hc c
  unfold Lead at h ⊢
  rw [hL, hwt]
  exact ⟨fun h1 => h1.trans h, fun h1 => h1.trans h.symm⟩

/-- **The rank-two argument.** -/
theorem crystal_of_compare [Nontrivial K] {ι : Type*} (hS : AtZero S q) {wt : ι → ℕ × ℕ}
    (hfin : ∀ μ, {c | wt c = μ}.Finite) {B B' : ι → U} {M : ι → ι}
    (hB : LinearIndependent K B) (hM : Function.Bijective M)
    (hwt : ∀ c, wt (M c) = wt c)
    (hθ : ∀ c, ∃ θ, Lead S q B wt θ c ∧ Lead S q B' wt θ (M c))
    {ft : Fin 2 → U →ₗ[K] U} {s₀ s₁ : ι → ι}
    (hf₀ : ∀ c, ft 0 (B c) = B (s₀ c)) (hf₁ : ∀ c, ft 1 (B' c) = B' (s₁ c))
    (hs₀ : ∀ c, wt (s₀ c) = wt c + (1, 0)) (hs₁ : ∀ c, wt (s₁ c) = wt c + (0, 1))
    {z : ι} (hreach : ∀ c, c = z ∨ (∃ d, c = s₀ d) ∨ ∃ d, M c = s₁ d) :
    IsCrystalPair S q ft (B z) B B' M := by
  obtain ⟨hL, hc⟩ := compare hS hfin hM.2 hwt hθ
  have hiff := fun θ c => lead_iff (θ := θ) (c := c) hL hwt hc
  have h0 : ∀ θ c, Lead S q B wt θ c → Lead S q B wt (ft 0 θ) (s₀ c) := fun θ c h =>
    h.shift hS (ft 0) s₀ (fun d hd => by rw [hs₀, hs₀, hd])
      (fun d _ => by rw [hf₀]; exact Cong.refl _ _)
  have h1 : ∀ θ c, Lead S q B' wt θ c → Lead S q B' wt (ft 1 θ) (s₁ c) := fun θ c h =>
    h.shift hS (ft 1) s₁ (fun d hd => by rw [hs₁, hs₁, hd])
      (fun d _ => by rw [hf₁]; exact Cong.refl _ _)
  -- every word has a leading term
  have hw : ∀ w, ∃ c, Lead S q B wt (word ft (B z) w) c := by
    intro w
    induction w with
    | nil => exact ⟨z, Cong.refl _ _⟩
    | cons i w ih =>
      obtain ⟨c, h⟩ := ih
      match i with
      | 0 => exact ⟨_, h0 _ _ h⟩
      | 1 =>
        obtain ⟨d, hd⟩ := hM.2 (s₁ (M c))
        refine ⟨d, (hiff _ _).1 ?_⟩
        rw [hd]; exact h1 _ _ ((hiff _ _).2 h)
  -- every label is the leading term of a word
  have hl : ∀ n c, (wt c).1 + (wt c).2 = n → ∃ w, Lead S q B wt (word ft (B z) w) c := by
    intro n
    induction n with
    | zero =>
      intro c hn
      rcases hreach c with rfl | ⟨d, rfl⟩ | ⟨d, hd⟩
      · exact ⟨[], Cong.refl _ _⟩
      · rw [hs₀] at hn; simp at hn
      · rw [← hwt, hd, hs₁] at hn; simp at hn
    | succ n ih =>
      intro c hn
      rcases hreach c with rfl | ⟨d, rfl⟩ | ⟨d, hd⟩
      · exact ⟨[], Cong.refl _ _⟩
      · rw [hs₀] at hn
        obtain ⟨w, h⟩ := ih d (by simp at hn; omega)
        exact ⟨0 :: w, h0 _ _ h⟩
      · rw [← hwt, hd, hs₁] at hn
        obtain ⟨d', rfl⟩ := hM.2 d
        obtain ⟨w, h⟩ := ih d' (by rw [hwt] at hn; simp at hn; omega)
        refine ⟨1 :: w, (hiff _ _).1 ?_⟩
        rw [hd]; exact h1 _ _ ((hiff _ _).2 h)
  choose w hw' using fun c => hl _ c rfl
  have e1 : latt S B = Linf S ft (B z) := by
    refine le_antisymm (latt_le fun c => ?_) ?_
    · have := B_mem_Lh S B wt c
      rw [← Lh_eq_of_lead hS hfin hw'] at this
      refine span_mono ?_ this
      rintro _ ⟨d, -, rfl⟩
      exact ⟨w d, rfl⟩
    · rw [Linf, span_le]
      rintro _ ⟨v, rfl⟩
      obtain ⟨c, h⟩ := hw v
      exact Lh_le_latt _ (h.mem hS (B_mem_Lh S B wt c))
  have e2 : latt S B' = latt S B := latt_eq_of_Lh hL
  have hcls : ∀ {θ c}, Lead S q B wt θ c → cls S q ft (B z) θ = cls S q ft (B z) (B c) :=
    fun h => cls_eq_iff.2 (Cong.mono (e1 ▸ Lh_le_latt _) h)
  have hcM : ∀ c, cls S q ft (B z) (B' (M c)) = cls S q ft (B z) (B c) := fun c => hcls (hc c)
  have hinj : ∀ c d, cls S q ft (B z) (B c) = cls S q ft (B z) (B d) → c = d := by
    intro c d h
    rw [cls_eq_iff, ← e1] at h
    exact lead_injective hS hB h
  have hbij : Set.BijOn (fun c => cls S q ft (B z) (B c)) Set.univ (Binf S q ft (B z)) := by
    refine ⟨fun c _ => ⟨w c, hcls (hw' c)⟩, fun c _ d _ h => hinj c d h, ?_⟩
    rintro _ ⟨v, rfl⟩
    obtain ⟨c, h⟩ := hw v
    exact ⟨c, trivial, (hcls h).symm⟩
  refine ⟨e1, e2.trans e1, hbij, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro c _
    obtain ⟨d, rfl⟩ := hM.2 c
    change cls S q ft (B z) (B' (M d)) ∈ _
    rw [hcM]; exact hbij.1 trivial
  · intro c _ d _ h
    obtain ⟨c, rfl⟩ := hM.2 c
    obtain ⟨d, rfl⟩ := hM.2 d
    change cls S q ft (B z) (B' (M c)) = cls S q ft (B z) (B' (M d)) at h
    rw [hcM, hcM] at h
    rw [hinj c d h]
  · intro b hb
    obtain ⟨c, -, h⟩ := hbij.2.2 hb
    exact ⟨M c, trivial, (hcM c).trans h⟩
  · rintro b - c c' h h'
    obtain ⟨d, rfl⟩ := hM.2 c'
    rw [hcM, ← h] at h'
    rw [hinj d c h']

/-- **Transport.** Let `T` be any `K`-linear map out of `U` (for instance `u ↦ X · φ(u) · Y` for an algebra
map `φ`). The images of the two bases still agree modulo `q`, inside the lattice spanned by the image
of the first basis. -/
theorem IsCrystalPair.transport {ι : Type*} {ft : I → U →ₗ[K] U} {x₀ : U} {B B' : ι → U}
    {M : ι → ι} (h : IsCrystalPair S q ft x₀ B B' M) {V : Type*} [AddCommGroup V] [Module K V]
    (T : U →ₗ[K] V) (c : ι) :
    latt S (T ∘ B') = latt S (T ∘ B) ∧ Cong q (latt S (T ∘ B)) (T (B' (M c))) (T (B c)) := by
  have hmap : ∀ (D D' : ι → U), latt S D = latt S D' → ∀ u ∈ latt S D, T u ∈ latt S (T ∘ D') := by
    intro D D' hD u hu
    rw [hD] at hu
    refine map_span T ?_ u hu
    rintro _ ⟨d, rfl⟩
    exact B_mem_latt S (T ∘ D') d
  have e : latt S B' = latt S B := h.latt_eq'.trans h.latt_eq.symm
  refine ⟨le_antisymm (latt_le fun d => hmap B' B e _ (B_mem_latt S B' d))
    (latt_le fun d => hmap B B' e.symm _ (B_mem_latt S B d)), ?_⟩
  obtain ⟨d, -, hd⟩ := h.bijOn'.2.2 (h.bijOn.1 (Set.mem_univ c))
  have hd' := h.transition _ (h.bijOn.1 (Set.mem_univ c)) c d rfl hd
  subst hd'
  have hcong := cls_eq_iff.1 hd
  rw [← h.latt_eq] at hcong
  exact hcong.map T (hmap B B rfl)

end QuantumWeight.PBWCrystal
