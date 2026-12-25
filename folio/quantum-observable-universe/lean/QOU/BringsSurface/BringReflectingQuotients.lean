import QOU.BringsSurface.BringQuotientClassification
import QOU.BringsSurface.BringReflectionParity
import MathlibExt.MirrorComplex
import Mathlib.GroupTheory.Coset.Defs
import Mathlib.Tactic.Group

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The reflecting quotients of Bring's surface, for every subgroup of `S₅`

The barycentric `(2, 4, 5)` triangulation of Bring's surface has 240 triangles. The group
`Γ = S₅ × C₂` acts simply transitively on them, with `c`, the generator of `C₂`, the central
reflection. So the triangles are the elements of `Γ`, and the triangle on the other side of a side
of `g` is `g` times one of the three reflections `(T, c)`, `(S T, c)`, `(A T, c)` of
`ReflectionParity.triangle_reflections`. For `H ≤ S₅` the triangles of `B / (H × ⟨c⟩)` are therefore
the cosets `(H × ⟨c⟩) g`, and a side is a mirror when the reflection fixes the coset.

`reflecting_quotient_signature`: every `H` is conjugate to exactly one of the 19 representatives,
and the signature of `B / (H × ⟨c⟩)` is the row of that representative in `sigRefl`: the Euler
characteristic of the underlying surface, whether it is orientable, the number of boundary curves,
the cone points and the corner reflectors.

The proof compares the cosets with an explicit triangulated surface on `120 / |H|` triangles, and
computes its signature with `MirrorComplex.isSignature_of_cert`. The numbers in `dat` are
certificates that the kernel checks; nothing is assumed about them.
-/

set_option autoImplicit false

namespace QOU.Brings.ReflectingQuotients

open Equiv MathlibExt MathlibExt.MirrorComplex QOU.BringRegularMap
open QOU.Brings.ReflectionParity (T)
open QOU.Brings.OrbifoldSignatures (sigRefl)
open SubgroupsS5 (rep code cmul cinv ce)

/-! ## The triangles of the quotient -/

/-- The symmetry group of Bring's surface with the central reflection `c`. -/
abbrev Γ := Perm (Fin 5) × Multiplicative (ZMod 2)

/-- The central reflection. -/
def c : Multiplicative (ZMod 2) := Multiplicative.ofAdd 1

/-- The `S₅`-parts of the reflections in the sides vertex–edge, vertex–face and edge–face. -/
def refl : Fin 3 → Perm (Fin 5) := ![T, S * T, A * T]

/-- The angles of a triangle are `π/5` at the face centre, `π/2` at the edge midpoint and `π/4` at
the vertex; the corner `k` lies opposite the side `k`. -/
def angle : Fin 3 → ℕ := ![5, 2, 4]

/-- The triangles of `B / (H × ⟨c⟩)`. -/
def Tri (H : Subgroup (Perm (Fin 5))) : Type :=
  Quotient (QuotientGroup.rightRel (H.prod (⊤ : Subgroup (Multiplicative (ZMod 2)))))

/-- The triangle of `B / (H × ⟨c⟩)` under `g`. -/
def tri (H : Subgroup (Perm (Fin 5))) (g : Γ) : Tri H := Quotient.mk _ g

theorem tri_eq_iff {H : Subgroup (Perm (Fin 5))} {g h : Γ} :
    tri H g = tri H h ↔ h.1 * g.1⁻¹ ∈ H := by
  rw [tri, tri, Quotient.eq, QuotientGroup.rightRel_apply, Subgroup.mem_prod]
  exact and_iff_left trivial

/-- The triangle on the other side of the side `i`. -/
def across (H : Subgroup (Perm (Fin 5))) (i : Fin 3) : Tri H → Tri H :=
  Quotient.lift (fun g : Γ => tri H (g * (refl i, c))) fun g h hgh => by
    have h1 := tri_eq_iff.1 (Quotient.sound hgh : tri H g = tri H h)
    refine tri_eq_iff.2 ?_
    simpa [mul_assoc] using h1

