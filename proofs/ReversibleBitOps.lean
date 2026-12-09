/-
  ReversibleBitOps.lean
  Pure Lean 4.14.0 (Init-only, zero sorry, zero external axioms, zero Mathlib).
  Elementary involutive and conservation properties of XOR and bitvector masks.
-/

namespace Holodratic.ReversibleBitOps

theorem xor_self_cancel (a b : Bool) : xor (xor a b) b = a := by
  cases a <;> cases b <;> rfl

theorem xor_comm_bool (a b : Bool) : xor a b = xor b a := by
  cases a <;> cases b <;> rfl

theorem bv_xor_involutive (a b : BitVec 64) : (a ^^^ b) ^^^ b = a := by
  bv_omega

theorem bv_and_idem (a : BitVec 64) : a &&& a = a := by
  bv_omega

theorem bv_or_idem (a : BitVec 64) : a ||| a = a := by
  bv_omega

end Holodratic.ReversibleBitOps
