import QOU.MassTheory.BridgeASl3Tower

/-!
# The `𝔰𝔩₃` Jimbo realisation of the `A₂` tower, and its Markov trace

Basis-free companion of `QOU.MassTheory.BridgeASl3Tower`. The Jimbo representation of
`H_n(q)` is built on the function module `V = ColorConfig n d → R` as an algebra map into
`Module.End R V` (no matrices), the weighted diagonal trace `wtr` is shown to be a Markov trace
on its image, and at `d = 3` the matrix-free column argument `alt4_eq_zero_of_columns` kills the
`q`-antisymmetriser, so the trace descends to the `A₂` quotient. Ring-first, no division.

* `jEnd`, `jEnd_quadratic`, `jEnd_far`, `jEnd_braid`; `jHom : Hecke →ₐ Module.End R V`.
* `wtr`, `wtr_mul_comm`, `wtr_ext1_mul_jEnd`; `jTrace` with `jTrace_one`, `jTrace_symm`,
  `jTrace_embed`, `jTrace_markov_pos` (`q^{2d-1}`), `jTrace_markov_neg` (`qi`).
* `jimbo_alt4_eq_zero`: `ρ₃(Alt₄) = 0`; `jimbo_altAt_eq_zero` at every level.
* `a2Jimbo`, `a2Trace`, **`a2Trace_axioms`**: on `H_{m+4}/⟨Alt₄⟩`, `τ̄(1) = (1+q²+q⁴)^{m+4}`,
  `τ̄(xy) = τ̄(yx)`, `τ̄(ι x) = (1+q²+q⁴)τ̄(x)`, `τ̄(ι x·σ) = q⁵τ̄(x)`, `τ̄(ι x·σ⁻¹) = qi τ̄(x)`.
* `twoStrand_block_weights`: the `Λ²` and `S²` block traces are `[2]·e₂` and `[2]·h₂` at
  `(1, q², q⁴)`.
-/


set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace HeckeTemperleyLieb.Sl3JimboTower

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower

section Config

variable {n d : ℕ}

theorem swapAt_eq_update (k : Fin n) (c : ColorConfig n d) :
    swapAt k c = Function.update (Function.update c k.castSucc (c k.succ)) k.succ (c k.castSucc) := by
  have hne : k.succ ≠ k.castSucc := ((Fin.castSucc_lt_succ (i := k))).ne'
  ext m
  simp only [swapAt, updatePair, Function.update_apply]
  by_cases h1 : m = k.castSucc
  · subst h1; simp [hne.symm]
  by_cases h2 : m = k.succ
  · subst h2; simp [hne]
  simp [h1, h2]

theorem swapAt_apply_castSucc (k : Fin n) (c : ColorConfig n d) :
    swapAt k c k.castSucc = c k.succ := by
  simp [swapAt, updatePair]

theorem swapAt_apply_succ (k : Fin n) (c : ColorConfig n d) :
    swapAt k c k.succ = c k.castSucc := by
  have hne : k.succ ≠ k.castSucc := ((Fin.castSucc_lt_succ (i := k))).ne'
  simp [swapAt, updatePair, hne]

theorem swapAt_apply_of_ne (k : Fin n) (c : ColorConfig n d) (m : Fin (n + 1))
    (h1 : m ≠ k.castSucc) (h2 : m ≠ k.succ) : swapAt k c m = c m := by
  simp [swapAt, updatePair, h1, h2]


theorem swapAt_apply' (k : Fin n) (c : ColorConfig n d) (m : Fin (n + 1)) :
    swapAt k c m = if m = k.castSucc then c k.succ else if m = k.succ then c k.castSucc else c m := by
  split_ifs with h1 h2
  · subst h1; exact swapAt_apply_castSucc k c
  · subst h2; exact swapAt_apply_succ k c
  · exact swapAt_apply_of_ne k c m h1 h2