theorem across_tri (H : Subgroup (Perm (Fin 5))) (i : Fin 3) (g : Γ) :
    across H i (tri H g) = tri H (g * (refl i, c)) := rfl

/-! ## Explicit models -/

/-- A triangulated surface on the triangles `0, …, p`, with a certificate for its signature.
Functions on the triangles are packed in base 128. -/
structure Dat where
  /-- the last triangle -/
  p : ℕ
  /-- the code of an element of the coset of each triangle -/
  x : List ℕ
  /-- the neighbours -/
  R : Fin 3 → ℕ
  /-- a representative of each vertex -/
  C : Fin 3 → ℕ
  /-- a two-colouring -/
  f : ℕ
  /-- a closed walk of odd length from the triangle `0` -/
  w : List (Fin 3)
  /-- the mirror sides in order -/
  b : List (ℕ × Fin 3)

/-- The 19 models, in the order of `SubgroupsS5.rep`. -/
def dat : Fin 19 → Dat := ![
  { p := 119
    x := [18056, 9992, 14416, 9985, 13408, 18049, 6352, 6338, 13345, 5344, 5316, 14353, 17048,
          14402, 16922, 1249, 1228, 8984, 13380, 8732, 2257, 2250, 8963, 17930, 794, 787,
          8473, 13324, 8284, 17027, 9740, 668, 675, 16537, 14346, 16474, 5155, 1802, 1809,
          4322, 16915, 4259, 16523, 9796, 4252, 6163, 1676, 1697, 4308, 8739, 4371, 8459,
          17986, 4378, 1123, 1116, 12386, 17937, 12449, 12372, 6275, 8291, 2131, 5764,
          5792, 724, 2138, 9761, 12561, 5379, 16467, 5890, 5904, 738, 5148, 8396, 14465,
          8417, 10307, 10328, 1291, 6170, 12820, 9824, 13072, 12834, 16586, 13569, 16593,
          17475, 17496, 2187, 18000, 12960, 8900, 12428, 10433, 10440, 1305, 17419, 6296,
          17608, 17433, 17090, 13576, 17104, 12554, 17601, 2201, 10251, 5400, 10265, 14472,
          8928, 12932, 1620, 13058, 1634, 5652, 5666]
    R := ![0xebcfbe7ed7aee1d96adefaf5aa65e98b44fa19b84c97cb8c8dbba2c4d7aa4e98106163c8f1d60bedeadc68cacd85f4695356b54ce613532794911c7551903b8679f1c7ecde9970e4bb66a54d3126b8b2c208540e4a7510b3e2861b1060391284820f1a081890a18001,
      0xe9cb577bfdb75cd7c6cd8dfd7253a3827e99d36d66e72a4708d876ec870a3c0d0ff3bdcb8f1396f79addab6d8afaf59654a4aa8285c9a62596ce4a26c8229f88ecec136f8cbc30e9c162ad0a326049690563d4a71a911a1147849c341cb860a4c8831c305811000202,
      0xe7d7b69efc7960b76766dd163a6ba942bcec58e6709b76f47df1776acb120e77f25f667992fe174da934b8d6d565cb6aaba74564f4f2d2b0492a348428cfb83d0e13d8068e18765dcb7645199362bc8a91ea87284c305a24024e8836643162a10910043408a001c283]
    C := ![0x9b62c4d9b62c2c6b62c586b626b51eb0c4d9b34fac9a50a2c6a7ec58302560f6ad47ac313669f0c51a9458d4f89302560f6a3d6183018f9f0c51a942804f9f12604ac1e3c0183018f860250a013e244801e3c0180c1809402244801e00306020448000180810000080,
      0xe7cf9d4e776eccb716ddbaf12a57a942bbca14264c7576eb4b7162c4af120d457056d078f1d4c74920b4688e2c43cb60ab56b4e3c4ee8ba748911b4348c9a73c7969c5668e0e4e5cba4462cd13267861c106870e2e3058b2610608103810c161020804080040008000,
      0x84de1426ede4485f2102f5f0a040849a040329a4266ede448412102f5f08ac0804211980653266edcac82a8102f5f088402058c9914993076e58a952c8100a5e28b102058c990e983962a541a01428b10200cc870e58a831428010061c38006280030e001800600000]
    f := 0x0
    w := [0, 1, 0, 1, 2, 1, 0, 1, 2, 1, 0, 1, 2]
    b := [] },
  { p := 59
    x := [18056, 9992, 14416, 9985, 13408, 18049, 6352, 6338, 13345, 5344, 5316, 14353, 17048,
          14402, 16922, 1249, 1228, 8984, 13380, 8732, 2257, 2250, 8963, 17930, 794, 787,
          8473, 13324, 8284, 17027, 668, 675, 16537, 14346, 16474, 5155, 1802, 1809, 4259,
          16523, 4252, 6163, 8739, 8459, 17986, 1123, 1116, 17937, 12449, 8291, 2131, 5890,
          5904, 5148, 8396, 14465, 8417, 18000, 8900, 10433]
    R := ![0x6ed9a3076e973958a53384ad51b34e7d91c56c57975a64a9a544cb28208110e487508b3c2861b1060391284820f1a081890a18001,
      0x72d5db45eb9d38629d9a56ed95a15a90ea8646582a2c556143079490363d31f1a8d120144849c341cb860a4c8831c305811000202,
      0x76e19ba6ec16ac72c9436488dab440794b13470baf5c60a2b26a88a61e9c7224a305a13e24e8836643162a10910043408a001c283]
    C := ![0x50514143c18a14503d4063c18a1428784a81e0031e0c04a1402784801e3c0010c1809402244801e00306020448000180810000080,
      0x6ec16306ec11ac58a4e302e8d1ac344d49c3470b97463859a264c61c106870e2e3058b2610608103810c161020804080040008000,
      0x4ab92a54ab97252a58aa54ab8b152c1cb102c552872c54a830e28b10200ca870e58a831428010061c38006280030e001800600000]
    f := 0x0
    w := [0, 1, 0, 1, 2, 1, 0, 1, 2, 1, 0, 1, 2]
    b := [(18, 1), (41, 2), (50, 2), (27, 1), (40, 1), (59, 2), (55, 2), (30, 1)] },
  { p := 59
    x := [18056, 9992, 14416, 13408, 6352, 6338, 5344, 5316, 17048, 14402, 16922, 8984, 13380, 8732,
          8963, 17930, 794, 787, 17027, 9740, 668, 675, 5155, 1802, 1809, 4322, 16915,
          6163, 1676, 1697, 4308, 8739, 1116, 12386, 17937, 12449, 12372, 6275, 2138, 9761,
          12561, 5379, 8396, 14465, 8417, 10307, 10328, 16586, 13569, 16593, 17475, 17496,
          12428, 10433, 1305, 6296, 17608, 12554, 1620, 1634]
    R := ![0x76e97b05ccd5aa6ca543872dd2a36ad19313a9969e5860ca02a9139336450a21e58f8d3838d0a2e48a07104028b180c4820c10001,
      0x72d1dae62b19ba6ab5ba74ce19364480f9d60bcd1c30acbaa52514242494823423889e186ca9912583930c147841a2c5080200182,
      0x74ed8b05ac95ac52d9cb85095bb46a8d9af386d719545cf1628849a74c4120f448069f3a2c51a3020a86244420e06301090e14001]
    C := ![0x58b161058b0a2c28b16100c4162c2810a0620188100850a0428503100c4080428100140c1801008100060c0020400180040000000,
      0x74e94304aa55a352a543050952a3568d4a8266d299463cc961a649933628c8f1e5868d262050a1e206831028108060c1020608000,
      0x4c8131d3a60c203044e9d4c74898308089d3a9888730602a0221ce871c442980a388870e388850a3838700142800e002800000000]
    f := 0x0
    w := [0, 1, 0, 2, 1, 0, 1, 2, 1, 0, 1, 2, 1]
    b := [(22, 0), (32, 0), (58, 0), (59, 0), (38, 0), (27, 0)] },
  { p := 39
    x := [18056, 9992, 14416, 9985, 13408, 18049, 6352, 6338, 13345, 5344, 5316, 14353, 17048,
          16922, 1249, 1228, 8984, 13380, 8732, 8963, 794, 787, 13324, 8284, 17027, 9740,
          675, 16915, 4259, 9796, 6163, 1697, 6275, 5792, 2138, 12561, 10328, 13072, 16586,
          16593]
    R := ![0x46953224e90f9e4280c9a2a70e93243cd8d305c50c2c20a100e4420e16081890a18001,
      0x48890a73e9929b4660b15404c89e1e74e0e3428c892e503860a488031a305811000202,
      0x4a8d3a04c78ea432890972848f90383869b18684981058a930c1088f042c08a001c283]
    C := ![0x1c2470e122470e12247001c04489003800e02044890038001020448000040810000080,
      0x468d19e4678c9e3278c921a48c8c242068d184820c102068c041020804080040008000,
      0x3e7cf9f3e7cf933e4c513264c51314289832628500140c180062800306001800600000]
    f := 0x0
    w := [0, 1, 2, 1, 0, 1, 2, 1, 2]
    b := [] },
  { p := 29
    x := [18056, 9992, 14416, 13408, 6352, 6338, 5344, 5316, 17048, 14402, 16922, 8984, 13380, 8732,
          8963, 17930, 794, 17027, 668, 675, 5155, 1802, 1809, 6163, 8739, 1116, 17937,
          12449, 8396, 14465]
    R := ![0xe9c3658c932e68794303470a2a44907104028b180c4820c10001,
      0xd192c74e15226cc0e2048b93125038c0c147841a2c5080200182,
      0xe9b3854a122e3cd191a6058a2c20986224020e06301090e14001]
    C := ![0x90408482120c10904004830008100060c0020400180040000000,
      0xe9b363ca0d2e3c7941a3440a1e206831028108060c1020608000,
      0xb192c58c851c5828e0a1c7050a3838700142800e002800000000]
    f := 0x307e07c6
    w := []
    b := [(12, 1), (23, 2), (23, 0), (20, 0), (25, 0), (28, 0), (27, 0), (29, 0), (29, 2), (18, 1)] },
  { p := 29
    x := [18056, 9992, 14416, 9985, 13408, 18049, 6352, 13345, 5344, 5316, 14353, 17048, 1249, 1228,
          8984, 13380, 2257, 8963, 8473, 13324, 17027, 16537, 5155, 16523, 6163, 8459,
          1123, 1116, 2131, 5148]
    R := ![0xd983a58b9c32689111a54a0a122c9871c4078418081880a18001,
      0xe973664d1438448182630b151e206920c1448e062c5010e00202,
      0xd1c2c74a98246cc8e185c5901050393222820f1a180890008283]
    C := ![0x80c0c4080818188081830310102000c0c0408800180810000080,
      0xb182c58918245890b0e4858a082c38716282040e080040008000,
      0xd91364489122441911a0c8831200683000c48006001800600000]
    f := 0x0
    w := [0, 1, 0, 1, 2, 1, 0, 1, 2, 1, 0, 1, 2]
    b := [(2, 2), (13, 1), (19, 1), (28, 2), (24, 2), (15, 1), (9, 1), (10, 2), (16, 2), (29, 1),
          (27, 1), (6, 2)] },
  { p := 29
    x := [18056, 9992, 14416, 9985, 13408, 18049, 6352, 13345, 5344, 5316, 14353, 17048, 1249, 1228,
          8984, 13380, 2257, 2250, 8963, 8473, 13324, 17027, 16537, 14346, 5155, 16523,
          9796, 8459, 1123, 1116]
    R := ![0xd183274d9c224c90d2c54b8a122ca071c4078418081880a18001,
      0xe9b3850b92324089a1860a9612206930c1478e062c5010e00202,
      0xc1a2c7099d206c70c322c5171054394244420f1a180890008283]
    C := ![0x30c1830606183008c181808c020400c0c0408100180810000080,
      0xc182660998144c587262c50a082c38716282040e080040008000,
      0x6912234891220c88d06448831200683000c48006001800600000]
    f := 0x0
    w := [0, 2, 1, 0, 2, 1, 2, 1, 0, 1, 2]
    b := [(2, 2), (13, 1), (29, 1), (6, 2)] },
  { p := 23
    x := [18056, 9992, 14416, 9985, 13408, 6352, 6338, 13345, 17048, 14402, 16922, 1228, 8963,
          17930, 794, 787, 8284, 1809, 16915, 4259, 12449, 6275, 8417, 10307]
    R := ![0x2a50b96223c98d242880b183830710241030814001,
      0x2c5c9111e54a0b263048e201868506284010e00202,
      0x2c5ca15203869314488880e3c28c16084810018203]
    C := ![0x2c5828500142800014285000028500002810000080,
      0x2850a141a2868d14286870e281070e081000008000,
      0x1e3c78f1e3c7861e183060c1830000180000000000]
    f := 0x0
    w := [1, 0, 1, 2, 1, 0, 1, 2, 1]
    b := [] },
  { p := 19
    x := [18056, 9992, 14416, 9985, 13408, 13345, 5344, 5316, 1249, 1228, 13380, 8732, 13324, 8284,
          9740, 9796, 1697, 5792, 12561, 13072]
    R := ![0x26488111c3c5891a1c6051410406040c001,
      0x2240992182848f0e3868616201810a00202,
      0x244c78e22405881a1828c08284870004103]
    C := ![0xc183060c18006001800600180000000000,
      0x244870e1c38585161028508102840000000,
      0x20408100e1c3870e1c3800e000000000000]
    f := 0x0
    w := [0, 2, 1]
    b := [(18, 0), (19, 0)] },
  { p := 19
    x := [18056, 9992, 14416, 13408, 6352, 5344, 5316, 17048, 8984, 13380, 8732, 8963, 17027, 9740,
          675, 6163, 1697, 2138, 12561, 16586]
    R := ![0x244c8901e3868b182830710241820a10001,
      0x2240992182c48f1c1868508284070200182,
      0x244c78d22288080e3828c160c4820c10001]
    C := ![0xa142850a00285000028500002800000000,
      0x244878d1e286870e281870e0c1820608000,
      0x2040810162c30b161830000180000000000]
    f := 0x670e6
    w := []
    b := [(10, 0), (14, 0), (15, 0), (17, 0), (16, 0), (13, 0)] },
  { p := 19
    x := [18056, 9992, 9985, 13408, 18049, 13345, 5344, 5316, 1249, 1228, 13380, 8732, 13324, 8284,
          9740, 9796, 1697, 5792, 12561, 13072]
    R := ![0x244c8111c3c5891a1c605140c4020c10001,
      0x2240992182848f0e3868816181040214180,
      0x264878e2240688161828c06284810e00202]
    C := ![0x10184061018008021800802180010200080,
      0x244870e1c38585160c285060c2800600000,
      0x20408100e1c3870e1c3820e001020008000]
    f := 0x0
    w := [0, 1, 2, 1, 0, 1, 2, 1, 2]
    b := [(0, 1), (13, 2), (11, 2), (4, 1), (8, 1), (19, 2), (18, 2), (6, 1)] },
  { p := 14
    x := [18056, 9992, 14416, 9985, 13408, 18049, 13345, 5316, 14353, 1249, 1228, 2257, 8473, 13324,
          16537]
    R := ![0x3050e103430b0e241840a08001,
      0x2c6891c286050e0c4010c00202,
      0x3048e161868808280870008283]
    C := ![0x24489120048102000810000080,
      0x3030c101830808180040008000,
      0xc50306281830e0c1800600000]
    f := 0x478e
    w := []
    b := [(2, 0), (2, 2), (10, 1), (13, 1), (11, 2), (8, 2), (7, 1), (7, 0), (4, 0)] },
  { p := 11
    x := [18056, 9992, 14416, 6352, 6338, 14402, 16922, 17930, 787, 1809, 12449, 8417]
    R := ![0x142c4090c1c205040c001,
      0x16245080a103860600082,
      0x162838612201820a10080]
    C := ![0x160c18006001800600080,
      0x14283060c181020408000,
      0x102040808102040000000]
    f := 0xa66
    w := []
    b := [(0, 2), (8, 1), (11, 1), (11, 2), (10, 2), (3, 1), (1, 1), (1, 2)] },
  { p := 9
    x := [18056, 9992, 13408, 5344, 5316, 13380, 8732, 9740, 1697, 12561]
    R := ![0x4880e18205040c001,
      0x4090a103860604100,
      0x48710181820a10001]
    C := ![0x18306001800600000,
      0x4870e181020408000,
      0x40808102040000000]
    f := 0x29a
    w := []
    b := [(0, 1), (6, 2), (6, 0), (7, 0), (8, 0), (9, 0), (9, 2), (3, 1)] },
  { p := 9
    x := [18056, 9992, 14416, 9985, 13408, 18049, 6352, 13345, 5316, 1228]
    R := ![0x40908081870a18001,
      0x48806143010e00202,
      0x38412180880008283]
    C := ![0x100040810000080,
      0x20408080040008000,
      0x40800000000000000]
    f := 0x0
    w := [0, 1, 0, 1, 2]
    b := [(2, 2), (9, 1), (8, 1), (6, 2)] },
  { p := 5
    x := [18056, 9992, 14416, 6352, 6338, 14402]
    R := ![0x205040c001,
      0x2050600082,
      0x1820a10080]
    C := ![0x80,
      0x1020408000,
      0x2040000000]
    f := 0x26
    w := []
    b := [(0, 2), (3, 1), (1, 1), (1, 2)] },
  { p := 4
    x := [18056, 9992, 14416, 13408, 5316]
    R := ![0x40608001,
      0x40200182,
      0x30808001]
    C := ![0x0,
      0x30608000,
      0x40000000]
    f := 0x16
    w := []
    b := [(2, 0), (2, 2), (4, 1), (4, 0), (3, 0)] },
  { p := 1
    x := [18056, 9992]
    R := ![0x1,
      0x80,
      0x80]
    C := ![0x80,
      0x0,
      0x0]
    f := 0x2
    w := []
    b := [(0, 1), (0, 2), (1, 2), (1, 1)] },
  { p := 0
    x := [18056]
    R := ![0x0,
      0x0,
      0x0]
    C := ![0x0,
      0x0,
      0x0]
    f := 0x0
    w := []
    b := [(0, 0), (0, 2), (0, 1)] }]

