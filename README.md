[![Lean_on_me CI](https://github.com/holodratic/Lean_on_me/actions/workflows/verify-lean.yml/badge.svg)](https://github.com/holodratic/Lean_on_me/actions/workflows/verify-lean.yml)

# Lean_on_me

Pure **Lean 4.14.0** formal proofs (`Init`-only, zero `sorry`, zero external axioms, zero Mathlib dependencies), kernel-verified on every push via GitHub Actions.

## Contents
- `proofs/IntegerBounds.lean` — Saturating unsigned addition and idempotent branchless clamping bounds.
- `proofs/ReversibleBitOps.lean` — Elementary involutive and idempotent Boolean / 64-bit bitvector identities.

## Quickstart & Local Verification
```bash
lean proofs/IntegerBounds.lean
lean proofs/ReversibleBitOps.lean
```

## License
MIT License — Copyright (c) 2026 Holodratic ([holodratic.com](https://holodratic.com)).
