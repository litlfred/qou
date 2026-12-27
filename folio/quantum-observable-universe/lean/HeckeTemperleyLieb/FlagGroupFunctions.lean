import HeckeTemperleyLieb.FlagsOfSpace

/-!
# Operators on a homogeneous space as functions on the group

A group `G` acts transitively on a finite set `X`; `x₀` is a point and `B` its stabiliser. An operator on
the functions on `X` that commutes with `G` is the same as a function on `G` that is invariant under `B` on
both sides: `groupFn M g` is the coefficient of `M` at `(x₀, g x₀)`.

* `groupFn_mul` : composition of operators is the convolution `(φ * ψ)(g) = ∑ φ(h) ψ(h⁻¹ g)`, where `h`
  runs over representatives of the cosets `h B`. The representatives are a section `s : X → G` of
  `g ↦ g x₀`; the sum does not depend on it (`conv_section`).
* `exists_unique_op` : every function invariant on both sides comes from exactly one such operator.
* `mem_doubleCoset_iff` : for the flags of a module, `g` and `g'` are in the same double coset of `B`
  exactly when `g c` and `g' c` have the same position relative to `c`.
* `iwahori_group_functions` : **Iwahori's theorem in its usual form.** The Hecke algebra is isomorphic to the
  functions on `Aut(V)` invariant under `B` on both sides, with the convolution, and `T_w` goes to the
  characteristic function of the double coset of `w`.
-/

set_option autoImplicit false

namespace QOU.FlagHecke

open MaximalChains MaximalChains.Chain Equiv QOU.LinkCarrier QOU.SchurWeyl.HeckeCoset
  QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.PresTwBasis

section Homogeneous

variable {R G X : Type*} [CommRing R] [Group G] [MulAction G X] [Fintype X] [DecidableEq X]

/-- The operator commutes with the group, in terms of its coefficients. -/
def Equivariant (G : Type*) [Group G] [MulAction G X] (M : Op R X) : Prop :=
  ∀ (g : G) (x y : X), ent M (g • x) (g • y) = ent M x y

/-- The function on the group belonging to an operator. -/
def groupFn (x₀ : X) (M : Op R X) (g : G) : R := ent M x₀ (g • x₀)

