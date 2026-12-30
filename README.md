# novawiki-planar

Definitions and lemmas about planar graphs for [Lean 4](https://lean-lang.org) and [Mathlib](https://github.com/leanprover-community/mathlib4). Proofs on [Novawiki](https://novawiki.org/proofs) can use this library.

It is a changed part of [planar-list-colouring](https://github.com/jtraverso/planar-list-colouring) by Juan Pablo Traverso Gianini. The proofs are from there. [NOTICE.md](NOTICE.md) says which version it is and what was changed.

## What "planar" means here

A graph is planar if its edges can be put in an order around each vertex so that Euler's formula holds for every connected part (a rotation system of genus 0). This is a usual definition. It is not proven here that it says the same as "can be drawn in the plane without crossings".

[`definitions.lean`](definitions.lean) has all definitions on one page, and [`theorems.txt`](theorems.txt) lists the theorems.

## Building blocks, no finished answers

People prove theorems about planar graphs on Novawiki. So the library has the lemmas on the way, but not these theorems themselves: Euler's formula, and that K5 and K3,3 are not planar. The original has their proofs.

## Use it

With Lean 4.37.1 and Mathlib v4.37.1, in `lakefile.toml`:

```toml
[[require]]
name = "planar"
git = "https://github.com/novawikiorg/novawiki-planar"
rev = "v4.37.1"
```

```lean
import Planar

example : Planar.IsPlanar (⊤ : SimpleGraph (Fin 4)) := Planar.isPlanar_K4
```

To build it by itself: `lake exe cache get && lake build`.

## License

Apache 2.0, see [LICENSE](LICENSE). Copyright 2026 Juan Pablo Traverso Gianini.