/-- The digit `t` of `a` in base 128. -/
def look (a t : ℕ) : ℕ := a / 128 ^ t % 128

/-- The neighbours in the model. -/
def Dat.r (D : Dat) (i : Fin 3) (t : Fin (D.p + 1)) : Fin (D.p + 1) :=
  Fin.ofNat (D.p + 1) (look (D.R i) t)

/-- The certificate of the model. -/
def Dat.cert (D : Dat) : Cert (Fin (D.p + 1)) where
  c k t := Fin.ofNat (D.p + 1) (look (D.C k) t)
  f t := D.f.testBit t
  t₀ := 0
  w := D.w
  b := D.b.map fun q => (Fin.ofNat (D.p + 1) q.1, q.2)

/-- The row of the table. -/
def sig (i : Fin 19) : ℤ × Bool × ℕ × List ℕ × List ℕ := sigRefl.getD i (0, true, 0, [], [])

theorem good : ∀ i : Fin 19, (dat i).cert.Good (dat i).r (sig i).2.1 := by decide +kernel

theorem sig_ok : ∀ i : Fin 19, let C := (dat i).cert; let r := (dat i).r
    ∑ k, ((Finset.univ.filter fun t => C.c k t = t).card : ℤ) -
      ∑ j, ((Finset.univ.filter fun t => t ≤ r j t).card : ℤ) + Fintype.card (Fin ((dat i).p + 1)) =
        (sig i).1 ∧
    (sig i).2.2.1 = (if C.b = [] then 0 else 1) ∧
    (∀ d ∈ (sig i).2.2.2.1 ++ (sig i).2.2.2.2, d ≤ 10) ∧
    ∀ d < 11, 2 ≤ d →
      ∑ k, (Finset.univ.filter fun t =>
        C.c k t = t ∧ ¬ C.OnMirror r k t ∧ C.size k t * d = 2 * angle k).card =
          (sig i).2.2.2.1.count d ∧
      ∑ k, (Finset.univ.filter fun t =>
        C.c k t = t ∧ C.OnMirror r k t ∧ C.size k t * d = angle k).card =
          (sig i).2.2.2.2.count d := by decide +kernel

