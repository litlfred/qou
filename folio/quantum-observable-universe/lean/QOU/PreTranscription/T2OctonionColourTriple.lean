import QOU.PreTranscription.T2FureyCayleyDicksonAether

/-!
# Stage `T2`: the colour triple inside the twice-doubled aether

`T2FureyCayleyDicksonAether` builds the octonions from the aether `k_q = K[x]/(x² − δx + 1)` by two
Cayley–Dickson doublings, `O = CD3 K δ γ γ'`. Here the loop value is split by a root:
`δ = q + q⁻¹` with `q · q⁻¹ = 1` (written `q`, `qi`). Left multiplication by the aether's trace-zero
generator `ℓ = 2x − δ` (`Aeth.ell`, with `ℓ² = δ² − 4 = h²`, `h = q − q⁻¹`) then splits `O` into
its `+h` and `−h` eigenspaces, and outside the aether each is a triple:

* `ell_mul_w*`, `ell_mul_w*'`: the six elements `w₁, w₂, w₃` and `w₁', w₂', w₃'` are eigenvectors of
  `L_ℓ` with eigenvalues `+h` and `−h`.
* `polar_w_w`, `polar_w'_w'`: both triples are isotropic for the octonion norm (every polar
  value inside a triple is `0`), so the norm puts no non-degenerate pairing on either one.
* `polar_w_w'`: the norm pairs the two triples diagonally, with values `−γh²`, `−γ'h²`, `−γγ'h²`;
  so when `γ, γ', h` are units the second triple is the dual of the first.
* `mul_w_w`: the product of two elements of the first triple lies in the second, by the cross
  product: `w₁w₂ = h w₃'`, `w₂w₃ = γ'h w₁'`, `w₃w₁ = γh w₂'`, `wᵢwᵢ = 0`, antisymmetric.
* `vol_w`: the trilinear form `vol(u, v, w) = polar(uv, w)` on the first triple is alternating on
  the basis and `vol(w₁, w₂, w₃) = −γγ'h³`, a volume form, non-zero when `γ, γ', h` are units.

The root choice decides which triple is `+h`: the second triple is the first with `q` and `q⁻¹`
exchanged (by definition), so the deck map `q ↦ q⁻¹` of `N32` exchanges the triple and its dual.
The split needs `h ≠ 0`, i.e. `q² ≠ 1`.

What this does **not** give: the quantum (`gl₃`-Hecke) braiding on the triple, and the
Cayley–Dickson parameters `γ, γ'`, which are chosen. Read on the colour fundamental `W` of
`def:flavoured-quantum-observable-universe`, the first triple is a rank-three object with a
volume form and no self-pairing from the norm; the symmetry group (automorphisms of `O` fixing `ℓ`)
is not formalised here.

Ring-first: `[CommRing K]`, no `Matrix`, no division, no `sorry`.

## References

* [baez2002] J. C. Baez, *The octonions*, Bull. AMS 39 (2002), §4.1 (`G₂` and the stabiliser `SU(3)`).
* [springer-veldkamp2000] T. A. Springer, F. D. Veldkamp, *Octonions, Jordan Algebras and Exceptional
  Groups*, Springer 2000, §1.8 (split octonions as Zorn vector matrices, `O = K² ⊕ W ⊕ W*`).
* [furey2016] C. Furey, *Standard model physics from an algebra?*, PhD thesis, Waterloo 2016
  (the colour triple as a Witt decomposition of `O`).
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace QOU.PreTranscription.T2OctonionColourTriple

open QOU.PreTranscription.T2FureyCayleyDicksonAether

variable {K : Type*} [CommRing K]

/-- The aether element `x − c`. -/
def xm {δ : K} (c : K) : Aeth K δ := ⟨-c, 1⟩

