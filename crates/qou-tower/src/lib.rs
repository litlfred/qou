#![forbid(unsafe_code)]
#![warn(missing_docs)]
//! # `qou-tower`
//!
//! Sparse normal-form vectors over a known basis, generator actions, word
//! sweeps, and the mod-p sweep feeding `qou-modular` (issue #11112).
//!
//! The exact sweep ([`sweep`]) is the default and the checker; [`sweep_mod_p`]
//! produces candidates (design note §10.1, PR #11101).

pub mod action;
pub mod examples;
pub mod sparse;
pub mod temperley_lieb;

pub use action::{apply, sweep, sweep_mod_p, GeneratorAction};
pub use examples::HeckeRank2;
pub use sparse::SparseVec;
pub use temperley_lieb::{CatalanRank, TemperleyLiebAction};
