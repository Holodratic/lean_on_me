/-
  IntegerBounds.lean
  Pure Lean 4.14.0 (Init-only, zero sorry, zero external axioms, zero Mathlib).
  Verified saturating arithmetic and branchless clamp invariants for systems code.
-/

namespace Holodratic.IntegerBounds

def satAdd (a b cap : Nat) : Nat :=
  if a + b ≤ cap then a + b else cap

def clampNat (x lo hi : Nat) : Nat :=
  if x < lo then lo else if x > hi then hi else x

theorem satAdd_le_cap (a b cap : Nat) : satAdd a b cap ≤ cap := by
  unfold satAdd
  split
  · assumption
  · exact Nat.le_refl cap

theorem satAdd_comm (a b cap : Nat) : satAdd a b cap = satAdd b a cap := by
  unfold satAdd
  rw [Nat.add_comm]

theorem satAdd_zero_right (a cap : Nat) (h : a ≤ cap) : satAdd a 0 cap = a := by
  unfold satAdd
  simp [h]

theorem clampNat_bounds (x lo hi : Nat) (h : lo ≤ hi) :
    lo ≤ clampNat x lo hi ∧ clampNat x lo hi ≤ hi := by
  unfold clampNat
  split
  · exact ⟨Nat.le_refl lo, h⟩
  · rename_i h1
    split
    · exact ⟨h, Nat.le_refl hi⟩
    · rename_i h2
      omega

theorem clampNat_idempotent (x lo hi : Nat) (h : lo ≤ hi) :
    clampNat (clampNat x lo hi) lo hi = clampNat x lo hi := by
  have hb := clampNat_bounds x lo hi h
  unfold clampNat
  split
  · omega
  · split
    · omega
    · rfl

end Holodratic.IntegerBounds