/-- `ℓ` inside `O`. -/
def Ell (δ γ γ' : K) : CD3 K δ γ γ' := ⟨⟨Aeth.ell δ, Aeth.zero⟩, CD2.zero⟩

section triples
variable (q qi γ γ' : K)

/-- The `+h` triple. -/
def w1 : CD3 K (q + qi) γ γ' := ⟨⟨Aeth.zero, xm qi⟩, CD2.zero⟩
def w2 : CD3 K (q + qi) γ γ' := ⟨CD2.zero, ⟨xm qi, Aeth.zero⟩⟩
def w3 : CD3 K (q + qi) γ γ' := ⟨CD2.zero, ⟨Aeth.zero, xm q⟩⟩
/-- The `−h` triple. -/
def w1' : CD3 K (q + qi) γ γ' := ⟨⟨Aeth.zero, xm q⟩, CD2.zero⟩
def w2' : CD3 K (q + qi) γ γ' := ⟨CD2.zero, ⟨xm q, Aeth.zero⟩⟩
def w3' : CD3 K (q + qi) γ γ' := ⟨CD2.zero, ⟨Aeth.zero, xm qi⟩⟩

end triples

/-- Sum in `O`. -/
def oadd {δ γ γ' : K} (u v : CD3 K δ γ γ') : CD3 K δ γ γ' := ⟨CD2.add u.fst v.fst, CD2.add u.snd v.snd⟩

/-- The polar form of the octonion norm, `N(u + v) − N(u) − N(v)`. -/
def polar {δ γ γ' : K} (u v : CD3 K δ γ γ') : K :=
  CD3.norm (oadd u v) - CD3.norm u - CD3.norm v

/-- The trilinear form `vol(u, v, w) = polar(uv, w)`. -/
def vol {δ γ γ' : K} (u v w : CD3 K δ γ γ') : K := polar (CD3.mul u v) w


set_option maxHeartbeats 4000000 in
/-- **`+h` triple.** `ℓ wᵢ = h wᵢ`. -/
theorem ell_mul_w (q qi γ γ' : K) (hq : q * qi = 1) :
    CD3.mul (Ell (q + qi) γ γ') (w1 q qi γ γ') = CD3.smul (q - qi) (w1 q qi γ γ') ∧ CD3.mul (Ell (q + qi) γ γ') (w2 q qi γ γ') = CD3.smul (q - qi) (w2 q qi γ γ') ∧ CD3.mul (Ell (q + qi) γ γ') (w3 q qi γ γ') = CD3.smul (q - qi) (w3 q qi γ γ') := by
  have := hq
  refine ⟨?_, ?_, ?_⟩ <;> (try ext) <;> simp only [Ell, w1, w2, w3, w1', w2', w3', xm, polar, vol, oadd, CD3.mul, CD3.smul, CD3.norm, CD2.norm, CD2.zero, CD2.ofK, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.ell, Aeth.norm, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.ofK, Aeth.zero] <;> grind

set_option maxHeartbeats 4000000 in
/-- **`−h` triple.** `ℓ wᵢ' = −h wᵢ'`. -/
theorem ell_mul_w' (q qi γ γ' : K) (hq : q * qi = 1) :
    CD3.mul (Ell (q + qi) γ γ') (w1' q qi γ γ') = CD3.smul (qi - q) (w1' q qi γ γ') ∧ CD3.mul (Ell (q + qi) γ γ') (w2' q qi γ γ') = CD3.smul (qi - q) (w2' q qi γ γ') ∧ CD3.mul (Ell (q + qi) γ γ') (w3' q qi γ γ') = CD3.smul (qi - q) (w3' q qi γ γ') := by
  have := hq
  refine ⟨?_, ?_, ?_⟩ <;> (try ext) <;> simp only [Ell, w1, w2, w3, w1', w2', w3', xm, polar, vol, oadd, CD3.mul, CD3.smul, CD3.norm, CD2.norm, CD2.zero, CD2.ofK, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.ell, Aeth.norm, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.ofK, Aeth.zero] <;> grind

set_option maxHeartbeats 4000000 in
/-- **Both triples are isotropic** for the octonion norm. -/
theorem triples_isotropic (q qi γ γ' : K) (hq : q * qi = 1) :
    CD3.norm (w1 q qi γ γ') = 0 ∧
    CD3.norm (w2 q qi γ γ') = 0 ∧
    CD3.norm (w3 q qi γ γ') = 0 ∧
    polar (w1 q qi γ γ') (w2 q qi γ γ') = 0 ∧
    polar (w1 q qi γ γ') (w3 q qi γ γ') = 0 ∧
    polar (w2 q qi γ γ') (w3 q qi γ γ') = 0 ∧
    CD3.norm (w1' q qi γ γ') = 0 ∧
    CD3.norm (w2' q qi γ γ') = 0 ∧
    CD3.norm (w3' q qi γ γ') = 0 ∧
    polar (w1' q qi γ γ') (w2' q qi γ γ') = 0 ∧
    polar (w1' q qi γ γ') (w3' q qi γ γ') = 0 ∧
    polar (w2' q qi γ γ') (w3' q qi γ γ') = 0 := by
  have := hq
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [Ell, w1, w2, w3, w1', w2', w3', xm, polar, vol, oadd, CD3.mul, CD3.smul, CD3.norm, CD2.norm, CD2.zero, CD2.ofK, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.ell, Aeth.norm, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.ofK, Aeth.zero] <;> grind

set_option maxHeartbeats 4000000 in
/-- **The norm pairs the triples diagonally**: `−γh²`, `−γ'h²`, `−γγ'h²`. -/
theorem polar_w_w' (q qi γ γ' : K) (hq : q * qi = 1) :
    polar (w1 q qi γ γ') (w1' q qi γ γ') = -γ * (q - qi) ^ 2 ∧
    polar (w1 q qi γ γ') (w2' q qi γ γ') = 0 ∧
    polar (w1 q qi γ γ') (w3' q qi γ γ') = 0 ∧
    polar (w2 q qi γ γ') (w1' q qi γ γ') = 0 ∧
    polar (w2 q qi γ γ') (w2' q qi γ γ') = -γ' * (q - qi) ^ 2 ∧
    polar (w2 q qi γ γ') (w3' q qi γ γ') = 0 ∧
    polar (w3 q qi γ γ') (w1' q qi γ γ') = 0 ∧
    polar (w3 q qi γ γ') (w2' q qi γ γ') = 0 ∧
    polar (w3 q qi γ γ') (w3' q qi γ γ') = -(γ * γ') * (q - qi) ^ 2 := by
  have := hq
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [Ell, w1, w2, w3, w1', w2', w3', xm, polar, vol, oadd, CD3.mul, CD3.smul, CD3.norm, CD2.norm, CD2.zero, CD2.ofK, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.ell, Aeth.norm, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.ofK, Aeth.zero] <;> grind

set_option maxHeartbeats 4000000 in
/-- **Cross product**: the product of two elements of the `+h` triple lies in the `−h` triple. -/
theorem mul_w_w (q qi γ γ' : K) (hq : q * qi = 1) :
    CD3.mul (w1 q qi γ γ') (w1 q qi γ γ') = (⟨CD2.zero, CD2.zero⟩ : CD3 K (q + qi) γ γ') ∧
    CD3.mul (w2 q qi γ γ') (w2 q qi γ γ') = (⟨CD2.zero, CD2.zero⟩ : CD3 K (q + qi) γ γ') ∧
    CD3.mul (w3 q qi γ γ') (w3 q qi γ γ') = (⟨CD2.zero, CD2.zero⟩ : CD3 K (q + qi) γ γ') ∧
    CD3.mul (w1 q qi γ γ') (w2 q qi γ γ') = CD3.smul (q - qi) (w3' q qi γ γ') ∧
    CD3.mul (w2 q qi γ γ') (w1 q qi γ γ') = CD3.smul (-(q - qi)) (w3' q qi γ γ') ∧
    CD3.mul (w2 q qi γ γ') (w3 q qi γ γ') = CD3.smul (γ' * (q - qi)) (w1' q qi γ γ') ∧
    CD3.mul (w3 q qi γ γ') (w2 q qi γ γ') = CD3.smul (-(γ' * (q - qi))) (w1' q qi γ γ') ∧
    CD3.mul (w3 q qi γ γ') (w1 q qi γ γ') = CD3.smul (γ * (q - qi)) (w2' q qi γ γ') ∧
    CD3.mul (w1 q qi γ γ') (w3 q qi γ γ') = CD3.smul (-(γ * (q - qi))) (w2' q qi γ γ') := by
  have := hq
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (try ext) <;> simp only [Ell, w1, w2, w3, w1', w2', w3', xm, polar, vol, oadd, CD3.mul, CD3.smul, CD3.norm, CD2.norm, CD2.zero, CD2.ofK, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.ell, Aeth.norm, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.ofK, Aeth.zero] <;> grind

set_option maxHeartbeats 4000000 in
/-- **Volume form** on the `+h` triple: `vol(w₁, w₂, w₃) = −γγ'h³`, alternating on the basis. -/
theorem vol_w (q qi γ γ' : K) (hq : q * qi = 1) :
    vol (w1 q qi γ γ') (w2 q qi γ γ') (w3 q qi γ γ') = -(γ * γ') * (q - qi) ^ 3 ∧
    vol (w2 q qi γ γ') (w3 q qi γ γ') (w1 q qi γ γ') = -(γ * γ') * (q - qi) ^ 3 ∧
    vol (w2 q qi γ γ') (w1 q qi γ γ') (w3 q qi γ γ') = (γ * γ') * (q - qi) ^ 3 ∧
    vol (w1 q qi γ γ') (w1 q qi γ γ') (w3 q qi γ γ') = 0 := by
  have := hq
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [Ell, w1, w2, w3, w1', w2', w3', xm, polar, vol, oadd, CD3.mul, CD3.smul, CD3.norm, CD2.norm, CD2.zero, CD2.ofK, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.ell, Aeth.norm, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.ofK, Aeth.zero] <;> grind

end QOU.PreTranscription.T2OctonionColourTriple
