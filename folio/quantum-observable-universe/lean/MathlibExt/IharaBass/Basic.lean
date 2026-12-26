/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.IharaBass.SylvesterBridge

/-!
# The Ihara–Bass determinant formula over a commutative ring

A finite graph is given by a finite set `V` of vertices, a finite set `E` of *directed* edges,
start and end maps `s t : E → V`, and a reversal `rev : E → E` with `rev (rev e) = e` and
`s (rev e) = t e`. Loops and multiple edges are allowed. All operators act on functions, over a
commutative ring `R`, and are `Module.End`s:

* `startSum x v = Σ_{s e = v} x e` and the pull-backs `pullS y = y ∘ s`, `pullT y = y ∘ t`;
* the adjacency operator `adj = startSum ∘ pullT`, `(adj y) v = Σ_{s e = v} y (t e)`;
* the degree operator `deg = startSum ∘ pullS`, `(deg y) v = (#{e : s e = v}) · y v`;
* the reversal `flip x = x ∘ rev`;
* the **Hashimoto** (non-backtracking) edge operator
  `hashimoto x e = Σ_{s f = t e, f ≠ rev e} x f = (pullT ∘ startSum − flip) x e`.

`det(1 − u · hashimoto)` is the reciprocal of the Ihara zeta function, `Z(u)⁻¹`.

## Main result

`ihara_bass`: for every `u ∈ R`, with `c = 1 − u²`,

`c ^ |V| · det(1 − u B) = det(1 + u J) · det(c − u A + u² D)`,

where `B = hashimoto`, `J = flip`, `A = adj`, `D = deg`, whenever `c` is a non-zero-divisor; this
always holds in `R[u]` (`ihara_bass_polynomial`). The proof also gives
`det(1 − uJ) · det(1 + uJ) = c^|E|`. When the reversal has no fixed points, `det(1 + uJ)` is
`c^{|E|/2}`, one factor `1 − u²` per undirected edge (`det_one_add_smul_flip`), which gives Bass's
form `c^|V| det(1 − uB) = c^{|E|/2} det(c − uA + u²D)` (`ihara_bass_free`), i.e.
`Z(u)⁻¹ = (1 − u²)^{|E|/2 − |V|} det(1 − uA + u²(D − 1))` once `c` may be inverted.

## Proof

`1 − uB = (1 + uJ) − u · pullT ∘ startSum`. Multiply on the left by `1 − uJ`; since `J² = 1`,
`(1 − uJ)(1 + uJ) = c`, so `det(1 − uJ) det(1 − uB) = det(c − X Y)` with
`X = u (1 − uJ) ∘ pullT` and `Y = startSum`. The Weinstein–Aronszajn identity moves this to the
vertices: `c^|V| det(c − XY) = c^|E| det(c − YX)`, and `Y X = u (adj − u · deg)` because
`J ∘ pullT = pullS`. Finally `det(1 − uJ) det(1 + uJ) = c^|E|`, and multiplying by `det(1 + uJ)`
leaves `det(1 − uJ) · (LHS − RHS) = 0`; `det(1 − uJ)` divides the non-zero-divisor `c^|E|`, so it is a
non-zero-divisor too and can be cancelled. In `R[u]`, `c = 1 − u²` is `−1` times a monic
polynomial, hence a non-zero-divisor.

References: Y. Ihara (1966); H. Bass, *The Ihara–Selberg zeta function of a tree lattice*,
Internat. J. Math. 3 (1992) 717–797; Kotani–Sunada (2000).
-/

namespace IharaBass

