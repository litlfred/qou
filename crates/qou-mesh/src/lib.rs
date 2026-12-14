//! `qou-mesh`: one library API for the QOU mesh and double-slit simulators.
//!
//! Every computation is generic over [`RingScalar`], the commutative-ring interface the
//! workspace already uses for exact Gröbner–Shirshov work. A simulator picks the ring:
//! a finite one such as [`ZMod`] (integers mod `N`), the integers, or the rationals. There is
//! no floating point and no measured constant anywhere in this crate. A picture is drawn from
//! ring elements by the caller (for example a residue mapped to a colour); the crate never
//! rounds.
//!
//! Each function that computes a Lean definition carries a `lean-ref:` line (issue #11069),
//! checked by `scripts/lean-ref-check.py`. Functions marked **Reading** build something the
//! paper does not define from pieces it does; they exist for the simulators only and are not
//! paper content.
//!
//! Modules:
//! - [`braid`]: braid words, the integer crossing matrix, crossing changes (reconnection),
//!   and the two Hecke crossing projectors.
//! - [`zmod`]: the finite ring `Z/NZ`.
//! - [`mesh`]: weighted graph, Laplacian, discrete quantum pressure, Dirichlet energy,
//!   star-mesh elimination.
//! - [`network`]: Kirchhoff currents, grounded Green function, effective resistance,
//!   Foster's theorem, Kron reduction.
//! - [`step`]: the discrete step rules (Readings).
//! - [`aether`]: the aether network (fusion graph with its forced shunt), the field-sum
//!   quantum pressure of a particle configuration, and Kron reduction with sources.
//! - [`facet`]: the facet q-barycentre weights.
//! - [`ribbon`]: the tetrahedral fold ribbon as a mesh.
//! - [`builders`]: mesh generators used by the simulators (grid, two-slit wall, complete graph, Bring map graph).
//! - [`spiral`]: the q-orbit of a unit (Reading for the q-spiral Huygens idea).

pub mod aether;
pub mod braid;
pub mod builders;
pub mod facet;
pub mod mesh;
pub mod network;
pub mod ribbon;
pub mod spiral;
pub mod step;
pub mod zmod;

pub use gs_basis::scalar::RingScalar;
pub use mesh::Mesh;
pub use zmod::ZMod;
