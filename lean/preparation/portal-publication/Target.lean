import Mathlib.Algebra.Field.Rat
import Mathlib.Data.Matrix.PEquiv
import Mathlib.Logic.Relation

/- SPDX-License-Identifier: Apache-2.0
   Some definitions are adapted from TrureTuring's HyperrookRecognition
   at 837f9c718ae0607cf45876459311ba4677717d22. -/

open scoped Matrix

abbrev HyperrookBinaryFace (k : ℕ) := Matrix (Fin (k + 1)) (Fin k) Bool

/-- Each column has exactly one occupied cell, and each row has at most one. -/
def hyperrookFaceOccupied {k : ℕ} (A : HyperrookBinaryFace k) : Prop :=
  (∀ j, ∃! r, A r j = true) ∧
    ∀ r i j, A r i = true → A r j = true → i = j

/-- Draw the arc from the first face to the second face in the same column. -/
def hyperrookRowArc {k : ℕ} (A B : HyperrookBinaryFace k) (r s : Fin (k + 1)) : Prop :=
  ∃ j, A r j = true ∧ B s j = true

def hyperrookFaceOverRat {k : ℕ} (A : HyperrookBinaryFace k) :
    Matrix (Fin (k + 1)) (Fin k) ℚ :=
  fun r j => if A r j then 1 else 0

def hyperrookPermutationMatrix {n : ℕ} (σ : Equiv.Perm (Fin n)) :
    Matrix (Fin n) (Fin n) ℚ :=
  σ.symm.toPEquiv.toMatrix

/-- The two ordered faces of the standard array in Definition 2.16. -/
def hyperrookStandardFaces (k : ℕ) :
    Matrix (Fin (k + 1)) (Fin k) ℚ × Matrix (Fin (k + 1)) (Fin k) ℚ :=
  (fun r j => if r = j.castSucc then 1 else 0,
    fun r j => if r = j.succ then 1 else 0)

/-- Definition 4.2. The same row and column relabelings act on both faces. -/
def koprowskiLewisHyperrookPlacement {k : ℕ} (A B : HyperrookBinaryFace k) : Prop :=
  ∃ (σ : Equiv.Perm (Fin (k + 1))) (τ : Equiv.Perm (Fin k)),
    hyperrookFaceOverRat A =
      hyperrookPermutationMatrix σ * (hyperrookStandardFaces k).1 *
        (hyperrookPermutationMatrix τ)ᵀ ∧
    hyperrookFaceOverRat B =
      hyperrookPermutationMatrix σ * (hyperrookStandardFaces k).2 *
        (hyperrookPermutationMatrix τ)ᵀ

/-- The acyclicity criterion for the question in arXiv:2602.22129v1, §5.3. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 0 < k → ∀ (A B : HyperrookBinaryFace k),
    koprowskiLewisHyperrookPlacement A B ↔
      hyperrookFaceOccupied A ∧ hyperrookFaceOccupied B ∧
        ∀ r, ¬ Relation.TransGen (hyperrookRowArc A B) r r