variable {R : Type*} [CommRing R] {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
  [DecidableEq E]

/-- A finite graph with directed edges, start and end maps and an edge reversal. -/
structure Graph (V E : Type*) where
  s : E → V
  t : E → V
  rev : E → E
  rev_rev : ∀ e, rev (rev e) = e
  s_rev : ∀ e, s (rev e) = t e

namespace Graph

variable (G : Graph V E)

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem t_rev (e : E) : G.t (G.rev e) = G.s e := by rw [← G.s_rev, G.rev_rev]

variable (R)

/-- `startSum x v = Σ_{s e = v} x e`. -/
def startSum : (E → R) →ₗ[R] (V → R) where
  toFun x v := ∑ e ∈ Finset.univ.filter (fun e => G.s e = v), x e
  map_add' x y := by ext v; simp [Finset.sum_add_distrib]
  map_smul' r x := by ext v; simp [Finset.mul_sum]

/-- Pull-back along the start map. -/
def pullS : (V → R) →ₗ[R] (E → R) := LinearMap.funLeft R R G.s

/-- Pull-back along the end map. -/
def pullT : (V → R) →ₗ[R] (E → R) := LinearMap.funLeft R R G.t

/-- The edge reversal acting on edge functions. -/
def flip : Module.End R (E → R) := LinearMap.funLeft R R G.rev

/-- The adjacency operator. -/
def adj : Module.End R (V → R) := G.startSum R ∘ₗ G.pullT R

/-- The degree operator. -/
def deg : Module.End R (V → R) := G.startSum R ∘ₗ G.pullS R

/-- The Hashimoto (non-backtracking) edge operator. -/
def hashimoto : Module.End R (E → R) := G.pullT R ∘ₗ G.startSum R - G.flip R

variable {R}

omit [Fintype V] in
theorem hashimoto_apply (x : E → R) (e : E) :
    G.hashimoto R x e =
      ∑ f ∈ Finset.univ.filter (fun f => G.s f = G.t e ∧ f ≠ G.rev e), x f := by
  have hmem : G.rev e ∈ Finset.univ.filter (fun f => G.s f = G.t e) := by simp [G.s_rev]
  have h : G.hashimoto R x e =
      (∑ f ∈ Finset.univ.filter (fun f => G.s f = G.t e), x f) - x (G.rev e) := rfl
  rw [h, ← Finset.sum_erase_add _ _ hmem, add_sub_cancel_right]
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext f; simp [Finset.mem_erase, and_comm]

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem flip_flip : G.flip R ∘ₗ G.flip R = LinearMap.id := by
  apply LinearMap.ext; intro x; funext e
  show x (G.rev (G.rev e)) = x e
  rw [G.rev_rev]

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem flip_comp_pullT : G.flip R ∘ₗ G.pullT R = G.pullS R := by
  apply LinearMap.ext; intro y; funext e
  show y (G.t (G.rev e)) = y (G.s e)
  rw [G.t_rev]

/-- **The Ihara–Bass formula**, cleared of negative powers. For `u ∈ R` with `c = 1 − u²` a
non-zero-divisor: `c^|V| det(1 − u B) = det(1 + u J) det(c − u A + u² D)`. In `R[u]` the
hypothesis always holds (`ihara_bass_polynomial`). -/
theorem ihara_bass (u : R) (hc : IsRegular (1 - u ^ 2)) :
    (1 - u ^ 2) ^ Fintype.card V * LinearMap.det (1 - u • G.hashimoto R) =
      LinearMap.det (1 + u • G.flip R) *
        LinearMap.det ((1 - u ^ 2) • (1 : Module.End R (V → R)) - u • G.adj R +
          u ^ 2 • G.deg R) := by
  set c : R := 1 - u ^ 2 with hcdef
  set J := G.flip R
  set X : (V → R) →ₗ[R] (E → R) := u • ((1 - u • J) ∘ₗ G.pullT R)
  set Y := G.startSum R
  have hJ : ∀ z, J (J z) = z := fun z => by
    simpa using LinearMap.congr_fun (G.flip_flip (R := R)) z
  -- `(1 − uJ)(1 − uB) = c − X Y`
  have h1 : (1 - u • J) * (1 - u • G.hashimoto R) = c • LinearMap.id - X ∘ₗ Y := by
    apply LinearMap.ext; intro x
    simp only [hashimoto, X, Y, c, J, Module.End.mul_apply, LinearMap.sub_apply,
      LinearMap.smul_apply, Module.End.one_apply, LinearMap.comp_apply, LinearMap.id_apply,
      map_sub, map_smul]
    have := hJ x
    simp only [J] at this
    rw [this]
    module
  -- `Y X = u (adj − u deg)`
  have h2 : Y ∘ₗ X = u • (G.adj R - u • G.deg R) := by
    apply LinearMap.ext; intro y
    have hfp := LinearMap.congr_fun (G.flip_comp_pullT (R := R)) y
    simp only [LinearMap.comp_apply] at hfp
    simp only [X, Y, J, adj, deg, LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.sub_apply,
      Module.End.one_apply, map_sub, map_smul, hfp]
  -- `(1 − uJ)(1 + uJ) = c`
  have h3 : (1 - u • J) * (1 + u • J) = c • (1 : Module.End R (E → R)) := by
    apply LinearMap.ext; intro x
    simp only [c, Module.End.mul_apply, LinearMap.sub_apply, LinearMap.add_apply,
      LinearMap.smul_apply, Module.End.one_apply, map_add, map_smul, hJ]
    module
  have hdet3 : LinearMap.det (1 - u • J) * LinearMap.det (1 + u • J) = c ^ Fintype.card E := by
    rw [← map_mul, h3, det_smul_one]
  have hlhs : LinearMap.det (1 - u • J) * LinearMap.det (1 - u • G.hashimoto R) =
      LinearMap.det (c • LinearMap.id - X ∘ₗ Y) := by
    rw [← map_mul, h1]
  have hWA := det_smul_sub_comp_comm c X Y
  have e1 : c • LinearMap.id - Y ∘ₗ X =
      c • (1 : Module.End R (V → R)) - u • G.adj R + u ^ 2 • G.deg R := by
    rw [h2]; apply LinearMap.ext; intro y
    simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply,
      LinearMap.id_apply, Module.End.one_apply]
    module
  rw [e1] at hWA
  have hreg : IsRegular (LinearMap.det (1 - u • J)) := by
    have : IsRegular (c ^ Fintype.card E) := hc.pow _
    rw [← hdet3] at this
    exact (isRegular_mul_iff.mp this).1
  apply hreg.left
  simp only
  linear_combination (c ^ Fintype.card V) * hlhs + hWA -
    LinearMap.det (c • (1 : Module.End R (V → R)) - u • G.adj R + u ^ 2 • G.deg R) * hdet3