theorem model_signature (i : Fin 19) : IsSignature (dat i).r angle (sig i) :=
  isSignature_of_cert (good i) angle (sig i) (by decide) rfl (sig_ok i).1 (sig_ok i).2.1
    (sig_ok i).2.2.1 (sig_ok i).2.2.2

/-! ## The model is the quotient -/

/-- The permutation with a given code. -/
theorem exists_perm {n : ℕ} (h : n ∈ ce 18) : ∃ σ : Perm (Fin 5), code σ = n :=
  let ⟨σ, _, h⟩ := SubgroupsS5.mem_rep_of_mem_ce (i := 18) h
  ⟨σ, h⟩

theorem x_ok : ∀ (i : Fin 19) (t : Fin ((dat i).p + 1)), (dat i).x.getD t 0 ∈ ce 18 := by
  decide +kernel

theorem code_refl : ∀ k, code (refl k) = ![9992, 14416, 9985] k := by decide +kernel

theorem x_r : ∀ (i : Fin 19) (k : Fin 3) (t : Fin ((dat i).p + 1)),
    cmul (cmul ((dat i).x.getD t 0) (![9992, 14416, 9985] k)) (cinv ((dat i).x.getD ((dat i).r k t) 0)) ∈
      ce i := by decide +kernel

theorem x_inj : ∀ (i : Fin 19) (s t : Fin ((dat i).p + 1)),
    cmul ((dat i).x.getD t 0) (cinv ((dat i).x.getD s 0)) ∈ ce i → s = t := by decide +kernel