/-- Invariance under the stabiliser of `x₀` on both sides. -/
def BiInvariant (x₀ : X) (φ : G → R) : Prop :=
  ∀ b b' g : G, b • x₀ = x₀ → b' • x₀ = x₀ → φ (b * g * b') = φ g

/-- The convolution over the cosets of the stabiliser, with a section `s` as representatives. -/
def conv (s : X → G) (φ ψ : G → R) (g : G) : R := ∑ x, φ (s x) * ψ ((s x)⁻¹ * g)

omit [Fintype X] in
theorem groupFn_biInvariant (x₀ : X) {M : Op R X} (hM : Equivariant G M) :
    BiInvariant x₀ (groupFn (G := G) x₀ M) := fun b b' g hb hb' => by
  unfold groupFn
  rw [mul_smul, mul_smul, hb']
  conv_lhs => rw [← hb, hb]
  have := hM b x₀ (g • x₀)
  rwa [hb] at this

omit [CommRing R] [Fintype X] [DecidableEq X] in
/-- A function invariant on both sides has the same value at two elements that move `x₀` to the same point. -/
theorem BiInvariant.eq_of_smul_eq {x₀ : X} {φ : G → R} (hφ : BiInvariant x₀ φ) {g h : G}
    (e : g • x₀ = h • x₀) : φ g = φ h := by
  have h1 : (h⁻¹ * g) • x₀ = x₀ := by rw [mul_smul, e, inv_smul_smul]
  have := hφ 1 (h⁻¹ * g) h (one_smul _ _) h1
  rwa [one_mul, mul_inv_cancel_left] at this

omit [DecidableEq X] in
/-- The convolution does not depend on the representatives. -/
theorem conv_section {x₀ : X} {φ ψ : G → R} (hφ : BiInvariant x₀ φ) (hψ : BiInvariant x₀ ψ)
    {s s' : X → G} (hs : ∀ x, s x • x₀ = x) (hs' : ∀ x, s' x • x₀ = x) : conv s φ ψ = conv s' φ ψ := by
  funext g
  refine Finset.sum_congr rfl fun x _ => ?_
  have e : s x • x₀ = s' x • x₀ := (hs x).trans (hs' x).symm
  rw [hφ.eq_of_smul_eq e]
  have h1 : ((s x)⁻¹ * s' x) • x₀ = x₀ := by rw [mul_smul, ← e, inv_smul_smul]
  have := hψ ((s x)⁻¹ * s' x) 1 ((s' x)⁻¹ * g) h1 (one_smul _ _)
  rw [mul_one, mul_assoc, mul_inv_cancel_left] at this
  rw [this]

/-- **Composition of operators is convolution.** -/
theorem groupFn_mul {x₀ : X} {s : X → G} (hs : ∀ x, s x • x₀ = x) (M : Op R X) {N : Op R X}
    (hN : Equivariant G N) :
    groupFn (G := G) x₀ (M * N) = conv s (groupFn x₀ M) (groupFn x₀ N) := by
  funext g
  unfold conv
  change ent (M * N) x₀ (g • x₀) = ∑ x, ent M x₀ (s x • x₀) * ent N x₀ (((s x)⁻¹ * g) • x₀)
  rw [ent_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [hs, mul_smul]
  congr 1
  have := hN (s x) x₀ ((s x)⁻¹ • g • x₀)
  rw [hs, smul_inv_smul] at this
  exact this

omit [Fintype X] in
theorem groupFn_one (x₀ : X) (g : G) :
    groupFn x₀ (1 : Op R X) g = if g • x₀ = x₀ then 1 else 0 := by
  unfold groupFn
  rw [ent_one]
  exact if_congr eq_comm rfl rfl

/-- **Every function invariant on both sides comes from exactly one operator.** -/
theorem exists_unique_op {x₀ : X} {s : X → G} (hs : ∀ x, s x • x₀ = x) {φ : G → R}
    (hφ : BiInvariant x₀ φ) : ∃! M : Op R X, Equivariant G M ∧ groupFn x₀ M = φ := by
  have hs0 : (s x₀) • x₀ = x₀ := hs x₀
  refine ⟨ker fun x y => φ ((s x)⁻¹ * s y), ⟨fun g x y => ?_, funext fun g => ?_⟩, ?_⟩
  · rw [ent_ker, ent_ker]
    have h1 : ((s (g • x))⁻¹ * g * s x) • x₀ = x₀ := by
      rw [mul_smul, mul_smul, hs, inv_smul_eq_iff, hs]
    have h2 : ((s y)⁻¹ * g⁻¹ * s (g • y)) • x₀ = x₀ := by
      rw [mul_smul, mul_smul, hs, inv_smul_smul, inv_smul_eq_iff, hs]
    have := hφ _ _ ((s x)⁻¹ * s y) h1 h2
    rw [← this]
    congr 1
    group
  · unfold groupFn
    rw [ent_ker]
    have h1 := hφ (s x₀)⁻¹ 1 (s (g • x₀)) (by rw [inv_smul_eq_iff, hs0]) (one_smul _ _)
    rw [mul_one] at h1
    rw [h1]
    exact hφ.eq_of_smul_eq (hs _)
  · rintro M ⟨hM, rfl⟩
    refine Op.ext_ent fun x y => ?_
    rw [ent_ker]
    have := hM (s x) x₀ (((s x)⁻¹ * s y) • x₀)
    rw [hs, mul_smul, smul_inv_smul, hs] at this
    change ent M x y = ent M x₀ (((s x)⁻¹ * s y) • x₀)
    rw [mul_smul, hs]
    exact this

end Homogeneous

section Flags

variable {A S V : Type*} [Ring A] [AddCommGroup S] [Module A S] [AddCommGroup V] [Module A V]
  [IsSimpleModule A S] {n : ℕ}

/-- **The double cosets of the stabiliser of a flag are the relative positions** (Bruhat). -/
theorem mem_doubleCoset_iff (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) (c : Chain (Submodule A V) n)
    (g g' : V ≃ₗ[A] V) :
    c.pos (g • c) = c.pos (g' • c) ↔ ∃ b b' : V ≃ₗ[A] V, b • c = c ∧ b' • c = c ∧ g' = b * g * b' := by
  constructor
  · intro hp
    obtain ⟨b, h1, h2⟩ := (pos_eq_iff h c (g • c) c (g' • c)).1 hp
    have h1' : b • c = c := h1
    have h2' : b • g • c = g' • c := h2
    refine ⟨b, g⁻¹ * b⁻¹ * g', h1', ?_, by group⟩
    rw [mul_smul, mul_smul, ← h2', inv_smul_smul, inv_smul_smul]
  · rintro ⟨b, b', h1, h2, rfl⟩
    rw [mul_smul, mul_smul, h2]
    have := pos_move b c (g • c)
    exact (this.symm.trans (congrArg (fun d => d.pos (b • g • c)) h1))

/-- Every permutation is the position of a translate of the flag `c`, so no double coset is empty. -/
theorem exists_pos_smul (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) (c : Chain (Submodule A V) n)
    (w : Perm (Fin n)) : ∃ g : V ≃ₗ[A] V, c.pos (g • c) = w := by
  obtain ⟨a, b, hab⟩ := exists_pos h w
  obtain ⟨g, hg⟩ := exists_move_eq h a c
  obtain ⟨g', hg'⟩ := exists_move_eq h c (move g b)
  refine ⟨g', ?_⟩
  have h1 : g' • c = move g b := hg'
  rw [h1, ← hg, pos_move, hab]

/-- Representatives of the cosets exist: the group acts transitively on the flags. -/
theorem exists_section (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) (c : Chain (Submodule A V) n) :
    ∃ s : Chain (Submodule A V) n → (V ≃ₗ[A] V), ∀ d, s d • c = d :=
  ⟨fun d => (exists_move_eq h c d).choose, fun d => (exists_move_eq h c d).choose_spec⟩

variable [Finite (S →ₗ[A] S)] [Fintype (Chain (Submodule A V) (n + 1))]
  [DecidableEq (Chain (Submodule A V) (n + 1))] [∀ i : Fin n, DecidableRel (Nbr (Λ := Submodule A V) i)]
  (R : Type*) [CommRing R]

theorem equivariant_heckeHom [Nontrivial R] (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V))
    (x : Pres n (((Nat.card (S →ₗ[A] S) : ℕ) : R) - 1) ((Nat.card (S →ₗ[A] S) : ℕ) : R)) :
    Equivariant (V ≃ₗ[A] V) (heckeHom (n := n) R (hasOrder_of_equiv h) x) := by
  obtain ⟨κ, hκ⟩ := (mem_range_heckeHom R (hasOrder_of_equiv h) _).1 ⟨x, rfl⟩
  intro g c d
  exact (hκ _ _).trans ((congrArg κ (pos_move g c d)).trans (hκ _ _).symm)

/-- The function on `Aut(V)` belonging to an element of the Hecke algebra. -/
noncomputable def heckeFn (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V)) (c : Chain (Submodule A V) (n + 1))
    (x : Pres n (((Nat.card (S →ₗ[A] S) : ℕ) : R) - 1) ((Nat.card (S →ₗ[A] S) : ℕ) : R)) :
    (V ≃ₗ[A] V) → R := groupFn c (heckeHom (n := n) R (hasOrder_of_equiv h) x)

/-- **Iwahori's theorem as functions on the group.** Let `B` be the stabiliser of the flag `c`. The map from
the Hecke algebra to the functions on `Aut(V)` is additive and `R`-linear, takes products to convolutions
over the cosets of `B` and `1` to the characteristic function of `B`, is injective, has the functions
invariant under `B` on both sides as its image, and takes `T_w` to the characteristic function of the double
coset of `w`. -/
theorem iwahori_group_functions [Nontrivial R] (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V))
    (c : Chain (Submodule A V) (n + 1)) {s : Chain (Submodule A V) (n + 1) → (V ≃ₗ[A] V)}
    (hs : ∀ d, s d • c = d) :
    (∀ x y g, heckeFn R h c (x + y) g = heckeFn R h c x g + heckeFn R h c y g) ∧
    (∀ (r : R) x g, heckeFn R h c (r • x) g = r * heckeFn R h c x g) ∧
    (∀ x y, heckeFn R h c (x * y) = conv s (heckeFn R h c x) (heckeFn R h c y)) ∧
    (∀ g, heckeFn R h c 1 g = if g • c = c then 1 else 0) ∧
    Function.Injective (heckeFn R h c) ∧
    Set.range (heckeFn R h c) = {φ | BiInvariant c φ} ∧
    ∀ w g, heckeFn R h c (Tw n _ _ w) g = if c.pos (g • c) = w then 1 else 0 := by
  refine ⟨fun x y g => ?_, fun r x g => ?_, fun x y => ?_, fun g => ?_, fun x y hxy => ?_, ?_, fun w g => ?_⟩
  · unfold heckeFn; rw [map_add]; rfl
  · unfold heckeFn; rw [map_smul]; rfl
  · unfold heckeFn
    rw [map_mul]
    exact groupFn_mul hs _ (equivariant_heckeHom R h y)
  · unfold heckeFn
    rw [map_one]
    exact groupFn_one c g
  · refine heckeHom_injective_flags R h ?_
    have hy := equivariant_heckeHom R h y
    exact (exists_unique_op hs (groupFn_biInvariant c hy)).unique
      ⟨equivariant_heckeHom R h x, hxy⟩ ⟨hy, rfl⟩
  · ext φ
    constructor
    · rintro ⟨x, rfl⟩
      exact groupFn_biInvariant c (equivariant_heckeHom R h x)
    · intro hφ
      obtain ⟨M, ⟨hM, rfl⟩, -⟩ := exists_unique_op hs hφ
      have hk : ∃ κ : Perm (Fin (n + 1)) → R, ∀ a b, ent M a b = κ (a.pos b) := by
        choose p₁ p₂ hp using exists_pos h
        refine ⟨fun w => ent M (p₁ w) (p₂ w), fun a b => ?_⟩
        obtain ⟨g, h1, h2⟩ := (pos_eq_iff h _ _ a b).1 (hp (a.pos b))
        exact (congrArg₂ (ent M) h1.symm h2.symm).trans (hM g _ _)
      obtain ⟨x, hx⟩ := (mem_range_heckeHom R (hasOrder_of_equiv h) M).2 hk
      exact ⟨x, congrArg (groupFn c) hx⟩
  · unfold heckeFn groupFn
    rw [heckeHom_Tw]
    unfold posOp
    rw [ent_ker]

end Flags

end QOU.FlagHecke
