import BraidKnotOctonion.QuantumGLWeightsRing
import QOU.Core.KohnoAssemblyGL

/-!
# Operators on some of the factors of a tensor power

Let `V = R^d` and let `ι` be an injection of the sites `Fin k` into the sites `Fin n`. An operator on `V^{⊗k}` acts on
`V^{⊗n}` through the factors `ι s`. Vectors of `V^{⊗n}` are functions on words `Fin n → Fin d`, and

  `(ι_* X f)(c) = X (b ↦ f(c with the letters at ι replaced by b)) (c ∘ ι)`.

* `siteEnd`: this is a map of algebras `End(V^{⊗k}) → End(V^{⊗n})`; `siteHom` is the same on coefficient arrays;
* `siteHom_apply`: the coefficient at `(f, g)` is the coefficient of `X` at `(f ∘ ι, g ∘ ι)` if `f = g` off `ι`, and
  `0` otherwise;
* `siteHom_strandBraid`, `siteHom_perm`: Jimbo's `Ř` and the permutations go to `Ř` and the permutations at the sites
  `ι`.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SiteEmbedding

open QOU.SchurWeyl.QuantumGLRing QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssemblyGL

variable {R : Type*} [CommRing R] {d k n : ℕ} (ι : Fin k ↪ Fin n)

/-- The word `c` with the letters at the sites `ι` replaced by `b`. -/
noncomputable def repl (c : Fin n → Fin d) (b : Fin k → Fin d) : Fin n → Fin d := Function.extend ι b c

@[simp] theorem repl_site (c : Fin n → Fin d) (b : Fin k → Fin d) (s : Fin k) : repl ι c b (ι s) = b s :=
  ι.injective.extend_apply b c s

theorem repl_off (c : Fin n → Fin d) (b : Fin k → Fin d) {x : Fin n} (hx : ∀ s, ι s ≠ x) : repl ι c b x = c x :=
  Function.extend_apply' b c x fun ⟨s, hs⟩ => hx s hs

@[simp] theorem repl_comp (c : Fin n → Fin d) (b : Fin k → Fin d) : repl ι c b ∘ ι = b :=
  funext fun s => repl_site ι c b s

theorem repl_eq_iff {c g : Fin n → Fin d} {b : Fin k → Fin d} :
    repl ι c b = g ↔ (∀ x, (∀ s, ι s ≠ x) → c x = g x) ∧ b = g ∘ ι := by
  constructor
  · rintro rfl
    exact ⟨fun x hx => (repl_off ι c b hx).symm, (repl_comp ι c b).symm⟩
  · rintro ⟨h, rfl⟩
    funext x
    by_cases hx : ∃ s, ι s = x
    · obtain ⟨s, rfl⟩ := hx; exact repl_site ι _ _ s
    · rw [repl_off ι _ _ fun s hs => hx ⟨s, hs⟩]; exact h x fun s hs => hx ⟨s, hs⟩

@[simp] theorem repl_self (c : Fin n → Fin d) : repl ι c (c ∘ ι) = c := (repl_eq_iff ι).2 ⟨fun _ _ => rfl, rfl⟩

