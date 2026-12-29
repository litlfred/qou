import MathlibExt.DGBimodule.Rigid
import MathlibExt.RigidDual.Omega

set_option backward.isDefEq.respectTransparency false

/-!
# Balanced dualizing complexes, by elements

`L` is graded by the integers.

* `gammaLeft X`, `gammaRight X`: the subcomplex of elements killed on the left, or on the right, by all elements of `L` of
  large degree. On a complex with injective terms these compute local cohomology.
* `gradedDual`: the bimodule `L^*` of `R`-linear forms on `L` that vanish outside finitely many degrees.
* `IsBalancedDualizing`: Yekutieli–Zhang, Definition 4.2.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- The elements killed by all elements of `S` of large degree. -/
def torsion {S : Type u} [Ring S] [Algebra R S] (𝒮 : ℤ → Submodule R S) (M : Type u) [AddCommGroup M] [Module R M]
    [Module S M] [IsScalarTower R S M] : Submodule R M where
  carrier := {x | ∃ n : ℤ, ∀ m, n ≤ m → ∀ a ∈ 𝒮 m, a • x = 0}
  add_mem' := by
    rintro x y ⟨n, hn⟩ ⟨n', hn'⟩
    refine ⟨max n n', fun m hm a ha => ?_⟩
    rw [smul_add, hn m (le_trans (le_max_left _ _) hm) a ha, hn' m (le_trans (le_max_right _ _) hm) a ha, add_zero]
  zero_mem' := ⟨0, fun _ _ _ _ => smul_zero _⟩
  smul_mem' := by
    rintro r x ⟨n, hn⟩
    exact ⟨n, fun m hm a ha => by rw [smul_comm, hn m hm a ha, smul_zero]⟩

/-- The subcomplex of elements killed on the left by all elements of large degree. -/
def gammaLeft (h : IsGradedAlg 𝓛) (X : Bi 𝓛) : Bi 𝓛 :=
  ofFamily (V := X.X) h.internal (opGr_internal h.internal) (fun i => X.gr i ⊓ torsion 𝓛 X.X) (proj X.internal)
    (fun _ _ hx => proj_same _ hx.1) (fun _ _ hij _ hx => proj_ne _ hij hx.1)
    (fun {p g k a x} ha hx => ⟨X.left_mem ha hx.1, by
      obtain ⟨n, hn⟩ := hx.2
      exact ⟨n - g, fun m hm b hb => by
        rw [smul_smul]; exact hn (m + g) (by omega) _ (h.mul_mem hb ha)⟩⟩)
    (fun {p g k a x} ha hx => ⟨X.right_mem ha hx.1, by
      obtain ⟨n, hn⟩ := hx.2
      exact ⟨n, fun m hm b hb => by rw [smul_comm, hn m hm b hb, smul_zero]⟩⟩)
    X.d X.d_left X.d_right
    (fun hx => ⟨X.d_mem hx.1, by
      obtain ⟨n, hn⟩ := hx.2
      exact ⟨n, fun m hm b hb => by rw [← X.d_left, hn m hm b hb, map_zero]⟩⟩) X.d_d

/-- The subcomplex of elements killed on the right by all elements of large degree. -/
def gammaRight (h : IsGradedAlg 𝓛) (X : Bi 𝓛) : Bi 𝓛 :=
  ofFamily (V := X.X) h.internal (opGr_internal h.internal) (fun i => X.gr i ⊓ torsion (opGr 𝓛) X.X) (proj X.internal)
    (fun _ _ hx => proj_same _ hx.1) (fun _ _ hij _ hx => proj_ne _ hij hx.1)
    (fun {p g k a x} ha hx => ⟨X.left_mem ha hx.1, by
      obtain ⟨n, hn⟩ := hx.2
      exact ⟨n, fun m hm b hb => by rw [← smul_comm, hn m hm b hb, smul_zero]⟩⟩)
    (fun {p g k a x} ha hx => ⟨X.right_mem ha hx.1, by
      obtain ⟨n, hn⟩ := hx.2
      exact ⟨n - g, fun m hm b hb => by
        rw [smul_smul]
        refine hn (g + m) (by omega) _ ?_
        rw [mem_opGr] at ha hb ⊢
        exact h.mul_mem ha hb⟩⟩)
    X.d X.d_left X.d_right
    (fun hx => ⟨X.d_mem hx.1, by
      obtain ⟨n, hn⟩ := hx.2
      exact ⟨n, fun m hm b hb => by rw [← X.d_right, hn m hm b hb, map_zero]⟩⟩) X.d_d

open RigidDual in
/-- The forms on `L` that vanish on all degrees except `-g`. -/
def dualGr (𝓛 : ℤ → Submodule R L) (g : ℤ) : Submodule R (Omega R L) where
  carrier := {f | ∀ k, k ≠ -g → ∀ x ∈ 𝓛 k, f x = 0}
  add_mem' {f f'} hf hf' k hk x hx := by rw [Omega.add_apply, hf k hk x hx, hf' k hk x hx, add_zero]
  zero_mem' _ _ _ _ := rfl
  smul_mem' r f hf k hk x hx := by rw [Omega.smul_apply, hf k hk x hx, mul_zero]