omit [Fintype V] [DecidableEq V] in
/-- When the reversal has no fixed points, `det(1 + u J) = (1 − u²)^(|E|/2)`, and `|E|` is even:
there is one factor `1 − u²` for each undirected edge. -/
theorem det_one_add_smul_flip (hfix : ∀ e, G.rev e ≠ e) (u : R) :
    2 * (Fintype.card E / 2) = Fintype.card E ∧
      LinearMap.det (1 + u • G.flip R) = (1 - u ^ 2) ^ (Fintype.card E / 2) := by
  classical
  let idx : E → ℕ := fun e => (Fintype.equivFin E e : ℕ)
  have hidx : ∀ e e', idx e = idx e' → e = e' := fun e e' h =>
    (Fintype.equivFin E).injective (Fin.ext h)
  let O := {e : E // idx e < idx (G.rev e)}
  have hlt : ∀ e, ¬ idx e < idx (G.rev e) → idx (G.rev e) < idx (G.rev (G.rev e)) := by
    intro e he
    rw [G.rev_rev]
    rcases lt_or_eq_of_le (not_lt.mp he) with h | h
    · exact h
    · exact absurd (hidx _ _ h) (hfix e)
  let σ : O ⊕ O ≃ E :=
    { toFun := Sum.elim (fun o => o.1) (fun o => G.rev o.1)
      invFun := fun e => if h : idx e < idx (G.rev e) then Sum.inl ⟨e, h⟩
        else Sum.inr ⟨G.rev e, hlt e h⟩
      left_inv := by
        rintro (⟨e, he⟩ | ⟨e, he⟩)
        · simp [he]
        · have : ¬ idx (G.rev e) < idx e := not_lt.mpr he.le
          simp [this, G.rev_rev]
      right_inv := by
        intro e
        by_cases h : idx e < idx (G.rev e)
        · simp [h]
        · simp [h, G.rev_rev] }
  have hσ : ∀ x, G.rev (σ x) = σ x.swap := by
    rintro (⟨e, he⟩ | ⟨e, he⟩)
    · rfl
    · exact G.rev_rev e
  have hcard : Fintype.card E = 2 * Fintype.card O := by
    rw [← Fintype.card_congr σ, Fintype.card_sum, two_mul]
  have hhalf : Fintype.card E / 2 = Fintype.card O := by omega
  refine ⟨by omega, ?_⟩
  rw [hhalf]
  exact det_one_add_smul_funLeft_swap u G.rev σ hσ

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
/-- `1 − X²` is a non-zero-divisor in `R[X]` for every commutative ring `R`: up to the unit `−1`
it is the monic `X² − 1`. -/
theorem isRegular_one_sub_X_sq : IsRegular (1 - Polynomial.X ^ 2 : Polynomial R) := by
  have hm := (Polynomial.monic_X_pow_sub_C (1 : R) two_ne_zero).isRegular
  have h : (1 - Polynomial.X ^ 2 : Polynomial R) = -1 * (Polynomial.X ^ 2 - Polynomial.C 1) := by
    simp only [map_one]; ring
  rw [h]
  exact (isUnit_one.neg).isRegular.mul hm

/-- **Ihara–Bass in `R[u]`**, with no hypothesis: the identity of `ihara_bass` holds for the
indeterminate `u = X`, where `1 − u²` is always a non-zero-divisor. -/
theorem ihara_bass_polynomial :
    (1 - Polynomial.X ^ 2 : Polynomial R) ^ Fintype.card V *
        LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R)) =
      LinearMap.det (1 + (Polynomial.X : Polynomial R) • G.flip (Polynomial R)) *
        LinearMap.det ((1 - Polynomial.X ^ 2 : Polynomial R) •
            (1 : Module.End (Polynomial R) (V → Polynomial R)) -
          (Polynomial.X : Polynomial R) • G.adj (Polynomial R) +
          (Polynomial.X ^ 2 : Polynomial R) • G.deg (Polynomial R)) :=
  G.ihara_bass Polynomial.X isRegular_one_sub_X_sq

