"""The particles, nuclei, atoms and molecules of the paper, as data.

Every entry names the content block that defines it (``label``), the Lean
declaration that block points at (``lean_ref``, copied from the block's
``lean.ref``), and the Lean declarations that fix its data (``lean_data``).
The data is structural only: a braid word, an exact charge, a strand weight,
quark content, a nuclide ``(Z, N)``. The same catalogue feeds the Rust crate
``qou-particles``; both are generated from ``crates/qou-particles/catalogue.json``
by ``scripts/gen-particle-catalogue.py``.

Measured values are never part of a definition. ``Particle.comparison`` lists
data-refs (``qou.library.<entry>.<slug>``); :meth:`Particle.comparison_values`
reads them through :mod:`qou_substrate.library`. They are comparison data,
never an input to a derivation or a proof.

Example
-------
>>> from qou_substrate import particles
>>> e = particles.get("electron")
>>> e.word.writhe(), e.word.components()
(3, 2)
>>> e.charge
Fraction(-1, 1)
>>> particles.Nuclide(2, 2).a
4
"""

from __future__ import annotations

from dataclasses import dataclass, field
from fractions import Fraction
from typing import Optional

from ._particles_generated import FAMILIES as _FAMILIES
from ._particles_generated import PARTICLES as _PARTICLES

__all__ = [
    "BraidWord",
    "Nuclide",
    "Particle",
    "Family",
    "BORROMEAN",
    "PARTICLES",
    "FAMILIES",
    "get",
    "by_label",
    "by_kind",
    "writhe",
    "closure_perm",
    "components",
]


def writhe(letters) -> int:
    """Positive letters minus negative letters."""
    return sum(1 if x > 0 else -1 for x in letters)


def closure_perm(strands: int, letters) -> list[int]:
    """Where each strand ends: ``perm[i]`` is the end position of strand ``i``.

    lean-ref: qou:QOU.Knot.BraidClosure.closurePerm
    """
    at = list(range(strands))
    for x in letters:
        g = abs(x) - 1
        if g + 1 >= strands:
            raise ValueError(f"letter {x} needs more than {strands} strands")
        at[g], at[g + 1] = at[g + 1], at[g]
    perm = [0] * strands
    for pos, start in enumerate(at):
        perm[start] = pos
    return perm


def components(strands: int, letters) -> int:
    """The number of components of the closure: cycles of :func:`closure_perm`."""
    perm, seen, cycles = closure_perm(strands, letters), [False] * strands, 0
    for s in range(strands):
        if not seen[s]:
            cycles += 1
            t = s
            while not seen[t]:
                seen[t] = True
                t = perm[t]
    return cycles


@dataclass(frozen=True)
class BraidWord:
    """A word in ``B_n``. Letter ``i > 0`` is ``σ_{i-1}``, ``i < 0`` its inverse.

    lean-ref: qou:QOU.BraidKnot.BraidWord
    """

    strands: int
    letters: tuple[int, ...]

    def writhe(self) -> int:
        return writhe(self.letters)

    def closure_perm(self) -> list[int]:
        return closure_perm(self.strands, self.letters)

    def components(self) -> int:
        return components(self.strands, self.letters)

    def mirror(self) -> "BraidWord":
        """Every crossing reversed (parity; the word part of the antiparticle map)."""
        return BraidWord(self.strands, tuple(-x for x in self.letters))


BORROMEAN = BraidWord(3, (1, -2, 1, -2, 1, -2))
"""The Borromean braid ``σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹ ∈ B₃``, the strands of a baryon.

lean-ref: qou:QOU.BraidKnot.borromeanBraidWord3
"""


@dataclass(frozen=True, order=True)
class Nuclide:
    """``Z`` protons and ``N`` neutrons.

    lean-ref: qou:QOU.StandardModel.Particles.Nucleus
    """

    z: int
    n: int

    @property
    def a(self) -> int:
        """Mass number ``A = Z + N``."""
        return self.z + self.n

    @property
    def weight(self) -> int:
        """Total strand weight ``2T₃ = Z − N`` (Lean ``Nucleus.weight_eq``)."""
        return self.z - self.n

    def is_isotope_of(self, other: "Nuclide") -> bool:
        """Same ``Z`` (``def:isotope-knot`` adds a condition on the proton block)."""
        return self.z == other.z

    def is_isobar_of(self, other: "Nuclide") -> bool:
        return self.a == other.a

    def is_isotone_of(self, other: "Nuclide") -> bool:
        return self.n == other.n

    def free_word(self) -> BraidWord:
        """One Borromean block per nucleon on strands ``3k..3k+2``, no bond letters."""
        letters = tuple(
            (abs(x) + 3 * k) * (1 if x > 0 else -1)
            for k in range(self.a)
            for x in BORROMEAN.letters
        )
        return BraidWord(3 * self.a, letters)

    def ame2020_ref(self, quantity: str = "mass_excess_keV") -> Optional[str]:
        """Data-ref of this nuclide's AME2020 row (comparison only), if it has one."""
        from . import library

        for slug, row in library.dataset("ame-2020").items():
            if row.get("Z") == self.z and row.get("N") == self.n:
                return f"qou.library.ame-2020.{slug}.{quantity}"
        return None


@dataclass(frozen=True)
class Particle:
    """One particle of the paper; see the module docstring."""

    id: str
    label: str
    symbol: str
    kind: str
    lean_ref: str
    lean_data: tuple[str, ...]
    word: Optional[BraidWord]
    element: Optional[str]
    charge: Optional[Fraction]
    isospin_weight: Optional[int]
    generation: Optional[int]
    antiparticle: Optional[str]
    content: tuple[str, ...]
    nuclide: Optional[Nuclide]
    comparison: tuple[str, ...] = field(default=())

    def comparison_values(self) -> dict[str, object]:
        """The measured values named by :attr:`comparison`. Comparison data only."""
        from . import library

        return {ref: library.ref_value(ref) for ref in self.comparison}


@dataclass(frozen=True)
class Family:
    """A definition of a class of objects (atoms, molecules, …)."""

    label: str
    kind: str
    lean_ref: str


def _particle(rec: dict) -> Particle:
    word = None if rec["word"] is None else BraidWord(*rec["word"])
    charge = None if rec["charge"] is None else Fraction(*rec["charge"])
    nuc = None if rec["nuclide"] is None else Nuclide(*rec["nuclide"])
    return Particle(**{**rec, "word": word, "charge": charge, "nuclide": nuc})


PARTICLES: tuple[Particle, ...] = tuple(_particle(r) for r in _PARTICLES)
FAMILIES: tuple[Family, ...] = tuple(Family(**f) for f in _FAMILIES)
_BY_ID = {p.id: p for p in PARTICLES}


def get(pid: str) -> Particle:
    """The particle with catalogue id ``pid`` (``KeyError`` if none)."""
    return _BY_ID[pid]


def by_label(label: str) -> list[Particle]:
    """The particles defined in one content block."""
    return [p for p in PARTICLES if p.label == label]


def by_kind(kind: str) -> list[Particle]:
    """The particles of one kind (``"lepton"``, ``"nucleus"``, …)."""
    return [p for p in PARTICLES if p.kind == kind]