theorem x_zero : ∀ i : Fin 19, (dat i).x.getD (0 : Fin ((dat i).p + 1)) 0 = 18056 := by
  decide +kernel

theorem refl_sq : ∀ k, refl k * refl k = 1 := by decide

/-- A predicate on `S₅` that holds at `1` and is kept by the three reflections holds everywhere. -/
theorem refl_induction {P : Perm (Fin 5) → Prop} (h1 : P 1) (hr : ∀ k g, P g → P (g * refl k)) :
    ∀ g, P g := by
  have hk : ∀ k g, P g ↔ P (g * refl k) := fun k g => ⟨hr k g, fun h => by
    simpa [mul_assoc, refl_sq] using hr k _ h⟩
  have key : ∀ h ∈ Subgroup.closure ({S, A} : Set (Perm (Fin 5))), ∀ g, P g ↔ P (g * h) := by
    intro h hh
    induction hh using Subgroup.closure_induction with
    | mem x hx =>
      intro g
      rcases hx with rfl | rfl
      · rw [hk 1 g, hk 0, mul_assoc, show refl 1 * refl 0 = S by decide]
      · rw [hk 2 g, hk 0, mul_assoc, show refl 2 * refl 0 = A by decide]
    | one => simp
    | mul x y _ _ hx hy => intro g; rw [hx g, hy, mul_assoc]
    | inv x _ hx => intro g; rw [hx (g * x⁻¹), inv_mul_cancel_right]
  intro g
  have := (key g (closure_S_A ▸ Subgroup.mem_top g) 1).1 h1
  rwa [one_mul] at this