/-- **Ihara–Bass, Bass's form**, in `R[u]`: for a graph whose reversal has no fixed points,
`(1 − u²)^|V| det(1 − uB) = (1 − u²)^(|E|/2) det((1 − u²) − uA + u²D)`. -/
theorem ihara_bass_free (hfix : ∀ e, G.rev e ≠ e) :
    (1 - Polynomial.X ^ 2 : Polynomial R) ^ Fintype.card V *
        LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R)) =
      (1 - Polynomial.X ^ 2 : Polynomial R) ^ (Fintype.card E / 2) *
        LinearMap.det ((1 - Polynomial.X ^ 2 : Polynomial R) •
            (1 : Module.End (Polynomial R) (V → Polynomial R)) -
          (Polynomial.X : Polynomial R) • G.adj (Polynomial R) +
          (Polynomial.X ^ 2 : Polynomial R) • G.deg (Polynomial R)) := by
  rw [G.ihara_bass_polynomial, (G.det_one_add_smul_flip hfix Polynomial.X).2]

/-- The Ihara–Bass results collected for the paper (`prop:ihara-bass-formula`). -/
theorem ihara_bass_statement :
    (∀ u : R, IsRegular (1 - u ^ 2) →
      (1 - u ^ 2) ^ Fintype.card V * LinearMap.det (1 - u • G.hashimoto R) =
        LinearMap.det (1 + u • G.flip R) *
          LinearMap.det ((1 - u ^ 2) • (1 : Module.End R (V → R)) - u • G.adj R +
            u ^ 2 • G.deg R)) ∧
    ((∀ e, G.rev e ≠ e) →
      2 * (Fintype.card E / 2) = Fintype.card E ∧
      (∀ u : R, LinearMap.det (1 + u • G.flip R) = (1 - u ^ 2) ^ (Fintype.card E / 2)) ∧
      (1 - Polynomial.X ^ 2 : Polynomial R) ^ Fintype.card V *
          LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R)) =
        (1 - Polynomial.X ^ 2 : Polynomial R) ^ (Fintype.card E / 2) *
          LinearMap.det ((1 - Polynomial.X ^ 2 : Polynomial R) •
              (1 : Module.End (Polynomial R) (V → Polynomial R)) -
            (Polynomial.X : Polynomial R) • G.adj (Polynomial R) +
            (Polynomial.X ^ 2 : Polynomial R) • G.deg (Polynomial R))) :=
  ⟨fun u hc => G.ihara_bass u hc, fun hfix =>
    ⟨(G.det_one_add_smul_flip (R := R) hfix 0).1, fun u => (G.det_one_add_smul_flip hfix u).2,
      G.ihara_bass_free hfix⟩⟩

end Graph

end IharaBass
