# Planar graphs

These nine files come from **planar-list-colouring** by Juan Pablo Traverso Gianini, https://github.com/jtraverso/planar-list-colouring, version `5b262124ae6c99661cf1e75bd0351cc7faab80c5` of November 2026. License: Apache 2.0, see `LICENSE`.

What Novawiki changed:

* Only the 9 files about plane maps and planar graphs are here, of 69.
* The prefix `LeanPool.K5MinorFreeChoosability` is now `Planar`, and the files stand in one folder.
* `Embedding.lean`: the case `h` of an induction is called `mk`, because Mathlib v4.37.1 has another name for it than v4.35.
* **Finished theorems are left out**, because people prove them on Novawiki: `PlaneMap.euler` (Euler's formula), `not_isPlanar_K5`, `not_isPlanar_K33`, `cliqueMinorFree_five_of_isPlanar`, `k33MinorFree_of_isPlanar` and `noK5_noK33_of_isPlanar`. The definitions and the lemmas on the way to them are here. What is left of `Nonplanar.lean` is `Faces.lean`.
* `Planar.lean`, `definitions.lean`, `same.lean`, `theorems.txt`, `lakefile.toml` and `lean-toolchain` were added. So this folder is a Lean project of its own: `lake exe cache get && lake build`.

To take a new version, or after a new version of Lean or Mathlib: `node scripts/lean-library.js planar`.