/-- The triangles of `B / (H × ⟨c⟩)` are those of the model of the representative of `H`. -/
theorem exists_equiv {H : Subgroup (Perm (Fin 5))} {i : Fin 19} {y : Perm (Fin 5)}
    (hy : ∀ σ, σ ∈ rep i ↔ y * σ * y⁻¹ ∈ H) :
    ∃ e : Fin ((dat i).p + 1) ≃ Tri H, ∀ k t, e ((dat i).r k t) = across H k (e t) := by
  choose x hx using fun t : Fin ((dat i).p + 1) => exists_perm (x_ok i t)
  let φ : Fin ((dat i).p + 1) → Tri H := fun t => tri H (y * x t, 1)
  have hφ : ∀ k t, φ ((dat i).r k t) = across H k (φ t) := fun k t => by
    refine (tri_eq_iff.2 ?_).symm
    show y * x _ * (y * x t * refl k)⁻¹ ∈ H
    have h1 : x t * refl k * (x ((dat i).r k t))⁻¹ ∈ rep i := by
      rw [SubgroupsS5.mem_rep_iff, SubgroupsS5.code_mul, SubgroupsS5.code_mul,
        SubgroupsS5.code_inv, hx, hx, code_refl]
      exact x_r i k t
    have h2 := H.inv_mem ((hy _).1 h1)
    convert h2 using 1
    group
  refine ⟨Equiv.ofBijective φ ⟨fun s t h => ?_, fun v => ?_⟩, hφ⟩
  · refine x_inj i s t ?_
    rw [← hx, ← hx, ← SubgroupsS5.code_inv, ← SubgroupsS5.code_mul, ← SubgroupsS5.mem_rep_iff, hy]
    have h1 : y * x t * (y * x s)⁻¹ ∈ H := tri_eq_iff.1 h
    convert h1 using 1
    group
  · have key : ∀ g, ∃ t, φ t = tri H (y * g, 1) := by
      refine refl_induction ⟨0, ?_⟩ ?_
      · have : x 0 = 1 := SubgroupsS5.code_injective (by
          rw [hx, SubgroupsS5.code_one]; exact x_zero i)
        show tri H (y * x 0, 1) = _
        rw [this]
      · rintro k g ⟨t, ht⟩
        refine ⟨(dat i).r k t, ?_⟩
        rw [hφ, ht, across_tri]
        refine tri_eq_iff.2 ?_
        simp [mul_assoc]
    induction v using Quotient.ind with | _ g =>
    obtain ⟨t, ht⟩ := key (y⁻¹ * g.1)
    refine ⟨t, ht.trans (tri_eq_iff.2 ?_)⟩
    simp

/-- **The reflecting quotients of Bring's surface.** Every subgroup `H` of `S₅` is conjugate to
exactly one of the 19 representatives, and the signature of `B / (H × ⟨c⟩)` is the row of that
representative in `sigRefl`. -/
theorem reflecting_quotient_signature (H : Subgroup (Perm (Fin 5))) :
    ∃! i : Fin 19, (∃ y : Perm (Fin 5), ∀ σ, σ ∈ rep i ↔ y * σ * y⁻¹ ∈ H) ∧
      IsSignature (across H) angle (sig i) := by
  obtain ⟨i, ⟨y, hy⟩, hu⟩ := SubgroupsS5.existsUnique_conj_rep H
  obtain ⟨e, he⟩ := exists_equiv hy
  exact ⟨i, ⟨⟨y, hy⟩, (model_signature i).of_equiv e he⟩, fun j hj => hu j hj.1⟩

end QOU.Brings.ReflectingQuotients