/-- Far-apart swaps commute. -/
theorem swapAt_comm (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) (c : ColorConfig n d) :
    swapAt i (swapAt j c) = swapAt j (swapAt i c) := by
  funext m
  simp only [swapAt_apply']
  split_ifs <;> (try simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at *) <;>
    try first | rfl | omega | contradiction | (exact absurd trivial ‹¬True›) | (congr 1; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega) | (congr 2; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega)

/-- Three consecutive positions `i, i+1, i+2`, overwritten by `(x, y, z)`. -/
def tri (i : Fin n) (hi : (i : ℕ) + 1 < n) (c : ColorConfig n d) (x y z : Fin d) :
    ColorConfig n d :=
  Function.update (Function.update (Function.update c i.castSucc x) i.succ y)
    (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ z

section Tri

variable (i : Fin n) (hi : (i : ℕ) + 1 < n)

theorem tri_pos : (⟨(i : ℕ) + 1, hi⟩ : Fin n).castSucc = i.succ := by
  ext; simp

theorem tri_ne01 : i.castSucc ≠ i.succ := ((Fin.castSucc_lt_succ (i := i))).ne
theorem tri_ne02 : i.castSucc ≠ (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ := by
  intro e; simp [Fin.ext_iff] at e; omega
theorem tri_ne12 : i.succ ≠ (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ := by
  intro e; simp [Fin.ext_iff] at e

@[simp] theorem tri_apply0 (c : ColorConfig n d) (x y z : Fin d) :
    tri i hi c x y z i.castSucc = x := by
  simp only [tri, Function.update_apply]
  split_ifs <;> (try simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at *) <;>
    try first | rfl | omega | contradiction | (exact absurd trivial ‹¬True›) | (congr 1; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega) | (congr 2; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega)

@[simp] theorem tri_apply1 (c : ColorConfig n d) (x y z : Fin d) :
    tri i hi c x y z i.succ = y := by
  simp only [tri, Function.update_apply]
  split_ifs <;> (try simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at *) <;>
    try first | rfl | omega | contradiction | (exact absurd trivial ‹¬True›) | (congr 1; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega) | (congr 2; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega)

@[simp] theorem tri_apply1' (c : ColorConfig n d) (x y z : Fin d) :
    tri i hi c x y z (⟨(i : ℕ) + 1, hi⟩ : Fin n).castSucc = y := by
  simp only [tri, Function.update_apply]
  split_ifs <;> (try simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at *) <;>
    try first | rfl | omega | contradiction | (exact absurd trivial ‹¬True›) | (congr 1; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega) | (congr 2; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega)

@[simp] theorem tri_apply2 (c : ColorConfig n d) (x y z : Fin d) :
    tri i hi c x y z (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ = z := by
  simp only [tri, Function.update_apply]
  split_ifs <;> (try simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at *) <;>
    try first | rfl | omega | contradiction | (exact absurd trivial ‹¬True›) | (congr 1; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega) | (congr 2; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega)

theorem tri_apply_of_ne (c : ColorConfig n d) (x y z : Fin d) (m : Fin (n + 1))
    (h0 : m ≠ i.castSucc) (h1 : m ≠ i.succ) (h2 : m ≠ (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ) :
    tri i hi c x y z m = c m := by
  simp only [tri, Function.update_apply, if_neg h0, if_neg h1, if_neg h2]

@[simp] theorem swapAt_tri0 (c : ColorConfig n d) (x y z : Fin d) :
    swapAt i (tri i hi c x y z) = tri i hi c y x z := by
  funext m
  simp only [swapAt_apply', tri, Function.update_apply]
  split_ifs <;> (try simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at *) <;>
    try first | rfl | omega | contradiction | (exact absurd trivial ‹¬True›) | (congr 1; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega) | (congr 2; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega)

@[simp] theorem swapAt_tri1 (c : ColorConfig n d) (x y z : Fin d) :
    swapAt (⟨(i : ℕ) + 1, hi⟩ : Fin n) (tri i hi c x y z) = tri i hi c x z y := by
  funext m
  simp only [swapAt_apply', tri, Function.update_apply]
  split_ifs <;> (try simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at *) <;>
    try first | rfl | omega | contradiction | (exact absurd trivial ‹¬True›) | (congr 1; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega) | (congr 2; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega)

theorem tri_self (c : ColorConfig n d) :
    tri i hi c (c i.castSucc) (c i.succ) (c (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ) = c := by
  funext m
  simp only [tri, Function.update_apply]
  split_ifs <;> (try simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at *) <;>
    try first | rfl | omega | contradiction | (exact absurd trivial ‹¬True›) | (congr 1; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega) | (congr 2; ext; simp only [Fin.coe_castSucc, Fin.val_succ]; omega)

end Tri

end Config

section Rep

variable (R : Type*) [CommRing R] (q qi : R) (n d : ℕ)

/-- The state space `(R^d)^{⊗(n+1)}`, as functions of colourings. -/
abbrev V : Type _ := ColorConfig n d → R

variable {n}

/-- The Jimbo generator on functions of colourings:
`(gₖ f)(c) = D(cₖ, cₖ₊₁) f(c) + [cₖ ≠ cₖ₊₁] f(swapₖ c)`, `D` the diagonal coefficient. -/
def jfun (k : Fin n) (f : V R n d) : V R n d := fun c =>
  jimboDiag q qi (c k.castSucc) (c k.succ) * f c +
    (if c k.castSucc = c k.succ then 0 else f (swapAt k c))

/-- The Jimbo generator as an `R`-linear endomorphism. -/
def jEnd (k : Fin n) : Module.End R (V R n d) where
  toFun := jfun R q qi d k
  map_add' f g := by ext c; simp only [jfun, Pi.add_apply]; split_ifs <;> ring
  map_smul' r f := by ext c; simp only [jfun, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

theorem jEnd_apply (k : Fin n) (f : V R n d) (c : ColorConfig n d) :
    jEnd R q qi d k f c = jimboDiag q qi (c k.castSucc) (c k.succ) * f c +
      (if c k.castSucc = c k.succ then 0 else f (swapAt k c)) := rfl

variable {R q qi d}

theorem jEnd_quadratic (hqi : q * qi = 1) (k : Fin n) :
    jEnd R q qi d k * jEnd R q qi d k = (q - qi) • jEnd R q qi d k + (q * qi) • 1 := by
  refine LinearMap.ext fun f => funext fun c => ?_
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
    jEnd_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, swapAt_apply_castSucc, swapAt_apply_succ,
    swapAt_swapAt]
  rcases lt_trichotomy (c k.castSucc) (c k.succ) with h | h | h
  · simp [h.ne, h.ne', jimboDiag_of_lt q qi h, jimboDiag_of_gt q qi h, hqi]
  · simp [h]; ring
  · simp [h.ne, h.ne', jimboDiag_of_lt q qi h, jimboDiag_of_gt q qi h, hqi]

theorem jEnd_far (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    jEnd R q qi d i * jEnd R q qi d j = jEnd R q qi d j * jEnd R q qi d i := by
  have h1 : i.castSucc ≠ j.castSucc := by intro e; simp [Fin.ext_iff] at e; omega
  have h2 : i.castSucc ≠ j.succ := by intro e; simp [Fin.ext_iff] at e; omega
  have h3 : i.succ ≠ j.castSucc := by intro e; simp [Fin.ext_iff] at e; omega
  have h4 : i.succ ≠ j.succ := by intro e; simp [Fin.ext_iff] at e; omega
  refine LinearMap.ext fun f => funext fun c => ?_
  simp only [Module.End.mul_apply, jEnd_apply]
  rw [swapAt_apply_of_ne j c _ h1 h2, swapAt_apply_of_ne j c _ h3 h4,
    swapAt_apply_of_ne i c _ (Ne.symm h1) (Ne.symm h3),
    swapAt_apply_of_ne i c _ (Ne.symm h2) (Ne.symm h4), swapAt_comm i j h c]
  split_ifs <;> ring

theorem jEnd_braid (hqi : q * qi = 1) (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    jEnd R q qi d i * jEnd R q qi d ⟨(i : ℕ) + 1, hi⟩ * jEnd R q qi d i =
      jEnd R q qi d ⟨(i : ℕ) + 1, hi⟩ * jEnd R q qi d i * jEnd R q qi d ⟨(i : ℕ) + 1, hi⟩ := by
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [← tri_self i hi c]
  generalize c i.castSucc = a
  generalize c i.succ = b
  generalize c (⟨(i : ℕ) + 1, hi⟩ : Fin n).succ = e
  simp only [Module.End.mul_apply, jEnd_apply, tri_apply0, tri_apply1, tri_apply1', tri_apply2,
    swapAt_tri0, swapAt_tri1]
  rcases lt_trichotomy a b with hab | hab | hab
  · rcases lt_trichotomy a e with hae | hae | hae
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
      · subst hbe
        simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', if_true, if_false, not_true, eq_self_iff_true]
        linear_combination ((-q + qi) * f (tri i hi c a b b)) * hqi
      · simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · subst hae
        simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
  · rcases lt_trichotomy a e with hae | hae | hae
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · subst hab
        simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        linear_combination ((q - qi) * f (tri i hi c a a e)) * hqi
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · subst hab
        subst hae
        simp only [jimboDiag_self, ite_true, ite_false, if_true, if_false, not_true, eq_self_iff_true]
        try ring
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · subst hab
        simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
  · rcases lt_trichotomy a e with hae | hae | hae
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · subst hae
        simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
      · exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega
    · rcases lt_trichotomy b e with hbe | hbe | hbe
      · simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
      · subst hbe
        simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring
      · simp only [jimboDiag_self, ite_true, ite_false, jimboDiag_of_lt q qi hab, jimboDiag_of_gt q qi hab, hab.ne, hab.ne', jimboDiag_of_lt q qi hae, jimboDiag_of_gt q qi hae, hae.ne, hae.ne', jimboDiag_of_lt q qi hbe, jimboDiag_of_gt q qi hbe, hbe.ne, hbe.ne', if_true, if_false, not_true, eq_self_iff_true]
        try ring

end Rep

section Hom

variable (R : Type*) [CommRing R] {q qi : R} (hqi : q * qi = 1) (n d : ℕ)

/-- **The Jimbo representation, basis-free:** `H_{n+1}(q) → End_R((R^d)^{⊗(n+1)})`. -/
noncomputable def jHom : Hecke R q qi n →ₐ[R] Module.End R (V R n d) :=
  Hecke.lift R q qi n (jEnd R q qi d) (fun k => jEnd_quadratic hqi k)
    (fun i hi => jEnd_braid hqi i hi) (fun i j h => jEnd_far i j h)

@[simp] theorem jHom_σ (k : Fin n) : jHom R hqi n d (Hecke.σ R q qi n k) = jEnd R q qi d k :=
  Hecke.lift_σ R q qi n _ _ _ _ k

end Hom

section Basis

variable {R : Type*} [CommRing R] {q qi : R} {n d : ℕ}

/-- The basis vector of a colouring. -/
abbrev δ (c : ColorConfig n d) : V R n d := Pi.single c 1

theorem jEnd_single (k : Fin n) (c : ColorConfig n d) :
    jEnd R q qi d k (δ c) = jimboDiag q qi (c k.castSucc) (c k.succ) • δ c +
      (if c k.castSucc = c k.succ then 0 else δ (swapAt k c)) := by
  funext b
  rw [jEnd_apply]
  by_cases hb : b = c
  · subst hb; by_cases h : b k.castSucc = b k.succ
    · simp [h]
    · have : swapAt k b ≠ b := fun e => h (by
        have := congrFun e k.castSucc; rw [swapAt_apply_castSucc] at this; exact this.symm)
      simp [h, this, Pi.single_apply]
  · by_cases hs : swapAt k b = c
    · have hbc : b = swapAt k c := by rw [← hs, swapAt_swapAt]
      subst hbc
      have h1 : (swapAt k c) k.castSucc = c k.succ := swapAt_apply_castSucc k c
      have h2 : (swapAt k c) k.succ = c k.castSucc := swapAt_apply_succ k c
      by_cases h : c k.castSucc = c k.succ
      · rw [swapAt_of_eq k c h] at hb; exact absurd rfl hb
      · simp [h1, h2, h, Ne.symm h, Pi.single_apply, hb, swapAt_swapAt]
    · have hs' : b ≠ swapAt k c := fun e => hs (by rw [e, swapAt_swapAt])
      split_ifs <;> simp [Pi.single_apply, hb, hs, hs']

/-- Every vector is the sum of its coordinates times the basis vectors. -/
theorem eq_sum_single (f : V R n d) : f = ∑ c, f c • δ c := by
  funext b; simp [Pi.single_apply]

theorem apply_eq_sum (A : Module.End R (V R n d)) (f : V R n d) (b : ColorConfig n d) :
    A f b = ∑ c, f c * A (δ c) b := by
  conv_lhs => rw [eq_sum_single f]
  simp [map_sum, Finset.sum_apply]

end Basis

section Trace

variable (R : Type*) [CommRing R] {q qi : R} (hqi : q * qi = 1) {n d : ℕ}

/-- The weighted diagonal sum `τ(A) = Σ_c q^{2|c|} (A δ_c)(c)`, `|c| = Σ cₘ`. -/
def wtr (q : R) (A : Module.End R (V R n d)) : R := ∑ c, configWeight q c * A (δ c) c

/-- Weight preservation: `q^{2|c|} (A δ_c)(b) = q^{2|b|} (A δ_c)(b)`. -/
def WtPres (q : R) (A : Module.End R (V R n d)) : Prop :=
  ∀ b c : ColorConfig n d, configWeight q c * A (δ c) b = configWeight q b * A (δ c) b

theorem configWeight_swapAt (q : R) (k : Fin n) (c : ColorConfig n d) :
    configWeight q (swapAt k c) = configWeight q c := by
  have : swapAt k c = c ∘ Equiv.swap k.castSucc k.succ := by
    funext m; rw [swapAt_apply']; simp only [Function.comp_apply, Equiv.swap_apply_def]
    split_ifs <;> rfl
  rw [this]; unfold configWeight
  exact Fintype.prod_equiv (Equiv.swap k.castSucc k.succ) _ _ (fun _ => rfl)

theorem wtPres_jEnd (k : Fin n) : WtPres R q (jEnd R q qi d k) := by
  intro b c
  rw [jEnd_single]
  by_cases hb : b = c
  · subst hb; rfl
  by_cases h : c k.castSucc = c k.succ
  · simp [h, Pi.single_apply, hb]
  · by_cases hs : b = swapAt k c
    · subst hs; rw [configWeight_swapAt]
    · simp [h, Pi.single_apply, hb, hs]

theorem wtPres_mul {A B : Module.End R (V R n d)} (hA : WtPres R q A) (hB : WtPres R q B) :
    WtPres R q (A * B) := by
  intro b c
  rw [Module.End.mul_apply, apply_eq_sum, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  calc configWeight q c * (B (δ c) u * A (δ u) b)
      = (configWeight q c * B (δ c) u) * A (δ u) b := by ring
    _ = (configWeight q u * B (δ c) u) * A (δ u) b := by rw [hB u c]
    _ = B (δ c) u * (configWeight q u * A (δ u) b) := by ring
    _ = B (δ c) u * (configWeight q b * A (δ u) b) := by rw [hA b u]
    _ = configWeight q b * (B (δ c) u * A (δ u) b) := by ring

theorem wtPres_jHom (x : Hecke R q qi n) : WtPres R q (jHom R hqi n d x) := by
  obtain ⟨w, rfl⟩ := RingQuot.mkAlgHom_surjective R (HeckeRel R q qi n) x
  refine FreeAlgebra.induction R (Fin n)
    (motive := fun w => WtPres R q (jHom R hqi n d (Hecke.mk R q qi n w)))
    (fun r => ?_) (fun k => ?_) (fun a b ha hb => ?_) (fun a b ha hb => ?_) w
  · intro b c
    simp only [AlgHom.commutes, Module.algebraMap_end_apply, Pi.smul_apply, smul_eq_mul]
    by_cases h : b = c
    · subst h; rfl
    · simp [Pi.single_apply, h]
  · change WtPres R q (jHom R hqi n d (Hecke.σ R q qi n k))
    rw [jHom_σ]; exact wtPres_jEnd R k
  · try dsimp only at ha hb ⊢
    rw [map_mul, map_mul]; exact wtPres_mul R ha hb
  · try dsimp only at ha hb ⊢
    intro b c
    simp only [map_add, LinearMap.add_apply, Pi.add_apply, mul_add, ha b c, hb b c]

/-- The trace property for weight-preserving maps. -/
theorem wtr_mul_comm (A B : Module.End R (V R n d)) (hB : WtPres R q B) :
    wtr R q (A * B) = wtr R q (B * A) := by
  unfold wtr
  simp only [Module.End.mul_apply]
  have e1 : ∀ c, A (B (δ c)) c = ∑ b, B (δ c) b * A (δ b) c := fun c => apply_eq_sum A _ c
  have e2 : ∀ b, B (A (δ b)) b = ∑ c, A (δ b) c * B (δ c) b := fun b => apply_eq_sum B _ b
  simp only [e1, e2, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ => ?_
  calc configWeight q c * (B (δ c) b * A (δ b) c)
      = (configWeight q c * B (δ c) b) * A (δ b) c := by ring
    _ = (configWeight q b * B (δ c) b) * A (δ b) c := by rw [hB b c]
    _ = configWeight q b * (A (δ b) c * B (δ c) b) := by ring

end Trace

section Extend

variable (R : Type*) [CommRing R] {n d : ℕ}

/-- Restrict a vector on `n + 2` strands to the first `n + 1`, with the last colour fixed. -/
def restr (ℓ : Fin d) (f : V R (n + 1) d) : V R n d := fun u => f (Fin.snoc u ℓ)

/-- `A ↦ A ⊗ 1`: act on the first `n + 1` strands, leave the last alone. -/
def extLin (A : Module.End R (V R n d)) : Module.End R (V R (n + 1) d) where
  toFun f := fun c => A (restr R (c (Fin.last _)) f) (Fin.init c)
  map_add' f g := by
    funext c
    have : restr R (c (Fin.last _)) (f + g) = restr R (c (Fin.last _)) f + restr R (c (Fin.last _)) g :=
      rfl
    simp only [this, map_add, Pi.add_apply]
  map_smul' r f := by
    funext c
    have : restr R (c (Fin.last _)) (r • f) = r • restr R (c (Fin.last _)) f := rfl
    simp only [this, map_smul, Pi.smul_apply, RingHom.id_apply]

theorem extLin_apply (A : Module.End R (V R n d)) (f : V R (n + 1) d) (c : ColorConfig (n + 1) d) :
    extLin R A f c = A (restr R (c (Fin.last _)) f) (Fin.init c) := rfl

/-- `A ↦ A ⊗ 1` as an algebra map. -/
def ext1 : Module.End R (V R n d) →ₐ[R] Module.End R (V R (n + 1) d) where
  toFun := extLin R
  map_one' := by
    refine LinearMap.ext fun f => funext fun c => ?_
    simp [extLin_apply, restr, Fin.snoc_init_self]
  map_mul' A B := by
    refine LinearMap.ext fun f => funext fun c => ?_
    simp only [extLin_apply, Module.End.mul_apply]
    have : restr R (c (Fin.last _)) (extLin R B f) = B (restr R (c (Fin.last _)) f) := by
      funext u; simp [restr, extLin_apply, Fin.init_snoc, Fin.snoc_last]
    rw [this]
  map_zero' := rfl
  map_add' A B := rfl
  commutes' r := by
    refine LinearMap.ext fun f => funext fun c => ?_
    simp [extLin_apply, restr, Fin.snoc_init_self, Module.algebraMap_end_apply]

theorem ext1_apply (A : Module.End R (V R n d)) (f : V R (n + 1) d) (c : ColorConfig (n + 1) d) :
    ext1 R A f c = A (restr R (c (Fin.last _)) f) (Fin.init c) := rfl

theorem castSucc_succ' (k : Fin n) : (k.castSucc : Fin (n + 1)).succ = k.succ.castSucc :=
  Fin.ext (by simp)

theorem swapAt_snoc (k : Fin n) (u : ColorConfig n d) (ℓ : Fin d) :
    swapAt k.castSucc (Fin.snoc u ℓ : ColorConfig (n + 1) d) = Fin.snoc (swapAt k u) ℓ := by
  funext m
  by_cases hm : m = Fin.last _
  · subst hm
    rw [swapAt_apply_of_ne]
    · simp
    · intro e; simp [Fin.ext_iff] at e; omega
    · intro e; simp [Fin.ext_iff] at e; omega
  · obtain ⟨j, rfl⟩ := Fin.exists_castSucc_eq.mpr hm
    rw [Fin.snoc_castSucc, swapAt_apply', swapAt_apply', castSucc_succ']
    simp only [Fin.castSucc_inj, Fin.snoc_castSucc]

theorem ext1_jEnd {q qi : R} (k : Fin n) :
    ext1 R (jEnd R q qi d k) = jEnd R q qi d k.castSucc := by
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [ext1_apply, jEnd_apply, jEnd_apply]
  have h1 : Fin.init c k.castSucc = c k.castSucc.castSucc := rfl
  have h2 : Fin.init c k.succ = c k.castSucc.succ := by
    rw [castSucc_succ']; rfl
  rw [h1, h2]
  simp only [restr, Fin.snoc_init_self]
  rw [← swapAt_snoc, Fin.snoc_init_self]

variable {R} {q qi : R} (hqi : q * qi = 1)

theorem jHom_embed (x : Hecke R q qi n) :
    jHom R hqi (n + 1) d (heckeEmbed R q qi n x) = ext1 R (jHom R hqi n d x) := by
  have : (jHom R hqi (n + 1) d).comp (heckeEmbed R q qi n) = (ext1 R).comp (jHom R hqi n d) := by
    apply Hecke.hom_ext
    intro i
    simp [ext1_jEnd]
  exact AlgHom.congr_fun this x

end Extend

section Markov

variable {R : Type*} [CommRing R] {q qi : R} {n d : ℕ}

theorem snoc_eq_iff (u : ColorConfig n d) (c : ColorConfig (n + 1) d) :
    (Fin.snoc u (c (Fin.last _)) : ColorConfig (n + 1) d) = c ↔ u = Fin.init c := by
  constructor
  · rintro h; rw [← h]; simp [Fin.init_snoc]
  · rintro rfl; exact Fin.snoc_init_self c

theorem restr_single (c : ColorConfig (n + 1) d) :
    restr R (c (Fin.last _)) (δ c) = δ (Fin.init c) := by
  funext u
  simp only [restr, Pi.single_apply, snoc_eq_iff]

theorem restr_single_of_ne (c c' : ColorConfig (n + 1) d) (h : c' (Fin.last _) ≠ c (Fin.last _)) :
    restr R (c (Fin.last _)) (δ c') = 0 := by
  funext u
  have : (Fin.snoc u (c (Fin.last _)) : ColorConfig (n + 1) d) ≠ c' := by
    intro e; apply h; rw [← e]; simp
  simp [restr, Pi.single_apply, this]

theorem sum_snoc (F : ColorConfig (n + 1) d → R) :
    ∑ c, F c = ∑ b : Fin d, ∑ u : ColorConfig n d, F (Fin.snoc u b) := by
  rw [← Equiv.sum_comp (Fin.snocEquiv (fun _ : Fin (n + 2) => Fin d)), Fintype.sum_prod_type]
  rfl

/-- **Stabilisation:** `τ(A ⊗ 1) = (Σ_b q^{2b}) τ(A)`. -/
theorem wtr_ext1 (A : Module.End R (V R n d)) :
    wtr R q (ext1 R A) = qDimPoly q d * wtr R q A := by
  unfold wtr
  simp only [ext1_apply, restr_single]
  rw [sum_snoc]
  unfold qDimPoly
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  simp only [Fin.init_snoc, configWeight_snoc]
  ring

/-- **Markov move:** `τ((A ⊗ 1) gₙ) = q^{2d−1} τ(A)`. -/
theorem wtr_ext1_mul_jEnd (hqi : q * qi = 1) (hd : 1 ≤ d) (A : Module.End R (V R n d)) :
    wtr R q (ext1 R A * jEnd R q qi d (Fin.last n)) = q ^ (2 * d - 1) * wtr R q A := by
  have key : ∀ c : ColorConfig (n + 1) d, (ext1 R A * jEnd R q qi d (Fin.last n)) (δ c) c =
      jimboDiag q qi (c (Fin.last n).castSucc) (c (Fin.last (n + 1))) * A (δ (Fin.init c)) (Fin.init c) := by
    intro c
    rw [Module.End.mul_apply, jEnd_single, map_add, map_smul]
    have hs : (Fin.last n).succ = Fin.last (n + 1) := rfl
    by_cases h : c (Fin.last n).castSucc = c (Fin.last n).succ
    · simp only [h, if_true, map_zero, add_zero, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul,
        ext1_apply, restr_single]
      rw [hs]
    · have hne : (swapAt (Fin.last n) c) (Fin.last _) ≠ c (Fin.last _) := by
        rw [← hs, swapAt_apply_succ]; exact h
      simp only [h, if_false, Pi.add_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul,
        ext1_apply, restr_single, restr_single_of_ne c _ hne, map_zero, Pi.zero_apply, add_zero]
      rw [hs]
  unfold wtr
  simp only [key]
  rw [sum_snoc, Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [← jimbo_pos_curl_sum R hqi hd (u (Fin.last n)), Finset.sum_mul]
  refine Finset.sum_congr rfl fun b _ => ?_
  have e1 : (Fin.snoc u b : ColorConfig (n + 1) d) (Fin.last n).castSucc = u (Fin.last n) := by
    simp [Fin.snoc_castSucc]
  simp only [Fin.init_snoc, configWeight_snoc, e1, Fin.snoc_last]
  ring

end Markov

section HeckeTrace

variable (R : Type*) [CommRing R] {q qi : R} (hqi : q * qi = 1) (n d : ℕ)

/-- **The rank-`d` Ocneanu trace, basis-free form:** `τ(x) = Σ_c q^{2|c|} (ρ(x) δ_c)(c)`. -/
noncomputable def jTrace (x : Hecke R q qi n) : R := wtr R q (jHom R hqi n d x)

variable {R n d}

theorem wtr_sub (A B : Module.End R (V R n d)) : wtr R q (A - B) = wtr R q A - wtr R q B := by
  simp [wtr, mul_sub, Finset.sum_sub_distrib]

theorem wtr_smul (r : R) (A : Module.End R (V R n d)) : wtr R q (r • A) = r * wtr R q A := by
  simp [wtr, Finset.mul_sum]; refine Finset.sum_congr rfl fun _ _ => by ring

theorem wtr_add (A B : Module.End R (V R n d)) : wtr R q (A + B) = wtr R q A + wtr R q B := by
  simp [wtr, mul_add, Finset.sum_add_distrib]

theorem jTrace_add (x y : Hecke R q qi n) :
    jTrace R hqi n d (x + y) = jTrace R hqi n d x + jTrace R hqi n d y := by
  simp only [jTrace, map_add, wtr_add]

theorem jTrace_sub (x y : Hecke R q qi n) :
    jTrace R hqi n d (x - y) = jTrace R hqi n d x - jTrace R hqi n d y := by
  simp only [jTrace, map_sub, wtr_sub]

theorem jTrace_smul (r : R) (x : Hecke R q qi n) :
    jTrace R hqi n d (r • x) = r * jTrace R hqi n d x := by
  simp only [jTrace, map_smul, wtr_smul]

theorem jTrace_one : jTrace R hqi n d 1 = qDimPoly q d ^ (n + 1) := by
  simp only [jTrace, map_one, wtr, Module.End.one_apply, Pi.single_eq_same, mul_one]
  unfold configWeight qDimPoly
  have hprod := (Fintype.prod_sum (fun (_ : Fin (n + 1)) (b : Fin d) => strandWeight q b)).symm
  rw [Finset.prod_const, Finset.card_fin] at hprod
  exact hprod

theorem jTrace_symm (x y : Hecke R q qi n) :
    jTrace R hqi n d (x * y) = jTrace R hqi n d (y * x) := by
  simp only [jTrace, map_mul]
  exact wtr_mul_comm R _ _ (wtPres_jHom R hqi y)

theorem jTrace_embed (x : Hecke R q qi n) :
    jTrace R hqi (n + 1) d (heckeEmbed R q qi n x) = qDimPoly q d * jTrace R hqi n d x := by
  simp only [jTrace, jHom_embed, wtr_ext1]

theorem jTrace_markov_pos (hd : 1 ≤ d) (x : Hecke R q qi n) :
    jTrace R hqi (n + 1) d (heckeEmbed R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n)) =
      q ^ (2 * d - 1) * jTrace R hqi n d x := by
  simp only [jTrace, map_mul, jHom_embed, jHom_σ]
  exact wtr_ext1_mul_jEnd hqi hd _

theorem jTrace_markov_neg (hd : 1 ≤ d) (x : Hecke R q qi n) :
    jTrace R hqi (n + 1) d (heckeEmbed R q qi n x * Hecke.σInv R q qi (n + 1) (Fin.last n)) =
      qi * jTrace R hqi n d x := by
  have h1 := jTrace_markov_pos hqi hd x
  have h2 := jTrace_embed (d := d) hqi x
  unfold Hecke.σInv
  simp only [jTrace, mul_sub, mul_smul_comm, mul_one, map_sub, map_smul, wtr_sub, wtr_smul] at h1 h2 ⊢
  rw [h1, h2, ← mul_assoc, qDimPoly_mul_diff R hqi hd]
  ring

end HeckeTrace

section Sl3

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)

/-- The base colouring. -/
def c0 : ColorConfig 3 3 := fun _ => 0

/-- The rank-one map `f ↦ f(c₀) δ_c`: the column of `c`. -/
def col (c : ColorConfig 3 3) : Module.End R (V R 3 3) where
  toFun f := f c0 • δ c
  map_add' f g := by simp [add_smul]
  map_smul' r f := by simp [smul_smul]

theorem col_apply (c : ColorConfig 3 3) (f : V R 3 3) : col c f = f c0 • δ c := rfl

/-- **The basis-free `𝔰𝔩₃` Jimbo representation kills `Alt₄`.** -/
theorem jimbo_alt4_eq_zero : jHom R hqi 3 3 (alt4 q qi) = 0 := by
  refine alt4_eq_zero_of_columns hqi (jHom R hqi 3 3) col
    (fun i c => jimboDiag q qi (c i.castSucc) (c i.succ)) ?_ ?_ ?_
  · intro i c h
    refine LinearMap.ext fun f => ?_
    simp only [jHom_σ, Module.End.mul_apply, col_apply, map_smul, jEnd_single, h, if_true,
      add_zero, jimboDiag_self, LinearMap.smul_apply, smul_smul, mul_comm]
  · intro i c h
    refine LinearMap.ext fun f => ?_
    simp only [jHom_σ, Module.End.mul_apply, col_apply, map_smul, jEnd_single, h, if_false,
      LinearMap.add_apply, LinearMap.smul_apply, smul_add, smul_smul, mul_comm]
  · intro x hx
    refine LinearMap.ext fun f => ?_
    rw [eq_sum_single f, map_sum, LinearMap.zero_apply]
    refine Finset.sum_eq_zero fun c _ => ?_
    have h := congrArg (fun A => A (δ c0)) (hx c)
    simp only [Module.End.mul_apply, col_apply, Pi.single_eq_same, one_smul,
      LinearMap.zero_apply] at h
    rw [map_smul, h, smul_zero]

end Sl3

section A2Tower

variable (R : Type*) [CommRing R] {q qi : R} (hqi : q * qi = 1)

/-- `ρ₃` kills the antisymmetriser at every level of the tower. -/
theorem jimbo_altAt_eq_zero (m : ℕ) : jHom R hqi (m + 3) 3 (altAt R q qi m) = 0 := by
  induction m with
  | zero => exact jimbo_alt4_eq_zero hqi
  | succ m ih =>
    show jHom R hqi (m + 3 + 1) 3 (heckeEmbed R q qi (m + 3) (altAt R q qi m)) = 0
    rw [jHom_embed, ih, map_zero]

/-- The Jimbo representation of the `A₂` quotient. -/
noncomputable def a2Jimbo (m : ℕ) : A2Quot R q qi m →ₐ[R] Module.End R (V R (m + 3) 3) :=
  a2Lift R m (jHom R hqi (m + 3) 3) (jimbo_altAt_eq_zero R hqi m)

/-- **The Markov trace on the `A₂` tower.** -/
noncomputable def a2Trace (m : ℕ) (x : A2Quot R q qi m) : R := wtr R q (a2Jimbo R hqi m x)

@[simp] theorem a2Trace_toA2 (m : ℕ) (x : Hecke R q qi (m + 3)) :
    a2Trace R hqi m (toA2 R q qi m x) = jTrace R hqi (m + 3) 3 x := by
  simp [a2Trace, a2Jimbo, jTrace]

/-- The four-box column has weight zero. -/
theorem jTrace_alt4 : jTrace R hqi 3 3 (alt4 q qi) = 0 := by
  simp [jTrace, jimbo_alt4_eq_zero hqi, wtr]

/-- **Markov trace axioms on the `A₂` tower** (rank 3, unnormalised): normalisation, trace
property, stabilisation under the inclusion, and both Markov moves, with loop value
`1 + q² + q⁴ = q²[3]` and Markov parameters `q⁵`, `qi`. -/
theorem a2Trace_axioms (m : ℕ) (x y : A2Quot R q qi m) :
    a2Trace R hqi m 1 = qDimPoly q 3 ^ (m + 4) ∧
      a2Trace R hqi m (x * y) = a2Trace R hqi m (y * x) ∧
      a2Trace R hqi (m + 1) (a2Embed R m x) = qDimPoly q 3 * a2Trace R hqi m x ∧
      a2Trace R hqi (m + 1)
          (a2Embed R m x * toA2 R q qi (m + 1) (Hecke.σ R q qi (m + 3 + 1) (Fin.last (m + 3)))) =
        q ^ 5 * a2Trace R hqi m x ∧
      a2Trace R hqi (m + 1)
          (a2Embed R m x * toA2 R q qi (m + 1) (Hecke.σInv R q qi (m + 3 + 1) (Fin.last (m + 3)))) =
        qi * a2Trace R hqi m x := by
  obtain ⟨x, rfl⟩ := toA2_surjective R m x
  obtain ⟨y, rfl⟩ := toA2_surjective R m y
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [← map_one (toA2 R q qi m), a2Trace_toA2, jTrace_one]
  · rw [← map_mul, ← map_mul, a2Trace_toA2, a2Trace_toA2, jTrace_symm]
  · rw [a2Embed_toA2, a2Trace_toA2, a2Trace_toA2]
    exact jTrace_embed hqi x
  · rw [a2Embed_toA2, ← map_mul, a2Trace_toA2, a2Trace_toA2]
    exact jTrace_markov_pos hqi (by norm_num) x
  · rw [a2Embed_toA2, ← map_mul, a2Trace_toA2, a2Trace_toA2]
    exact jTrace_markov_neg hqi (by norm_num) x

end A2Tower

section Weights

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)

/-- **The two-strand block weights are the principal Schur specialisations** `s_λ(1, q², q⁴)`:
the trace of `q − σ₀` (the `Λ²` block, `λ = (1,1)`) is `[2]_{q}·e₂` and the trace of `σ₀ + qi`
(the `S²` block, `λ = (2)`) is `[2]_{q}·h₂`, with `[2]_q = q + qi`,
`e₂(1,q²,q⁴) = q² + q⁴ + q⁶` and `h₂(1,q²,q⁴) = 1 + q² + 2q⁴ + q⁶ + q⁸`. -/
theorem twoStrand_block_weights :
    jTrace R hqi 1 3 (q • 1 - Hecke.σ R q qi 1 0) =
        (q + qi) * (q ^ 2 + q ^ 4 + q ^ 6) ∧
      jTrace R hqi 1 3 (Hecke.σ R q qi 1 0 + qi • 1) =
        (q + qi) * (1 + q ^ 2 + 2 * q ^ 4 + q ^ 6 + q ^ 8) := by
  have hσ : jTrace R hqi 1 3 (Hecke.σ R q qi 1 0) = q ^ 5 * (1 + q ^ 2 + q ^ 4) := by
    have h := jTrace_markov_pos (d := 3) hqi (by norm_num) (1 : Hecke R q qi 0)
    rw [map_one, one_mul, jTrace_one, pow_one, qDimPoly_three] at h
    exact h
  have h1 : jTrace R hqi 1 3 1 = (1 + q ^ 2 + q ^ 4) ^ 2 := by
    rw [jTrace_one, qDimPoly_three]
  constructor
  · rw [jTrace_sub, jTrace_smul, h1, hσ]
    linear_combination (-(q * (1 + q ^ 2 + q ^ 4))) * hqi
  · rw [jTrace_add, jTrace_smul, h1, hσ]
    linear_combination (q * (1 + q ^ 2 + q ^ 4)) * hqi

end Weights

end HeckeTemperleyLieb.Sl3JimboTower