open RigidDual in
/-- **The graded dual** `L^*`, with `(L^*)_g = Hom (L_{-g}, R)`, in cohomological degree zero. The bimodule structure is
`(a f b) x = f (b x a)`. -/
def gradedDual (h : IsGradedAlg 𝓛) : Bi 𝓛 :=
  ofFamily (V := Omega R L) h.internal (opGr_internal h.internal) (inZero (dualGr 𝓛))
    (fun i => if i.1 = 0 then LinearMap.lcomp R R (proj h.internal (-i.2)) else 0)
    (fun i f hf => by
      obtain ⟨h0, hf⟩ | rfl := mem_inZero (p := i.1) (g := i.2) hf
      · simp only [if_pos h0]
        refine hom_ext h.internal fun k x hx => ?_
        change f (proj h.internal (-i.2) x) = f x
        by_cases hk : k = -i.2
        · rw [proj_same _ (hk ▸ hx)]
        · rw [proj_ne _ hk hx, hf k hk x hx, map_zero]
      · exact map_zero _)
    (fun i j hij f hf => by
      obtain ⟨h0, hf⟩ | rfl := mem_inZero (p := j.1) (g := j.2) hf
      · beta_reduce
        split_ifs with hi
        · refine hom_ext h.internal fun k x hx => ?_
          change f (proj h.internal (-i.2) x) = 0
          have hne : -i.2 ≠ -j.2 := fun e => hij (Prod.ext (h0.trans hi.symm) (neg_injective e).symm)
          exact hf _ hne _ (proj_mem _ _ x)
        · rfl
      · exact map_zero _)
    (fun {p g k a f} ha hf => by
      obtain ⟨rfl, hf⟩ | rfl := mem_inZero hf
      · rw [inZero_zero]
        exact fun m hm x hx => hf (m + g) (by omega) _ (h.mul_mem hx ha)
      · rw [smul_zero]; exact zero_mem _)
    (fun {p g k a f} ha hf => by
      obtain ⟨rfl, hf⟩ | rfl := mem_inZero hf
      · rw [inZero_zero]
        exact fun m hm x hx => hf (g + m) (by omega) _ (h.mul_mem ha hx)
      · rw [smul_zero]; exact zero_mem _)
    0 (fun _ _ => (smul_zero _).symm) (fun _ _ => (smul_zero _).symm) (fun _ => zero_mem _) fun _ => rfl

/-- **Balanced dualizing complex** (Yekutieli–Zhang, Definition 4.2): a graded dualizing complex whose local cohomology
complexes, on the left and on the right, are isomorphic to `L^*` in the derived category of graded bimodules. -/
def IsBalancedDualizing (h : IsGradedAlg 𝓛) (X : Bi 𝓛) : Prop :=
  X.IsDualizing ∧ ∃ I : Bi 𝓛, X.IsInjectiveResolution I ∧ BiCpx.QIso (gammaLeft h I) (gradedDual h) ∧
    BiCpx.QIso (gammaRight h I) (gradedDual h)

end MathlibExt.DGBimodule