@[simp] theorem repl_repl (c : Fin n → Fin d) (b b' : Fin k → Fin d) : repl ι (repl ι c b) b' = repl ι c b' :=
  (repl_eq_iff ι).2 ⟨fun x hx => by rw [repl_off ι _ _ hx, repl_off ι _ _ hx], (repl_comp ι c b').symm⟩

/-- The slice of `f` at `c`: the function of the letters at the sites `ι`. -/
noncomputable def slice (c : Fin n → Fin d) : Tensor R d n →ₗ[R] Tensor R d k where
  toFun f b := f (repl ι c b)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- **An operator on `V^{⊗k}`, acting on the factors `ι` of `V^{⊗n}`.** -/
noncomputable def siteEnd : Module.End R (Tensor R d k) →ₐ[R] Module.End R (Tensor R d n) where
  toFun X :=
    { toFun := fun f c => X (slice ι c f) (c ∘ ι)
      map_add' := fun f g => funext fun c => by rw [map_add, map_add]; rfl
      map_smul' := fun r f => funext fun c => by rw [LinearMap.map_smul, LinearMap.map_smul]; rfl }
  map_one' := LinearMap.ext fun f => funext fun c => congrArg f (repl_self ι c)
  map_mul' X Y := LinearMap.ext fun f => funext fun c => by
    refine congrArg (fun v => X v (c ∘ ι)) (funext fun b => ?_)
    change Y (slice ι c f) b = Y (slice ι (repl ι c b) f) (repl ι c b ∘ ι)
    rw [repl_comp]
    exact congrArg (fun v => Y v b) (funext fun b' => congrArg f (repl_repl ι c b b').symm)
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' r := LinearMap.ext fun f => funext fun c => congrArg (r * ·) (congrArg f (repl_self ι c))

theorem siteEnd_apply (X : Module.End R (Tensor R d k)) (f : Tensor R d n) (c : Fin n → Fin d) :
    siteEnd ι X f c = X (slice ι c f) (c ∘ ι) := rfl

/-- `siteEnd` on coefficient arrays. -/
noncomputable def siteHom (R : Type*) [CommRing R] (d : ℕ) :=
  (endOf R d n).symm.toAlgHom.comp ((siteEnd (R := R) (d := d) ι).comp (endOf R d k).toAlgHom)

theorem endOf_siteHom (X : (Fin k → Fin d) → (Fin k → Fin d) → R) :
    endOf R d n (siteHom ι R d X) = siteEnd ι (endOf R d k X) := (endOf R d n).apply_symm_apply _

theorem coeff_eq (X : (Fin n → Fin d) → (Fin n → Fin d) → R) (f g : Fin n → Fin d) :
    X f g = endOf R d n X (Pi.single g 1) f := by
  rw [endOf_apply, Finset.sum_eq_single g (fun b _ hb => by rw [Pi.single_eq_of_ne hb, mul_zero])
    (fun h => absurd (Finset.mem_univ g) h), Pi.single_eq_same, mul_one]

/-- **The coefficients.** -/
theorem siteHom_apply (X : (Fin k → Fin d) → (Fin k → Fin d) → R) (f g : Fin n → Fin d)
    [Decidable (∀ x, (∀ s, ι s ≠ x) → f x = g x)] :
    siteHom ι R d X f g = if ∀ x, (∀ s, ι s ≠ x) → f x = g x then X (f ∘ ι) (g ∘ ι) else 0 := by
  rw [coeff_eq (siteHom ι R d X), endOf_siteHom, siteEnd_apply]
  split_ifs with h
  · rw [coeff_eq X]
    refine congrArg (fun v => endOf R d k X v (f ∘ ι)) (funext fun b => ?_)
    change (Pi.single g (1 : R) : Tensor R d n) (repl ι f b) = _
    rw [Pi.single_apply, Pi.single_apply]
    exact if_congr ((repl_eq_iff ι).trans (and_iff_right h)) rfl rfl
  · have h0 : slice ι f (Pi.single g (1 : R)) = 0 := funext fun b =>
      Pi.single_eq_of_ne (fun e => h ((repl_eq_iff ι).1 e).1) _
    rw [h0, map_zero]; rfl

/-- Jimbo's braiding of two sites goes to the braiding of their images. -/
theorem siteHom_strandBraid {k n : ℕ} (ι : Fin (k + 1) ↪ Fin (n + 1)) (q qi : R) {i : Fin k} {j : Fin n}
    (h0 : ι i.castSucc = j.castSucc) (h1 : ι i.succ = j.succ) :
    siteHom ι R d (strandBraid (d := d) q qi i) = strandBraid q qi j := by
  classical
  funext f g
  rw [siteHom_apply, strandBraid, strandBraid, braidAt, braidAt, embedPair_apply, embedPair_apply]
  simp only [Function.comp_apply, h0, h1]
  rw [← ite_and]
  refine if_congr ⟨fun ⟨h, h'⟩ x hx hx' => ?_, fun h => ⟨fun x hx => h x (h0 ▸ (hx _).symm) (h1 ▸ (hx _).symm),
    fun s hs hs' => h _ (fun e => hs (ι.injective (e.trans h0.symm))) fun e => hs' (ι.injective (e.trans h1.symm))⟩⟩
    rfl rfl
  by_cases hs : ∃ s, ι s = x
  · obtain ⟨s, rfl⟩ := hs
    exact h' s (fun e => hx (e ▸ h0)) (fun e => hx' (e ▸ h1))
  · exact h x fun s e => hs ⟨s, e⟩

/-- A permutation of the factors goes to the same permutation of their images. -/
theorem siteHom_perm {τ : Equiv.Perm (Fin k)} {σ : Equiv.Perm (Fin n)} (h : ∀ s, σ (ι s) = ι (τ s))
    (h' : ∀ x, (∀ s, ι s ≠ x) → σ x = x) :
    siteHom ι R d (permRepN τ) = permRepN σ := by
  classical
  funext f g
  rw [siteHom_apply, permRepN_apply, permRepN_apply, ← ite_and]
  refine if_congr ⟨fun ⟨h1, h2⟩ => funext fun x => ?_, ?_⟩ rfl rfl
  · by_cases hs : ∃ s, ι s = x
    · obtain ⟨s, rfl⟩ := hs
      rw [Function.comp_apply, h]; exact congrFun h2 s
    · rw [Function.comp_apply, h' x fun s e => hs ⟨s, e⟩, h1 x fun s e => hs ⟨s, e⟩]
  · rintro rfl
    exact ⟨fun x hx => by rw [Function.comp_apply, h' x hx], funext fun s => by simp [h]⟩

end QOU.SchurWeyl.SiteEmbedding
